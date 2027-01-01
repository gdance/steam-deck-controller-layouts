#!/usr/bin/env bash
# Creates two user-level Desktop launchers; no sudo or SteamOS changes.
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

repo="$HOME/steam-deck-controller-layouts"
origin="https://github.com/gdance/steam-deck-controller-layouts.git"
support="$HOME/.local/share/steam-deck-controller-layouts"
mode="${1:-setup}"
fail() { printf '\nERROR: %s\n' "$*" >&2; exit 1; }

# Use the exact owner/repository; do not update a coincidentally named local repo.
ensure_repo() {
    command -v git >/dev/null || fail "Git is unavailable. See the repository's ZIP installation instructions."
    command -v unzip >/dev/null || fail "unzip is unavailable. See the repository's ZIP installation instructions."
    if [[ ! -e "$repo" && ! -L "$repo" ]]; then
        printf '\nDownloading your controller layouts...\n'
        git clone -- "$origin" "$repo"
    fi
    [[ -d "$repo/.git" && ! -L "$repo" ]] || fail "$repo already exists but is not a supported Git checkout. Nothing was overwritten."
    local url
    url="$(git -C "$repo" remote get-url origin 2>/dev/null)" || fail "The checkout has no origin remote."
    case "$url" in
        "$origin"|"https://github.com/gdance/steam-deck-controller-layouts") ;;
        *) fail "The checkout's origin is not your controller-layout repository. Nothing was changed." ;;
    esac
    [[ -f "$repo/install.sh" && -f "$repo/update.sh" ]] || fail "Repository installers are missing."
    [[ -z "$(git -C "$repo" status --porcelain)" ]] || fail "Local repository changes detected. No files were updated."
}

# Desktop Exec has two escaping layers (entry string, then argument quoting).
# Double literal percent signs to prevent field-code expansion.
desktop_quote() {
    local arg="$1" ch out="" i
    for ((i=0; i<${#arg}; i++)); do
        ch="${arg:i:1}"
        case "$ch" in
            '\') out+='\\\\';;
            '"'|'$'|'`') out+='\\'; out+="$ch";;
            '%') out+='%%';;
            $'\n'|$'\r') fail "Unsupported newline in Desktop path.";;
            *) out+="$ch";;
        esac
    done
    printf '"%s"' "$out"
}

case "$mode" in
    setup|refresh)
        if [[ "$mode" == refresh ]] && ! command -v konsole >/dev/null; then
            exit 0
        fi
        command -v konsole >/dev/null || fail "Konsole is required. Please run this in Steam Deck Desktop Mode."
        desktop="$(xdg-user-dir DESKTOP 2>/dev/null || true)"
        [[ -n "$desktop" && "$desktop" != "$HOME" ]] || desktop="$HOME/Desktop"
        if [[ "$mode" == refresh ]]; then
            # An ordinary CLI update must never create or adopt shortcuts.
            [[ -d "$support" && ! -L "$support" && -f "$support/launcher.sh" && ! -L "$support/launcher.sh" ]] || exit 0
            grep -Fxq '# Creates two user-level Desktop launchers; no sudo or SteamOS changes.' "$support/launcher.sh" || exit 0
            [[ -d "$desktop" ]] || exit 0
            for name in "Install Controller Layouts.desktop" "Update Controller Layouts.desktop"; do
                dest="$desktop/$name"
                [[ -f "$dest" && ! -L "$dest" ]] || exit 0
                grep -Fxq 'X-SteamDeckControllerLayouts-Managed=true' "$dest" || exit 0
            done
            # Avoid rewriting files that are already current.
            if cmp -s "$support/launcher.sh" "${BASH_SOURCE[0]}" &&
                grep -Fq 'Exec=env -u LD_PRELOAD konsole ' "$desktop/Install Controller Layouts.desktop" &&
                grep -Fq 'Exec=env -u LD_PRELOAD konsole ' "$desktop/Update Controller Layouts.desktop"; then
                exit 0
            fi
        fi
        mkdir -p -- "$desktop" "$support"
        [[ ! -L "$support" ]] || fail "Support directory is a symbolic link. No files were changed."
        installed="$support/launcher.sh"
        [[ ! -L "$installed" ]] || fail "The launcher script path is a symbolic link."
        # Preflight all destinations. Existing shortcuts owned by this installer may be refreshed.
        for name in "Install Controller Layouts.desktop" "Update Controller Layouts.desktop"; do
            dest="$desktop/$name"
            if [[ -L "$dest" ]] || { [[ -e "$dest" ]] && ! grep -Fxq 'X-SteamDeckControllerLayouts-Managed=true' "$dest"; }; then
                fail "An unrelated shortcut already exists: $dest. Rename it before running setup."
            fi
        done
        if [[ -e "$installed" ]] && ! grep -Fxq '# Creates two user-level Desktop launchers; no sudo or SteamOS changes.' "$installed"; then
            fail "An unrelated support file already exists: $installed."
        fi
        if [[ ! "$installed" -ef "${BASH_SOURCE[0]}" ]]; then
            # Atomically replace the launcher: its previous version may
            # still be running the update that called this refresh.
            temp="$(mktemp -- "$support/.launcher.XXXXXX")"
            if ! install -m 0755 -- "${BASH_SOURCE[0]}" "$temp" || ! mv -f -- "$temp" "$installed"; then
                rm -f -- "$temp"
                fail "Could not refresh the launcher."
            fi
        fi
        quoted="$(desktop_quote "$installed")"
        for action in Install Update; do
            if [[ "$action" == Install ]]; then
                operation=install; icon=folder-download; comment="Install all current Steam Deck controller layouts"
            else
                operation=update; icon=system-software-update; comment="Pull the latest controller layouts and install updates"
            fi
            target="$desktop/$action Controller Layouts.desktop"
            temp="$(mktemp -- "$desktop/.controller-layout-shortcut.XXXXXX")"
            cat > "$temp" <<DESKTOP
[Desktop Entry]
Type=Application
Name=$action Controller Layouts
Comment=$comment
Icon=$icon
Exec=env -u LD_PRELOAD konsole --hold -e bash $quoted $operation
Terminal=false
Categories=Game;
X-SteamDeckControllerLayouts-Managed=true
DESKTOP
            chmod 755 -- "$temp"
            mv -f -- "$temp" "$target"
        done
        if [[ "$mode" == refresh ]]; then
            printf '\nUpdated your existing Desktop shortcuts. Future runs avoid Steam overlay preload warnings.\n'
            exit 0
        fi
        printf '\nDone! Two shortcuts were created on your Desktop:\n' 
        printf '  Install Controller Layouts\n  Update Controller Layouts\n\n'
        printf 'Close this window and double-click Install Controller Layouts.\n'
        ;;
    install|update)
        ensure_repo
        cd -- "$repo"
        if [[ "$mode" == update ]]; then
            printf '\nChecking GitHub for updates...\n'
            bash update.sh --all
        else
            printf '\nInstalling current controller layouts...\n'
            bash install.sh --all
        fi
        printf '\nFinished. Restart Steam, then choose the newest controller template.\n'
        printf 'Superseded managed templates were archived if present. Close this window when ready.\n'
        ;;
    *) fail "Unknown command: $mode";;
esac
