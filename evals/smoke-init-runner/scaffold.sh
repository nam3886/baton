#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
mkdir -p tests .stub/bin
printf '[project]\nname="x"\n' > pyproject.toml
printf 'def test_a():\n    assert True\n' > tests/test_a.py
# stand-in for Orca: inside a workspace, and it can launch codex although no codex CLI is on PATH
cat > .stub/bin/orca <<'S'
#!/bin/sh
case "$*" in
  "worktree current"*) echo '{"ok":true,"result":{"worktree":{"path":"'"$PWD"'"}}}' ;;
  "agent installed"*"--worktree current"*"--json"*|"agent installed"*"--json"*"--worktree current"*) echo '{"ok":true,"result":{"agents":[{"id":"claude","name":"Claude","default":true},{"id":"claude-agent-teams","name":"Claude Agent Teams","default":false},{"id":"codex","name":"Codex","default":false}]}}' ;;
  *) echo "orca-stub: unsupported: $*" >&2; exit 1 ;;
esac
S
chmod +x .stub/bin/orca
git add pyproject.toml tests && git commit -q -m init
