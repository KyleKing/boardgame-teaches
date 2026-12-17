#!/usr/bin/env bash
set -euo pipefail

out=out
mkdir -p "$out"

for dir in teaches/*/; do
  game=$(basename "$dir")
  for f in "$dir"*.typ; do
    name=$(basename "$f" .typ)
    [ "$name" = "$game" ] && pdf="$game.pdf" || pdf="$game-$name.pdf"
    typst compile --root . "$f" "$out/$pdf"
  done
done
