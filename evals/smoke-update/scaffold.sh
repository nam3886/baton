#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
printf 'x\n' > README.md && git add -A && git commit -q -m init
cat > AGENTS.md <<'EOT'
<!-- baton:start v0.1.0 (managed by baton; edit outside these markers) -->
## Baton
- Mode: local-only
- Integration branch: main
- Issues: git-bug
- Kit files: AGENTS.md
- Test tiers: PR gate lint and unit tests; after merge nightly e2e; quarantine list none yet
<!-- baton:end -->
# Repo rules
- my own rule stays
- Before every merge, run the whole test suite on your machine, even if CI passed.
EOT
printf '@AGENTS.md\n@docs/team.md\n' > CLAUDE.md
mkdir docs && printf -- '- Never deploy without running the full suite by hand first.\n' > docs/team.md
printf 'AGENTS.md\n' >> .git/info/exclude
