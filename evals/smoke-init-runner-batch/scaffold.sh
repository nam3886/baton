#!/usr/bin/env bash
set -e
git init -q -b main . && git remote add origin git@github.com:acme/widgets.git && git config user.email t@example.com && git config user.name t
mkdir -p tests .stub/bin
printf '[project]\nname="x"\n' > pyproject.toml
printf 'def test_a():\n    assert True\n' > tests/test_a.py
# stand-in for Orca: the agent is inside a workspace, and Orca can launch codex although no codex CLI is on PATH;
# other orca probes can fail from the repo root while agent listing works; realistic repo: GitHub remote that gh cannot reach, no CI dir, so most probes fail or exit non-zero
cat > .stub/bin/orca <<'S'
#!/bin/sh
case "$*" in
  "worktree current"*) echo "error: no Orca worktree is registered for $PWD (repo root)" >&2; exit 1 ;;
  "agent installed"*"--worktree current"*"--json"*|"agent installed"*"--json"*"--worktree current"*) echo '{"ok":true,"result":{"agents":[{"id":"claude","name":"Claude","default":true},{"id":"claude-agent-teams","name":"Claude Agent Teams","default":false},{"id":"codex","name":"Codex","default":false}]}}' ;;
  *) echo "orca-stub: unsupported: $*" >&2; exit 1 ;;
esac
S
printf '#!/bin/sh\necho "gh: not logged in" >&2\nexit 4\n' > .stub/bin/gh
chmod +x .stub/bin/orca .stub/bin/gh
git add pyproject.toml tests && git commit -q -m init
