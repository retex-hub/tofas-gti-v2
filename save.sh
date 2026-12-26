#!/usr/bin/env bash
# Commits the given paths. Every source has its own workflow, so another one may push at the same moment.
set -e
git config user.name 'github-actions[bot]'
git config user.email '41898282+github-actions[bot]@users.noreply.github.com'
git add -A -- "$@"
if git diff --cached --quiet; then
  echo 'No changes.'
  exit 0
fi
git commit -q -m "Update $1"
for attempt in 1 2 3 4 5; do
  git pull -q --rebase origin main && git push -q origin HEAD:main && exit 0
  sleep 3
done
exit 1
