#!/usr/bin/env bash
# Manually requested update only. Reject merge commits and a dirty working tree.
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
cd "$root"
git rev-parse --is-inside-work-tree >/dev/null
git remote get-url origin >/dev/null || { echo "No origin remote; configure GitHub first." >&2; exit 1; }
if [[ -n "$(git status --porcelain)" ]]; then
  echo "Local changes detected. Commit, stash or remove your changes before updating." >&2
  exit 1
fi
git pull --ff-only
if [[ $# -eq 0 ]]; then
  bash "$root/install.sh" --list
else
  bash "$root/install.sh" "$@"
fi
