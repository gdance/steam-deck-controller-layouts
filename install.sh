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
install_game() {
  local name="$1"; shift
  [[ "$name" =~ ^[a-z0-9][a-z0-9-]*$ && -f "$root/$name.zip" ]] || {
    echo "Unknown game: $name. Run bash install.sh --list." >&2; exit 1;
  }
  unzip -q "$root/$name.zip" -d "$tmp"
  [[ -f "$tmp/$name/install.sh" ]] || { echo "Game installer not found." >&2; exit 1; }
  bash "$tmp/$name/install.sh" "$@"
}
if [[ "$arg" == "--all" ]]; then
  while IFS= read -r game; do install_game "$game" "$@"; done < <(list_games)
else
  install_game "$arg" "$@"
fi

# On a normal all-games update, refresh only our existing managed shortcuts.
# Custom Steam roots, standalone installs, and unrelated launchers are untouched.
if [[ "$arg" == "--all" && $# -eq 0 && "$root" == "$HOME/steam-deck-controller-layouts" && -f "$root/setup-desktop-shortcuts.sh" ]]; then
  bash "$root/setup-desktop-shortcuts.sh" refresh
fi
