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

# "ipad", "print", or both when the sheet doesn't say.
outputs_of() {
  local only
  only=$(sed -n 's|^// outputs: ||p' "$1")
  case "$only" in
    "") echo "ipad print" ;;
    ipad | print) echo "$only" ;;
    *) echo "$1: outputs must be ipad or print, not $only" >&2 && return 1 ;;
  esac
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
    outputs=$(outputs_of "$f")
    targets=()
    for target in $outputs; do targets+=("out/$target$sub/$pdf"); done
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

# Moves a PDF out of the way. A copy in iCloud Drive that isn't the one this script
# put there has notes on it from the iPad, so it's kept in annotated/.
retire() {
  local pdf=$1 record=$2 name kept old
  name=$(basename "$pdf" .pdf)
  # Builds from before there were two outputs left their copies in out/.
  for old in "out/$name.pdf" "out/archive/$name.pdf"; do
    [ -f "$record" ] || ! cmp -s "$pdf" "$old" || record=""
  done
  if [ -z "$record" ] || { [ -f "$record" ] && [ "$(sha256sum <"$pdf")" = "$(cat "$record")" ]; }; then
    trash "$pdf"
  else
    mkdir -p "$sync/annotated"
    kept="$sync/annotated/$name $(date '+%F %H%M%S').pdf"
    mv "$pdf" "$kept"
    echo "Kept your copy of $name.pdf in annotated/"
  fi
}

# Retires every PDF in out/$target that no sheet builds.
prune() {
  local src=$1 dir=$2 target=$3 records=${4:-} f pdf name expected=""
  for f in "$src"/*/*.typ; do
    case "$(outputs_of "$f")" in *$target*) expected+="$(pdf_name "$f")"$'\n' ;; esac
  done
  for pdf in "$dir"/*.pdf; do
    name=$(basename "$pdf")
    grep -qxF "$name" <<<"$expected" && continue
    retire "$pdf" "${records:+$records/$name.sha}"
    echo "Removed $pdf, since no sheet builds it"
  done
}

# Copies, because iCloud does not sync what a symlink points to.
# The records say what was copied last, which is how retire spots your notes.
copy_changed() {
  local out=$1 dest=$2 records=$3 pdf name sum
  mkdir -p "$dest" "$records"
  for pdf in "$out"/*.pdf; do
    name=$(basename "$pdf")
    sum=$(sha256sum <"$pdf")
    [ -f "$dest/$name" ] && [ -f "$records/$name.sha" ] && [ "$sum" = "$(cat "$records/$name.sha")" ] && continue
    [ -f "$dest/$name" ] && retire "$dest/$name" "$records/$name.sha"
    cp "$pdf" "$dest/"
    echo "$sum" >"$records/$name.sha"
    echo "Copied $name to iCloud Drive/Downloads/Boardgame-Teaches"
  done
}

shopt -s nullglob
build teaches ""
build archive /archive
for target in ipad print; do
  prune teaches "out/$target" "$target"
  prune archive "out/$target/archive" "$target"
done
[ "$built" -gt 0 ] || echo "Every sheet is up to date"

if [ -d "$icloud" ]; then
  records=$work/icloud
  prune teaches "$sync" ipad "$records"
  prune archive "$sync/archive" ipad "$records/archive"
  copy_changed out/ipad "$sync" "$records"
  copy_changed out/ipad/archive "$sync/archive" "$records/archive"
fi

# Left over from before there were two outputs.
for pdf in out/*.pdf out/archive/*.pdf; do trash "$pdf"; done
