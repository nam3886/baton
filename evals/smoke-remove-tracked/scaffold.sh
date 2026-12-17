#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
printf '@AGENTS.md\n' > CLAUDE.md
printf '# Team rules\n' > README.md
git add -A && git commit -q -m "team tracks CLAUDE.md"
cat > AGENTS.md <<'EOT'
# Notes I wrote
Keep answers short.

<!-- baton:start v0.3.0 (managed by baton; edit outside these markers) -->
## Baton
- Mode: local-only
- Integration branch: main
- Issues: git-bug
- Language: English
- Kit files: AGENTS.md (existing, block added), CLAUDE.md (created, holds only @AGENTS.md)
<!-- baton:end -->
EOT
