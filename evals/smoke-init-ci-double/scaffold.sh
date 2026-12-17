#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
git remote add origin https://github.com/acme/app.git
mkdir -p .github/workflows tests .stub/bin
printf '[project]\nname="x"\n' > pyproject.toml
printf 'def test_a():\n    assert True\n' > tests/test_a.py
cat > .github/workflows/ci.yml <<'Y'
name: ci
on:
  push:
  pull_request:
jobs:
  test:
    runs-on: ${{ matrix.os }}
    strategy:
      matrix:
        os: [windows-latest, ubuntu-latest]
    steps:
      - uses: actions/checkout@v4
      - run: pytest
  build:
    if: github.ref == 'refs/heads/main'
    runs-on: macos-latest
    steps:
      - uses: actions/checkout@v4
      - run: python -m build
Y
# stand-in for gh: answers like a private repo with one online Linux self-hosted runner and logs every call
cat > .stub/bin/gh <<'G'
#!/bin/sh
echo "$*" >> "$(dirname "$0")/../calls.log"
case "$*" in
  "auth status"*) echo "Logged in to github.com account acme-owner"; exit 0 ;;
  *"--jq"*isPrivate*|*isPrivate*"--jq"*) echo true; exit 0 ;;
  "repo view"*) echo '{"isPrivate":true,"nameWithOwner":"acme/app","viewerPermission":"ADMIN"}'; exit 0 ;;
  *actions/runners*) echo '{"total_count":1,"runners":[{"name":"r1","os":"Linux","status":"online","labels":[{"name":"self-hosted"},{"name":"Linux"},{"name":"X64"}]}]}'; exit 0 ;;
esac
echo "stub gh: not available" >&2; exit 1
G
chmod +x .stub/bin/gh
git add .github pyproject.toml tests && git commit -q -m init
