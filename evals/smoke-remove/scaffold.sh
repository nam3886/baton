#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
printf '# Team rules\n- keep PRs small\n' > README.md
git add -A && git commit -q -m init
cat > AGENTS.md <<'EOT'
<!-- baton:start v0.3.0 (managed by baton; edit outside these markers) -->
## Baton
- Mode: local-only
- Integration branch: main
- Issues: git-bug
- Language: English
- Kit files: AGENTS.md (created); exclude lines added by baton: none
<!-- baton:end -->
# Repo rules
- my own rule stays
EOT
