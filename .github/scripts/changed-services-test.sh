#!/usr/bin/env bash
# Checks changed-services.sh against a throwaway git repo.
set -euo pipefail
script=$(realpath "$(dirname "$0")/changed-services.sh")
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
git init -q
git config user.name test
git config user.email test@example.com
git config commit.gpgsign false
commit() { git add -A && git commit -qm x; }
check() { # name, expected, base
  got=$(bash "$script" "$3")
  [ "$got" = "$2" ] || { echo "FAIL $1: want $2, got $got"; exit 1; }
  echo "ok   $1"
}

mkdir -p pkg/ping services/api-{a,b,aa}
touch pkg/ping/ping.go services/api-{a,b,aa}/Dockerfile
commit
check "no base builds all" '["api-a","api-aa","api-b"]' ""
check "unknown base builds all" '["api-a","api-aa","api-b"]' 0000000000000000000000000000000000000000
echo x > services/api-a/main.go; commit
check "one service" '["api-a"]' HEAD~1
echo x > README.md; commit
check "docs only builds none" '[]' HEAD~1
check "several commits" '["api-a"]' HEAD~2
echo x > pkg/ping/ping.go; commit
check "shared code builds all" '["api-a","api-aa","api-b"]' HEAD~1
git rm -qr services/api-b; commit
check "deleted service is skipped" '[]' HEAD~1
