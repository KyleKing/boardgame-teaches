#!/usr/bin/env bash
# Shows what changed in a game's sheets since a printout.
# Pass the version from the printout: scripts/changes.sh risk-europe 2027-01-02 a1b2c3d
set -euo pipefail
cd "$(dirname "$0")/.."

[ $# -ge 2 ] || { echo "usage: scripts/changes.sh <game> <version on the printout>" >&2 && exit 2; }
game=$1
shift
since=""
day=""
for word in $*; do
  word=${word%+}
  case "$word" in
    ????-??-??) day=$word ;;
    *) git rev-parse --verify --quiet "$word^{commit}" >/dev/null && since=$word ;;
  esac
done

# Merging a pull request squashes its commits, so an old one can be missing.
if [ -z "$since" ] && [ -n "$day" ]; then
  since=$(git rev-list -1 --before="$day 23:59:59" HEAD)
  [ -z "$since" ] || echo "That commit isn't here, so this starts from the end of $day"
fi
[ -n "$since" ] || { echo "No commit or date found in: $*" >&2 && exit 1; }

paths=()
for dir in "teaches/$game" "archive/$game"; do [ -d "$dir" ] && paths+=("$dir"); done
[ ${#paths[@]} -gt 0 ] || { echo "No game called $game" >&2 && exit 1; }

git --no-pager log --format='%cs %h %s' "$since..HEAD" -- "${paths[@]}"
echo
git diff --word-diff=color "$since" -- "${paths[@]}" ':!*.json'
