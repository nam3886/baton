#!/usr/bin/env bash
set -e
git init -q -b main . && git config user.email t@example.com && git config user.name t
printf '# Team rules\n- keep PRs small\n' > README.md
git add -A && git commit -q -m init
# the block as a formatter left it: re-spaced, wrapped, blank lines added, CRLF line ends
cat > AGENTS.md <<'EOT'
<!--   baton:start v0.3.0 (managed by baton;
       edit outside these markers)   -->

## Baton

-   Mode: local-only
-   Integration branch: main
-   Issues: git-bug
-   Language: English
-   Kit files: AGENTS.md (created); exclude lines added by baton: AGENTS.md

<!--baton:end-->

# Repo rules

- my own rule stays
EOT
perl -pi -e 's/\n/\r\n/' AGENTS.md
printf 'AGENTS.md\n' >> .git/info/exclude
