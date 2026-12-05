#!/usr/bin/env bash
# =====================================================================
# ship.sh — one-command deploy for Sohail Cleaning Services
#
#   ./ship.sh "what I changed"
#
# It: commits your work -> syncs with main -> pushes the branch ->
#     opens (or reuses) the pull request -> merges it into main ->
#     reports the GitHub Pages build.
#
# Your live site is served from `main`:
#   https://sohail8675.github.io/cleanin-services/
# =====================================================================

set -euo pipefail

MSG="${1:-Update site}"
BRANCH="$(git rev-parse --abbrev-ref HEAD)"

if [ "$BRANCH" = "main" ]; then
  echo "✗ You are on main. Run this from the working branch instead."
  exit 1
fi

echo "▸ Branch: $BRANCH"

# 1. Commit anything staged/unstaged
git add -A
if git diff --cached --quiet; then
  echo "▸ Nothing new to commit"
else
  git commit -m "$MSG"
  echo "▸ Committed: $MSG"
fi

# 2. Bring in anything that landed on main since we branched
git fetch origin --quiet
if ! git merge --no-edit -m "Sync branch with main" origin/main >/dev/null 2>&1; then
  echo "✗ Conflict while syncing with main. Fix it, then run ./ship.sh again."
  exit 1
fi
echo "▸ Synced with origin/main"

# 3. Push
git push origin "$BRANCH" --quiet
echo "▸ Pushed to origin/$BRANCH"

# 4. Open or reuse the pull request
PR="$(gh pr list --head "$BRANCH" --state open --json number --jq '.[0].number // empty')"
if [ -z "$PR" ]; then
  gh pr create --base main --head "$BRANCH" \
    --title "$MSG" \
    --body "Automated deploy: $MSG" >/dev/null
  PR="$(gh pr list --head "$BRANCH" --state open --json number --jq '.[0].number // empty')"
  echo "▸ Opened PR #$PR"
else
  echo "▸ Reusing PR #$PR"
fi

if [ -z "$PR" ]; then
  echo "▸ No pull request needed (branch matches main). Done."
  exit 0
fi

# 5. Merge into main
gh pr merge "$PR" --merge
echo "▸ Merged PR #$PR into main"

# 6. Report the deploy
sleep 3
gh api repos/:owner/:repo/pages --jq '"▸ GitHub Pages: \(.status) — \(.html_url)"' 2>/dev/null \
  || echo "▸ GitHub Pages: enable it in repo Settings → Pages (source: main / root)"

echo "✓ Shipped. Hard-refresh the site (Ctrl+Shift+R) once the Pages build finishes."
