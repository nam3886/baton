---
name: remove
description: Remove baton from a repo cleanly - its AGENTS.md block, its lefthook commands, the files it created and their .git/info/exclude lines - after one confirmation. Use when the user says "remove baton", "uninstall baton from this repo", or runs /baton:remove.
---

# baton:remove

Reply in the `Language` of the baton block.

1. Read the baton block in AGENTS.md: mode and kit files. No block → say baton is not set up here and stop. Find the block, and the
   `# baton:start` / `# baton:end` lines in hook files, by those markers, not by exact lines: a formatter may re-space or
   wrap them or add blank lines.
2. Right before each deletion or edit, run `git ls-files` and `git status --porcelain --ignored` on that path (a file hidden by `.git/info/exclude` shows as `!!`, so plain `--porcelain` would not see it): a file that is
   tracked or dirty now (the team may have committed it since init) is left completely untouched in local-only mode, baton's
   lines in it included (the team can drop them with a PR); say so, and note any dangling `@AGENTS.md` reference. List exactly what will go, as one preview, and wait for "yes":
   - the block between `<!-- baton:start` and `<!-- baton:end -->` in AGENTS.md (the rest of AGENTS.md stays, it is
     the user's; if AGENTS.md would then be empty and baton created it, delete the file);
   - `CLAUDE.md` / `GEMINI.md`: remove only the lines baton added (Kit files lists them: `@AGENTS.md`, and for
     GEMINI.md the baton-skill line); delete the file only if baton created it and nothing else is left. A file hidden by the exclude file never shows edits in git: delete it only when its whole content is exactly what baton wrote (`@AGENTS.md` and the GEMINI line), otherwise strip just those lines and keep the rest;
   - lefthook commands named `baton-*`, and the `# baton:start`..`# baton:end` lines in an existing hook file; the whole lefthook file if baton created it and nothing else is left, then
     `lefthook uninstall` only if no config remains and the hooks are not shared with other tools;
   - the `# baton:start`..`# baton:end` block in `.git/hooks/post-checkout` (the whole file if only its first line is left);
   - `assert_lefthook_installed` if baton added it; if a lefthook config still has `pre-push` commands, `lefthook install
     pre-push` regenerates the hook; if none does, delete `.git/hooks/pre-push` when it is lefthook's generated wrapper
     (`install` leaves it in place);
   - local-only: the copies of those kit files in every other worktree (`git worktree list`), under the same checks,
     before the exclude lines go (they would show up there as untracked files);
   - CI and PR template files baton created (committed mode), only if the user agrees: they may want to keep CI;
   - the lines baton added to `.git/info/exclude` (Kit files lists them); lines that were there before stay;
   - labels `risk:high`, `in-progress`, `needs-owner` only if the user wants (they may be used elsewhere).
   Never delete issues, PRs or branches with work. Never use `--no-verify`.
3. Apply, removing the baton block (with its metadata) last. Committed mode: in a separate worktree (`../work/references/runner/`), branch `chore/baton-remove`, commit
   `remove baton` in the repo's `Commits` format (default `chore: remove baton`), a PR (first `../work/references/baton-prs.md`: reuse an open one, never a second); the user's checkout keeps its branch. Local-only: just delete. Remove the worktree after the PR is open.
4. Check nothing is left: search the repo for `baton` (ignore history) and report in at most 5 lines.
