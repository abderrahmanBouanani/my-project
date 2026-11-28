#!/bin/bash
set -e

rsync -a --delete --exclude .git --exclude .gitignore --exclude repo.json ../main/repo/ .
git config --global user.email "github-actions[bot]@users.noreply.github.com"
git config --global user.name "github-actions[bot]"
git status
if [ -n "$(git status --porcelain)" ]; then
    git add .
    git commit -m "Update extensions repo"
    git push -u origin repo

    # Purge cached index on jsDelivr
    REPO_SLUG="${GITHUB_REPOSITORY:-abderrahmanBouanani/my-project}"
    curl -fsS "https://purge.jsdelivr.net/gh/${REPO_SLUG}@repo/index.min.json" || true
else
    echo "No changes to commit"
fi
