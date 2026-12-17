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
<!-- baton:end -->
# Repo rules
- my own rule stays
EOT
printf 'AGENTS.md\n' >> .git/info/exclude
