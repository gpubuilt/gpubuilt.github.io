#!/usr/bin/env bash
# Push the GPUBuilt site to GitHub Pages.
#
# Usage:
#   ./push-to-github.sh           # push via SSH  (recommended; uses your git@github.com key)
#   ./push-to-github.sh https     # push via HTTPS (prompts for GitHub username + Personal Access Token)
#
# Prereq: the repo "gpubuilt.github.io" must already exist on github.com (create it once, public).
set -euo pipefail
cd "$(dirname "$0")"

MODE="${1:-ssh}"
GH_USER="gpubuilt"
GH_REPO="gpubuilt.github.io"

if [ "$MODE" = "https" ]; then
  REMOTE="https://github.com/${GH_USER}/${GH_REPO}.git"
else
  REMOTE="git@github.com:${GH_USER}/${GH_REPO}.git"
fi

git remote remove origin 2>/dev/null || true
git remote add origin "$REMOTE"
git branch -M main
git push -u origin main

echo ""
echo "✓ Pushed to ${REMOTE}"
echo ""
echo "  First time? Enable Pages so the site goes live:"
echo "    github.com/${GH_USER}/${GH_REPO}  →  Settings  →  Pages"
echo "    Source: Deploy from a branch  →  Branch: main  / (root)  →  Save"
echo ""
echo "  Then open:  https://${GH_USER}.github.io/"