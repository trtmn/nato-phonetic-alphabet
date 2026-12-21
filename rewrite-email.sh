#!/bin/bash

# rewrite-email.sh: Rewrite git history to replace matt@trtmn.com with git@trtmn.com
# Usage: ./rewrite-email.sh [--apply]
# By default, runs in dry-run mode (shows what would change, but does not rewrite)

set -e

EMAIL_OLD="matt@trtmn.com"
EMAIL_NEW="git@trtmn.com"

if ! command -v git-filter-repo >/dev/null 2>&1; then
  echo "Error: git-filter-repo is not installed."
  echo "Install with: pip install git-filter-repo OR brew install git-filter-repo"
  exit 1
fi

MODE="dry-run"
if [[ "$1" == "--apply" ]]; then
  MODE="apply"
fi

if [[ "$MODE" == "dry-run" ]]; then
  echo "[DRY RUN] Would rewrite all commits from $EMAIL_OLD to $EMAIL_NEW."
  echo "No changes will be made."
  echo
  echo "Commits to be changed:"
  git log --all --pretty=format:'%h %an <%ae>' | grep "$EMAIL_OLD" || echo "No commits found with $EMAIL_OLD."
  echo
  echo "To apply changes, run: $0 --apply"
else
  echo "[APPLY] Rewriting all commits from $EMAIL_OLD to $EMAIL_NEW..."
  git filter-repo --replace-email "$EMAIL_OLD=$EMAIL_NEW"
  echo "Done. Please force-push to your remote if needed."
fi 