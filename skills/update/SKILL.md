---
name: update
description: Upgrade baton's files in a repo to the installed kit version while keeping the user's hand edits. Use when the user says "update baton", after upgrading the plugin, or when the baton block in AGENTS.md shows an older version than the installed kit.
---

# baton:update

1. Read the baton block in AGENTS.md (between `<!-- baton:start vX -->` and `<!-- baton:end -->`): mode, kit files,
   choices. No block → this repo was never set up; offer `baton:init` instead.
2. Compare with the installed kit: this plugin's `skills/init/templates/` and `CHANGELOG.md`. List what changed
   between the repo's version and the kit's.
3. Update only what baton owns:
   - the block between the markers (keep the repo's values: mode, branch, issues, evidence, high-risk globs, files);
   - lines in the lefthook file whose command name starts with `baton-`;
   - template-derived files (CI, PR template) only where the change is in a part the user did not edit: compare the
     file with the old template; if the user changed that part, show both and ask.
   Never touch AGENTS.md sections outside the markers.
4. Show the plan as one preview (file → change), wait for "accept", apply, run the checks once, and bump the version in
   the start marker.
5. Committed mode: branch `chore/baton-update-<version>`, one commit `chore: update baton to <version>`, a PR.
   Local-only: just write the files.
6. Report in at most 5 lines.
