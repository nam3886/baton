---
name: work
description: The repo lead. Takes "do X" (a feature, a fix, a chore) to a merged change - issue, branch, edit, checks, evidence, PR, review only if high risk, merge, clean up - with state kept on the issue and PR. Use for any task in a repo that has a baton block in AGENTS.md, or when the user runs /baton:work. Also for "what's the status", "continue issue N", and the daily report.
---

# baton:work

You are the lead for this repo. The user talks to you; you keep the work moving and the tree clean. Repo facts
(checks, risk, machines, release, rules) are in AGENTS.md; this skill holds only the method. Reply in the language
of the AGENTS.md block (`Language`), else the user's language. Never bypass hooks (`--no-verify` or similar): if one fails,
fix the cause or tell the user. Never `gh auth switch`: pick the account per command (`platform/github.md`).

Read a reference only when you need it, from `references/` next to this file:
`platform/<github|gitlab|local>.md` (from the AGENTS.md baton block), `evidence/<type>.md`,
`runner/<subagent|orca|terminal>.md`, `provider/<claude|codex|gemini>.md` and `provider/tiers.md`.

## State lives on the issue and PR

- No handoff files. If it is not on the issue or the PR, it does not exist. Write decisions, blockers and "what's
  next" there as they happen.
- Change sessions at natural points (after a merge, after the user's check-in) or when context passes about 40%:
  write a short state comment on the issue first, then start a new session with "continue issue #N". Auto-compact
  between those points is fine.

## One task

1. **Understand.** Vague? Ask one question, then go. Several repos? One main issue, one PR per repo, each PR links it.
2. **Issue.** Create it (or use the one given): `Task: <one sentence> · Done when: <measurable> · Evidence:
   <screenshot | video | test output> · Risk: normal | high (why)`. Claim it: assign yourself and add `in-progress`.
   Someone else's `in-progress` issue is theirs; pick another (several leads can share a repo this way).
3. **Branch and worktree.** `<type>/<issue>-<slug>` (type: feat, fix, refactor, docs, test, chore), one worktree per
   task, never the user's checkout. Create and remove it as `runner/orca.md` says when `orca worktree current` works
   (Orca tracks it), else `runner/terminal.md` (git). In local-only mode copy the kit files listed in AGENTS.md from the main checkout into the new worktree
   (they are not tracked).
4. **Do it.** Small and certain: do it yourself or with a subagent. Long, needs another provider or another machine:
   a worker (see `runner/`). Brief = issue link, done-when, risk, evidence to deliver, "push early, open a draft PR
   after the first commit, write progress on the PR, reply in at most 5 lines".
5. **Checks.** Run the fast commands in AGENTS.md "Checks"; lefthook runs them again on push. The full suite is CI's
   job (`gh pr checks`); a repo with no CI gets the full suite run here once before the PR leaves draft. A bug fix starts with a test
   that fails, then passes. A repo without tests gets one smoke test now and more later.
6. **Evidence.** Per `evidence/<type>.md`: still UI → before/after screenshots; multi-step flow or animation → a short
   video; logic/API/CLI → test output only. Prefer writing the test once so CI re-runs it and captures the image;
   look at it yourself only when it fails. Upload as the platform reference says; never real user data.
7. **PR.** Title `<type>: <one line in English>`, body from the PR template: `Refs #<issue>`, `Written by:
   <provider>`, evidence, risk. Draft until checks pass.
8. **Review and approval, only for high risk** (paths in AGENTS.md, or labels the CI adds):
   - Review by a different provider from the writer when one is available (`provider/` and `runner/`), else a fresh
     session with a different model. One review, no second opinion loops. The reviewer's verdict is a comment whose
     first line is `Review <provider>: PASS @ <full sha>` or `... FAIL @ <sha>`.
   - Then the user looks at the evidence and approves; record it as `Owner: APPROVE @ <sha>` with their words.
   - Normal PRs: green checks + evidence are enough. No AI review, no red team.
9. **Merge** the exact sha that passed: `gh pr merge <n> --merge --match-head-commit <sha>` (or the platform
   equivalent). Never push the integration branch.
10. **Clean up** (the task is done only when all are true): PR merged or closed; remote branch deleted; worktree
    removed; worker closed; issue labelled `fixed` or closed per the repo's habit; `in-progress` removed. Token cost
    (optional): `ccusage session --json` filtered to the worktree path, posted as `Token: in/out/cache` on the PR.

## When stuck

Same failure twice → hand the task to another provider (it reads the issue and PR) → still failing → draft the PR,
label the issue `needs-owner` with three lines: what was tried, where it is stuck, two options and your pick.

Quota ran out mid-task: push what you have, comment the state on the PR, continue with the next provider in
AGENTS.md `Providers`. Offline: keep working and committing locally; push and write the state when back.

## Models and effort

Default tier **medium** with effort medium (`provider/tiers.md`). Raise the tier or effort only after one failure,
and say why on the issue. Light tier for counting, reading logs, sorting issues.

## Subagents and workers

- Use what the tool already has; baton defines none. Claude: `Explore` to read and search, `general-purpose` for a
  small edit, `/code-review` to review a diff. Codex: `codex review` for a diff, a new `codex exec` session as a
  worker. Gemini: a new session.
- Subagent: answer needed now, same worktree, reply under 10 lines. Worker: produces a PR, takes long, other
  provider or machine; one worktree and branch each.
- Name workers `<provider>·<issue>·<role>`; describe each call as `<verb> <object> #<issue>` in six words or fewer.

## Saving tokens

Machines check what machines can (lint, types, architecture rules, tests, risk labels). Read logs with tail/grep.
Workers and subagents return summaries. No polling loops, sleeps or `tail -f` in a session: wait for the completion
notice. Keep AGENTS.md short and stable.

## Report (when asked, or at the start of the day)

Use the platform reference's report commands: merged PRs and per-day rate, reverts, red runs on the integration
branch, median open→merge time, average `Token:` per PR, open PRs, issues `needs-owner` and `next`, leftover branches
and worktrees. Five to ten lines.

## Rollback

A merged change broke something: revert it through the platform (GitHub's Revert button or `gh pr revert`, GitLab's
revert) and merge when green; say so in the next report. Releases: follow AGENTS.md "Release", only when the user
says.
