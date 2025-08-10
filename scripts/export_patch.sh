#!/usr/bin/env bash
# Export a patch file from a local git repo for inclusion under cases/<id>/patch/
set -euo pipefail
if [ $# -lt 3 ]; then
  echo "Usage: ./scripts/export_patch.sh /path/to/repo <commit-ish> <case-id>" >&2
  exit 1
fi
REPO="$1"
REV="$2"
CASE="$3"
dest="cases/${CASE}/patch"
mkdir -p "$dest"
git -C "$REPO" format-patch -1 "$REV" -o "$dest"
echo "Patch exported to $dest"
