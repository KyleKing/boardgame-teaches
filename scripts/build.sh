#!/usr/bin/env bash
set -euo pipefail

icloud="$HOME/Library/Mobile Documents/com~apple~CloudDocs"
sync="$icloud/Downloads/Boardgame-Teaches"

# teaches/ holds games in the collection and builds to out/.
# archive/ holds games that left it and builds to out/archive/, so they keep working.
build() {
  local src=$1 out=$2 dir game f name pdf
  mkdir -p "$out"
  for dir in "$src"/*/; do
    [ -d "$dir" ] || continue
    game=$(basename "$dir")
    for f in "$dir"*.typ; do
      name=$(basename "$f" .typ)
      [ "$name" = "$game" ] && pdf="$game.pdf" || pdf="$game-$name.pdf"
      # A game that moved leaves its old PDF behind, and the sync would keep copying it.
      if [ "$src" = archive ]; then rm -f "out/$pdf" "$sync/$pdf"; else rm -f "out/archive/$pdf" "$sync/archive/$pdf"; fi
      typst compile --root . "$f" "$out/$pdf"
    done
  done
}

build teaches out
build archive out/archive

# Copies, because iCloud does not sync what a symlink points to.
if [ -d "$icloud" ]; then
  mkdir -p "$sync/archive"
  cp out/*.pdf "$sync/"
  cp out/archive/*.pdf "$sync/archive/"
  echo "Copied PDFs to iCloud Drive/Downloads/Boardgame-Teaches"
fi
