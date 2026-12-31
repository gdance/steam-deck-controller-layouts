#!/usr/bin/env bash
# Manually requested update only. Reject merge commits and a dirty working tree.
set -euo pipefail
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
