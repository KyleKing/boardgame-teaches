#!/usr/bin/env bash
# Builds every sheet twice and recompiles only the ones whose inputs changed:
#   out/ipad/   landscape pages, copied to iCloud Drive
#   out/print/  booklets on letter paper, which stay here
# A sheet with a line "// outputs: ipad" or "// outputs: print" is built as it is,
# once. Pass --all to rebuild everything.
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
work=out/.work
fold=template/fold.typ
typst_version=$(typst --version)
built=0
expected=""

compile() { typst compile --root . --font-path template/fonts "$@"; }

# The date and commit that last touched any input of a sheet, plus a + when one of
# them has changes that aren't committed. Printed on the sheet.
version_for() {
  local version
  version=$(xargs -0 git log -1 --format='%cs %h' --abbrev=7 -- <"$1")
  [ -n "$version" ] || version=$(date +%F)
  [ -z "$(xargs -0 git status --porcelain -- <"$1")" ] || version+="+"
  echo "$version"
}

# The stamp holds everything a build depends on: Typst, the script, the version,
# and a checksum of every input.
stamp_for() {
  echo "$typst_version"
  version_for "$1"
  sha256sum scripts/build.sh "$fold"
  sort -z "$1" | xargs -0 sha256sum
}

is_current() {
  local deps=$1 stamp=$2 now pdf
  shift 2
  for pdf in "$deps" "$stamp" "$@"; do [ -f "$pdf" ] || return 1; done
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

# teaches/ holds games in the collection. archive/ holds games that left it, and
# its PDFs go in an archive/ folder inside each output, so they keep working.
build() {
  local src=$1 sub=$2 f pdf name deps stamp outputs target targets version pages
  mkdir -p "$work$sub" "out/ipad$sub" "out/print$sub"
  for f in "$src"/*/*.typ; do
    pdf=$(pdf_name "$f")
    name="$work$sub/$pdf"
    deps="$name.deps"
    stamp="$name.stamp"
    outputs=$(sed -n 's|^// outputs: ||p' "$f")
    outputs=${outputs:-ipad print}
    targets=()
    for target in $outputs; do
      targets+=("out/$target$sub/$pdf")
      expected+="out/$target$sub/$pdf"$'\n'
    done
    if ! $all && is_current "$deps" "$stamp" "${targets[@]}"; then continue; fi
    rm -f "$stamp"
    # The version comes from the inputs, and only a compile can list those.
    compile --deps "$deps" --deps-format zero "$f" "$name"
    version=$(version_for "$deps")
    for target in $outputs; do
      if [ "$outputs" = "ipad print" ] && [ "$target" = print ]; then
        compile --input target=print --input "version=$version" "$f" "$name"
        pages=$(typst query --root . --font-path template/fonts --field value --one "$f" "<pages>")
        compile --input "pdf=/$name" --input "pages=$pages" "$fold" "out/print$sub/$pdf"
      else
        compile --input "target=$target" --input "version=$version" "$f" "out/$target$sub/$pdf"
      fi
    done
    rm "$name"
    stamp_for "$deps" >"$stamp"
    built=$((built + 1))
    echo "Built $pdf for ${outputs/ / and }"
  done
}

# Moves the PDFs in out/ that no sheet builds to the Trash.
prune() {
  local pdf trash="$HOME/.Trash"
  mkdir -p "$trash"
  find out -name '*.pdf' | while read -r pdf; do
    grep -qxF "$pdf" <<<"$expected" && continue
    mv "$pdf" "$trash/$(basename "$pdf" .pdf) $(date '+%F %H%M%S') $RANDOM.pdf"
    echo "Moved $pdf to the Trash, since no sheet builds it"
  done
}

# Copies the iPad pages to iCloud Drive. The list of checksums from the last sync
# says which copies are untouched and safe to replace. A copy with notes on it is
# renamed, and files this script didn't make are left alone.
sync_ipad() {
  local list=$work/synced sum name copy
  mkdir -p "$sync/archive"
  while read -r sum name; do
    copy="$sync/$name"
    [ -f "$copy" ] && [ "$(sha256sum "$copy" | cut -d ' ' -f 1)" = "$sum" ] || continue
    cmp -s "$copy" "out/ipad/$name" || rm "$copy"
  done <"$list"
  (cd out/ipad && sha256sum *.pdf archive/*.pdf) >"$list.new"
  while read -r sum name; do
    copy="$sync/$name"
    cmp -s "$copy" "out/ipad/$name" && continue
    [ ! -f "$copy" ] || mv "$copy" "${copy%.pdf} with notes $(date '+%F %H%M').pdf"
    cp "out/ipad/$name" "$copy"
    echo "Copied $name to iCloud Drive/Downloads/Boardgame-Teaches"
  done <"$list.new"
  mv "$list.new" "$list"
}

shopt -s nullglob
build teaches ""
build archive /archive
[ "$built" -gt 0 ] || echo "Every sheet is up to date"
# The first sync compares with builds from before there were two outputs.
[ -f "$work/synced" ] || (cd out && sha256sum *.pdf archive/*.pdf </dev/null) >"$work/synced"
prune
[ ! -d "$icloud" ] || sync_ipad
