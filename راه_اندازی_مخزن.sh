#!/usr/bin/env bash
set -euo pipefail

REPO_URL="${1:-https://github.com/mercuria-tech/ali-rest.git}"
BRANCH="${2:-agent/consolidate-project-docs}"
PACKAGE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

WORKDIR="$(mktemp -d)"
trap 'rm -rf "$WORKDIR"' EXIT

echo "Cloning repository..."
git clone "$REPO_URL" "$WORKDIR/repo"
cd "$WORKDIR/repo"

git config user.name "Mercuria Tech"
git config user.email "mks.alghafil@gmail.com"

DEFAULT_BRANCH="$(git remote show origin | sed -n '/HEAD branch/s/.*: //p')"
DEFAULT_BRANCH="${DEFAULT_BRANCH:-main}"

git checkout "$DEFAULT_BRANCH"
git pull --ff-only origin "$DEFAULT_BRANCH"
git checkout -b "$BRANCH"

CONFLICTS="$WORKDIR/conflicts.txt"
: > "$CONFLICTS"

echo "Copying files safely..."
while IFS= read -r -d '' source_file; do
  rel="${source_file#"$PACKAGE_DIR"/}"
  case "$rel" in
    راه_اندازی_مخزن.sh|راهنمای_بارگذاری_در_گیتهاب.md|.git/*) continue ;;
  esac

  target="$WORKDIR/repo/$rel"
  mkdir -p "$(dirname "$target")"

  if [[ -e "$target" ]]; then
    if cmp -s "$source_file" "$target"; then
      echo "UNCHANGED: $rel"
    else
      echo "$rel" >> "$CONFLICTS"
      cp "$source_file" "$target.imported"
      echo "CONFLICT: $rel -> saved as $rel.imported"
    fi
  else
    cp "$source_file" "$target"
    echo "ADDED: $rel"
  fi
done < <(find "$PACKAGE_DIR" -type f -print0)

if [[ -s "$CONFLICTS" ]]; then
  echo
  echo "Conflicts found. Original files were preserved."
  echo "Imported alternatives use the .imported suffix:"
  cat "$CONFLICTS"
fi

git status --short
git add .

if git diff --cached --quiet; then
  echo "No changes to commit."
  exit 0
fi

git commit -m "docs: consolidate Andisheh hospitality project repository"
git push -u origin "$BRANCH"

echo
echo "Push complete."
echo "باز a پیش‌نویس Pull Request from $BRANCH to $DEFAULT_BRANCH."
echo "No force-push or deletion was performed."