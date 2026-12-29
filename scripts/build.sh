#!/usr/bin/env bash
# Recompiles only the sheets whose inputs changed, and prunes PDFs that no source builds.
# Pass --all to rebuild everything.
set -euo pipefail
cd "$(dirname "$0")/.."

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

pdf_name() {
  local game name
  game=$(basename "$(dirname "$1")")
  name=$(basename "$1" .typ)
  [ "$name" = "$game" ] && echo "$game.pdf" || echo "$game-$name.pdf"
}

# teaches/ holds games in the collection and builds to out/.
# archive/ holds games that left it and builds to out/archive/, so they keep working.
build() {
  local src=$1 out=$2 f pdf deps stamp
  mkdir -p "$out/.deps"
  # Publisher art stays out of git, so a game that uses it ships the script that fetches it.
  for f in "$src"/*/art.sh; do
    [ "$(dirname "$f")/art/.done" -nt "$f" ] || "$f"
  done
  for f in "$src"/*/*.typ; do
    pdf=$(pdf_name "$f")
    deps="$out/.deps/$pdf.deps"
    stamp="$out/.deps/$pdf.stamp"
    if ! $all && is_current "$out/$pdf" "$deps" "$stamp"; then continue; fi
    rm -f "$stamp"
    typst compile --root . --deps "$deps" --deps-format zero "$f" "$out/$pdf"
    stamp_for "$deps" >"$stamp"
    built=$((built + 1))
    echo "Built $out/$pdf"
  done
}

# Removes every PDF in the given folders that no sheet in $1 builds.
prune() {
  local src=$1 dir f pdf expected=""
  shift
  for f in "$src"/*/*.typ; do expected+="$(pdf_name "$f")"$'\n'; done
  for dir in "$@"; do
    for pdf in "$dir"/*.pdf; do
      grep -qxF "$(basename "$pdf")" <<<"$expected" && continue
      # The Trash, because Preview on the iPad can save an annotated copy here.
      trash "$pdf"
      echo "Moved $pdf to the Trash, since no sheet builds it"
    done
  done
}

# Copies, because iCloud does not sync what a symlink points to.
# A newer copy is left alone, so annotations last until that sheet is rebuilt.
copy_changed() {
  local out=$1 dest=$2 pdf name
  for pdf in "$out"/*.pdf; do
    name=$(basename "$pdf")
    [ "$dest/$name" -nt "$pdf" ] && continue
    cp "$pdf" "$dest/"
    echo "Copied $name to iCloud Drive/Downloads/Boardgame-Teaches"
  done
}

shopt -s nullglob
build teaches out
build archive out/archive
prune teaches out
prune archive out/archive
[ "$built" -gt 0 ] || echo "Every sheet is up to date"

if [ -d "$icloud" ]; then
  mkdir -p "$sync/archive"
  prune teaches "$sync"
  prune archive "$sync/archive"
  copy_changed out "$sync"
  copy_changed out/archive "$sync/archive"
fi
