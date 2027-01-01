#!/usr/bin/env bash
# Install versioned templates from per-game ZIP packages. No sudo required.
set -euo pipefail
# Remove only Steam's injected overlay library from this installer process.
# Steam may inject both 32- and 64-bit variants into LD_PRELOAD.
# Leave stderr and unrelated preload entries alone.
if [[ ${LD_PRELOAD-} == *gameoverlayrenderer.so* ]]; then
    _overlay_preload=${LD_PRELOAD//:/ }
    IFS=$' \t\n' read -r -a _overlay_entries <<< "$_overlay_preload"
    _overlay_keep=()
    for _overlay_lib in "${_overlay_entries[@]}"; do
        if [[ ${_overlay_lib##*/} != gameoverlayrenderer.so ]]; then
            _overlay_keep+=("$_overlay_lib")
        fi
    done
    if (( ${#_overlay_keep[@]} )); then
        LD_PRELOAD="${_overlay_keep[*]}"
        export LD_PRELOAD
    else
        unset LD_PRELOAD
    fi
    unset _overlay_preload _overlay_entries _overlay_keep _overlay_lib
fi

root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
arg="${1:---list}"
shopt -s nullglob
list_games() {
  for archive in "$root"/*.zip; do
    name="${archive##*/}"; name="${name%.zip}"
    if [[ "$name" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then printf '%s\n' "$name"; fi
  done
}
if [[ "$arg" == "--list" ]]; then list_games; exit 0; fi
shift || :
if [[ $# -ne 0 && ( $# -ne 2 || "${1:-}" != "--steam-root" ) ]]; then
  echo "Usage: bash install.sh GAME|--all [--steam-root PATH]" >&2; exit 1
fi
command -v unzip >/dev/null || { echo "The unzip command is required." >&2; exit 1; }
tmp="$(mktemp -d)"
trap 'rm -rf -- "$tmp"' EXIT
installed_games=()
install_game() {
  local name="$1"; shift
  [[ "$name" =~ ^[a-z0-9][a-z0-9-]*$ && -f "$root/$name.zip" ]] || {
    echo "Unknown game: $name. Run bash install.sh --list." >&2; exit 1;
  }
  unzip -q "$root/$name.zip" -d "$tmp"
  [[ -f "$tmp/$name/install.sh" ]] || { echo "Game installer not found." >&2; exit 1; }
  bash "$tmp/$name/install.sh" "$@"
  installed_games+=("$name")
}
if [[ "$arg" == "--all" ]]; then
  while IFS= read -r game; do install_game "$game" "$@"; done < <(list_games)
else
  install_game "$arg" "$@"
fi

# Retire only explicitly listed superseded templates, after every requested
# game has installed successfully. Never touch Steam userdata or icon files.
steam=""
if [[ $# -eq 2 ]]; then
  steam="$2"
else
  for p in "$HOME/.local/share/Steam" "$HOME/.steam/steam"; do
    if [[ -d "$p/controller_base/templates" ]]; then steam="$p"; break; fi
  done
fi
backup=""
retired=0
retire_templates() {
  local game="$1" latest="$2"; shift 2
  local templates="$steam/controller_base/templates" old
  # Refuse to retire anything unless the exact replacement is present.
  if [[ ! -f "$tmp/$game/$latest" || -L "$templates/$latest" ]] ||
     ! cmp -s -- "$tmp/$game/$latest" "$templates/$latest"; then
    echo "Template cleanup skipped: replacement not verified: $latest" >&2
    return 1
  fi
  for old in "$@"; do
    [[ "$old" != "$latest" ]] || continue
    if [[ -L "$templates/$old" ]]; then
      echo "Leaving symbolic link untouched: $templates/$old" >&2
      continue
    fi
    [[ -f "$templates/$old" ]] || continue
    if [[ -z "$backup" ]]; then
      local archive="$steam/controller_base/retired-controller-layouts"
      if [[ -L "$archive" ]]; then
        echo "Refusing to use a symbolic link as backup directory: $archive" >&2
        return 1
      fi
      mkdir -p -- "$archive"
      backup="$(mktemp -d "$archive/retired-XXXXXXXX")"
    fi
    # Fresh backup directory, never overwrite an older backup.
    mv -- "$templates/$old" "$backup/$old"
    retired=$((retired + 1))
    printf 'Archived superseded template: %s\n' "$old"
  done
}
# Release maintainers: update the replacement filename and add the previous
# filename to this exact allowlist whenever publishing a new version.
if [[ -n "$steam" ]]; then
  for game in "${installed_games[@]}"; do
    case "$game" in
      warcraft-ii-bne)
        retire_templates "$game" warcraft2_bne_left_handed_pro_v3_3.vdf \
          warcraft2_bne_steam_deck_left_handed.vdf \
          warcraft2_bne_left_handed_pro_v2.vdf \
          warcraft2_bne_left_handed_pro_v2_1.vdf \
          warcraft2_bne_left_handed_pro_v3.vdf \
          warcraft2_bne_left_handed_pro_v3_1.vdf \
          warcraft2_bne_left_handed_pro_v3_2.vdf
        ;;
      mortal-kombat-legacy-kollection-umk3)
        retire_templates "$game" umk3_legacy_kollection_character_specials_v1_2.vdf \
          umk3_legacy_kollection_character_specials_v1_0.vdf \
          umk3_legacy_kollection_character_specials_v1_1.vdf
        ;;
      marvel-vs-capcom-fighting-collection-mvc2)
        retire_templates "$game" mvc2_fighting_collection_button_specials_v1_1.vdf \
          mvc2_fighting_collection_team_specials_v1_0.vdf
        ;;
      # MK1/2/3/4 arcade v1.0 has no superseded versions yet.
    esac
  done
fi
if (( retired > 0 )); then
  printf '\nArchived %s older controller template(s) to:\n%s\n' "$retired" "$backup"
  echo "Restart Steam and reselect the newest template for each game that used an older version."
else
  echo "No superseded controller templates to archive."
fi

# On a normal all-games update, refresh only our existing managed shortcuts.
# Custom Steam roots, standalone installs, and unrelated launchers are untouched.
if [[ "$arg" == "--all" && $# -eq 0 && "$root" == "$HOME/steam-deck-controller-layouts" && -f "$root/setup-desktop-shortcuts.sh" ]]; then
  bash "$root/setup-desktop-shortcuts.sh" refresh
fi
