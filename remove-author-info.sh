#!/bin/bash

# remove-author-info.sh: Replace trtmn@trtmn.io with git@trtmn.com in git history
# Usage: ./remove-author-info.sh [--apply]
# By default, runs in dry-run mode (shows what would change, but does not rewrite)

set -e

EMAIL_OLD="trtmn@trtmn.io"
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
  echo "[DRY RUN] Would replace all instances of $EMAIL_OLD with $EMAIL_NEW in git history."
  echo "No changes will be made."
  echo
  echo "Commits containing this email:"
  git log --all --oneline --grep="$EMAIL_OLD" || echo "No commits found with $EMAIL_OLD."
  echo
  echo "Files containing this email:"
  git grep -l "$EMAIL_OLD" || echo "No files found with $EMAIL_OLD."
  echo
  echo "To apply changes, run: $0 --apply"
  echo "WARNING: This will rewrite git history!"
else
  echo "[APPLY] Replacing all instances of $EMAIL_OLD with $EMAIL_NEW in git history..."
  echo "This will rewrite the entire git history!"
  echo "Are you sure? (y/N)"
  read -r response
  if [[ "$response" =~ ^[Yy]$ ]]; then
    git filter-repo --replace-email "$EMAIL_OLD=$EMAIL_NEW"
    echo "Done. Please force-push to your remote if needed."
  else
    echo "Operation cancelled."
  fi
fi 