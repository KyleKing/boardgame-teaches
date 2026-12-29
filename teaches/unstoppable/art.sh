#!/usr/bin/env bash
# Crops card art from the official rulebook into art/, which git ignores because the art is Renegade's.
set -euo pipefail
cd "$(dirname "$0")"

url="https://renegadegamestudios.com/content/File%20Storage%20for%20site/Rulebooks/Unstoppable/Unstoppable_Rulebook_P4.pdf"
# The crop boxes only fit this edition of the file.
sha=2cc5f81d0b9b9156557cfc12280b6dcb738778debdd409d9017984fb792a38f2
pdf=../../research/cache/unstoppable-rulebook.pdf

mkdir -p ../../research/cache art
[ -f "$pdf" ] || curl -fsSL -o "$pdf" "$url"
if [ "$(sha256sum "$pdf" | cut -d' ' -f1)" != "$sha" ]; then
  echo "$pdf is not the edition these crops were measured on" >&2
  exit 1
fi

crop() {
  local pdf=$1 name=$2 page=$3 dpi=$4 x=$5 y=$6 w=$7 h=$8 k=3
  [ "$dpi" -gt 150 ] && k=2
  pdftoppm -singlefile -jpeg -jpegopt quality=90 -f "$page" -l "$page" -r $((dpi * k)) \
    -x $((x * k)) -y $((y * k)) -W $((w * k)) -H $((h * k)) "$pdf" "art/$name"
}
export -f crop

# name, page, dpi the box was measured at, x, y, width, height
xargs -P 6 -L 1 bash -euc 'crop "$@"' _ "$pdf" <<'BOXES'
core-row 4 200 414 348 752 142
market-row 4 200 434 524 734 146
hand 4 200 312 1002 246 156
order-card 4 200 1146 764 100 146
two-boards 14 110 124 328 562 116
boss-mat 12 170 710 155 300 451
card-core 6 110 118 184 240 276
card-threat 6 110 118 600 264 168
card-upgrade 7 110 98 124 244 274
tactic 9 110 184 628 124 194
ally 9 110 476 628 124 194
exhaust 10 110 535 86 158 88
i-damage 16 110 142 280 64 60
i-credit 16 110 142 380 64 60
i-action 16 110 142 464 64 60
i-health 16 110 142 545 64 60
i-armor 16 110 142 622 64 60
i-train 16 110 142 696 64 60
i-eliminate 16 110 142 770 64 60
i-exhaust 10 110 224 78 36 36
i-boss 17 110 134 424 62 58
i-skull 17 110 116 297 100 55
i-cycle 17 110 138 574 56 56
i-pay-eliminate 17 110 138 499 56 56
k-crazed 19 110 130 274 71 28
k-fast 19 110 130 393 71 28
k-rage 19 110 130 512 71 28
k-taunt 19 110 130 625 71 28
k-terror 19 110 130 737 71 28
BOXES

touch art/.done
