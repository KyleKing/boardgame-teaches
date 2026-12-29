#!/usr/bin/env bash
# Recompiles only the sheets whose inputs changed. Pass --all to rebuild everything.
set -euo pipefail

all=false
case "${1:-}" in
  "") ;;
  --all) all=true ;;
  *) echo "usage: scripts/build.sh [--all]" >&2 && exit 2 ;;
esac

icloud="$HOME/Library/Mobile Documents/com~apple~CloudDocs"
sync="$icloud/Downloads/Boardgame-Teaches"
typst_version=$(typst --version)
built=0

# The stamp holds the Typst version and a checksum of every input from the last good compile.
stamp_for() {
  echo "$typst_version"
  sort -z "$1" | xargs -0 sha256sum
}

is_current() {
  local pdf=$1 deps=$2 stamp=$3 now
  [ -f "$pdf" ] && [ -f "$deps" ] && [ -f "$stamp" ] || return 1
  # A deleted input fails the checksum, which means a rebuild.
  now=$(stamp_for "$deps" 2>/dev/null) || return 1
  [ "$now" = "$(cat "$stamp")" ]
}

# teaches/ holds games in the collection and builds to out/.
# archive/ holds games that left it and builds to out/archive/, so they keep working.
build() {
  local src=$1 out=$2 dir game f name pdf deps stamp
  mkdir -p "$out/.deps"
  for dir in "$src"/*/; do
    [ -d "$dir" ] || continue
    game=$(basename "$dir")
    for f in "$dir"*.typ; do
      name=$(basename "$f" .typ)
      [ "$name" = "$game" ] && pdf="$game.pdf" || pdf="$game-$name.pdf"
      # A game that moved leaves its old PDF behind, and the sync would keep copying it.
      if [ "$src" = archive ]; then rm -f "out/$pdf" "$sync/$pdf"; else rm -f "out/archive/$pdf" "$sync/archive/$pdf"; fi
      deps="$out/.deps/$pdf.deps"
      stamp="$out/.deps/$pdf.stamp"
      if ! $all && is_current "$out/$pdf" "$deps" "$stamp"; then continue; fi
      rm -f "$stamp"
      typst compile --root . --deps "$deps" --deps-format zero "$f" "$out/$pdf"
      stamp_for "$deps" >"$stamp"
      built=$((built + 1))
      echo "Built $out/$pdf"
    done
  done
}

# Copies, because iCloud does not sync what a symlink points to.
copy_changed() {
  local out=$1 dest=$2 pdf
  for pdf in "$out"/*.pdf; do
    [ -f "$pdf" ] || continue
    cmp -s "$pdf" "$dest/$(basename "$pdf")" && continue
    cp "$pdf" "$dest/"
    echo "Copied $(basename "$pdf") to iCloud Drive/Downloads/Boardgame-Teaches"
  done
}

build teaches out
build archive out/archive
[ "$built" -gt 0 ] || echo "Every sheet is up to date"

if [ -d "$icloud" ]; then
  mkdir -p "$sync/archive"
  copy_changed out "$sync"
  copy_changed out/archive "$sync/archive"
fi
