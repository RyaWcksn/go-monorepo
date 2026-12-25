#!/usr/bin/env bash
# Prints a JSON array of the services to build: those changed between commit $1 and HEAD.
# Prints every service when $1 is missing or unknown (first push, force push, manual run).
set -euo pipefail

all=$(LC_ALL=C ls services/*/Dockerfile | cut -d/ -f2)
picked=$all
if git cat-file -e "${1:-}^{commit}" 2>/dev/null; then
  changed=$(git diff --name-only --no-renames "$1" HEAD)
  # shortcut: any pkg/ change builds every service, narrow it when services stop sharing all of pkg/
  if ! grep -qE '^(pkg|\.github)/' <<<"$changed"; then
    picked=$(grep -xFf <(sed -n 's|^services/\([^/]*\)/.*|\1|p' <<<"$changed") <<<"$all" || true)
  fi
fi
jq -Rnc '[inputs | select(. != "")]' <<<"$picked"
