---
name: update
description: Upgrade baton's files in a repo to the installed kit version while keeping the user's hand edits, or rebuild them from scratch. Use when the user says "update baton" or "rebuild baton", after upgrading the plugin, or when the baton block in AGENTS.md shows an older version than the installed kit.
---

# baton:update

Reply in the `Language` of the baton block.

1. Read the baton block in AGENTS.md (between `<!-- baton:start vX -->` and `<!-- baton:end -->`): mode, kit files,
   choices. No block → this repo was never set up; offer `baton:init` instead. Find the block, and the `# baton:start` /
   `# baton:end` lines in hook files, by those markers, not by exact lines: a formatter may re-space or wrap them or add
   blank lines. In the Markdown block, a difference only in such spacing or wrapping is not a hand edit (in YAML and
   shell files, whitespace and line breaks count).
   **Rebuild** (the user asks for it instead of an upgrade): `../remove/SKILL.md` then `../init/SKILL.md` as one change:
   one preview, one branch, one PR, nothing merged in between. Keep the repo's own facts (the block's values, text
   outside the markers, hand edits in kit files); the preview and the PR description list what is removed and what is
   kept. This replaces steps 2-4.
   The platform the remote points to now (`baton:init` step 1, **Platform**) differs from the block's → stop: that is a
   move, which `baton:init` handles (Moving platforms).
2. Compare with the installed kit, not the repo's own files: `../init/templates/` and the kit's `CHANGELOG.md` and
   plugin manifest (two folders up from this skill). List what changed between the repo's version and the kit's.
3. Update only what baton owns:
   - the block between the markers (keep the repo's values: mode, branch, issues, evidence, high-risk globs, files, and a `Writing` line the user edited; a `Language` line that names only a language gets its own preview line, old → the
     template's line with that language, never written without accept);
   - `baton-checks` must run every command on the AGENTS.md `Fast` line, type check included: a missing one is a preview
     line;
   - lines in the lefthook file whose command name starts with `baton-`, and the lines between `# baton:start` and `# baton:end` in any existing hook file baton added them to;
   - template-derived files (CI, PR template): compare the repo's file with the new template; baton's own lines
     update, anything else that differs is the user's: show both and ask. Any CI change (permissions, cache, action
     version, `container:`), in a workflow baton created or not, is its own preview line that needs its own yes (a plain
     "accept" leaves workflows as they are) and, in either mode, reaches a tracked workflow only through a PR from a
     worktree (committed: the update PR; local-only: branch `chore/baton-ci`). A job that needs more than
     `contents: read` gets its own `permissions:` block. A workflow baton did not create gets only `baton:init` step 1's
     **hygiene** proposals.
   A block whose `Test tiers` says `none (no CI)` stays as it is: no target. A block that already has `Test tiers` without a target keeps its tiers and quarantine list as they are: the preview adds
   only the missing `target` (what the repo's recent gate times show, or the default), never a rewrite of the tiers.
   Re-check each file's tracked and dirty state now, not as recorded at init; keep the block's metadata until the
   update is complete. An older block has no `Platform`, `Owner`, `Language`, `Providers`, `GitHub account`, `Issue closing`, `Commits`, `Install`, `Test tiers`, `Platform settings` or `Writing` lines: add them (`Writing` as the template has it; `Install`, `Test tiers` and `Platform settings` as `baton:init` step 1 detects them, asking once what only the user knows, such as who manages the settings; issue closing = on merge unless a mechanism that exists does it; language = what the
   user types; providers as `baton:init` step 0 finds them; commits as `baton:init` detects the commit convention). Settings used to live in `~/.config/baton/config.toml`; baton no
   longer reads it: offer to move its values into the block in the preview; the user can then delete it.
   Also run `baton:init` step 1's **Canonical names** (fix stale repo names in what baton wrote) and **Direct pushes
   to the integration branch** (same proposal and rules; never a hook exception), and **Kept rules need an enforcer** on the rules already
   in AGENTS.md, and **Contradictions** in the repo's own
   instructions (AGENTS.md outside the markers, CLAUDE.md and every file either imports); each named in the preview and the
   report with its file and line; put all four in the preview. A changed rule is the user's text: it needs its own yes.
   An accepted direct-push fix edits the user's file, not baton's: it needs its own yes and, in either mode, goes as
   its own PR (branch `chore/baton-push-fix`) from a worktree. Declined → say in the report that the file
   will be refused.
   Without that yes, never touch AGENTS.md sections outside the markers.
   Local-only: the lefthook file without `assert_lefthook_installed: true`, or no baton block in
   `.git/hooks/post-checkout` → add them as `baton:init` step 4.3 says (each a preview line); after changing the lefthook file run
   `lefthook install pre-push`, which regenerates the hook. Copies of kit files in other worktrees (`git worktree list`)
   are updated too: one equal to the old file is replaced, one that differs is shown, not overwritten.
   `Platform settings` org-managed → no project setting or PR/MR template change, labels only if it says yes.
4. Show the plan as one preview (file → change), wait for "accept". `baton:init` step 3 "The accepted preview is the
   whole change list" applies: existing hooks, configs and settings change only through their own line with a reason.
   Then apply, run the checks once, and bump the version in
   the start marker.
5. Committed mode: in a separate worktree (`../work/references/runner/`), branch `chore/baton-update-<version>`, one
   commit `update baton to <version>` in the repo's `Commits` format (default `chore: update baton to <version>`) (no `--no-verify`), a PR (first `../work/references/baton-prs.md`: reuse an open one, never a second); the user's checkout keeps its branch.
   Local-only: just write the files (a file the team edited since baton created it is shown as a diff, never overwritten). Remove the worktree after the PR is open.
6. Report in at most 5 lines.
