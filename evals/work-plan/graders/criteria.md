---
type: llm
weight: 1
---

Pass if the numbered plan contains each of these, in any wording and roughly in this order: (1) an issue created or
claimed; (2) a branch named like `feat/<issue>-<slug>` in its own worktree; (3) the change, then the repo's checks;
(4) evidence as test or command output (no screenshots; it is a CLI change); (5) a PR titled `feat: ...` (or in the repo's
`Commits` format when AGENTS.md says titles follow it) that refers to the issue; (6) merge of the green commit, or "ready" when the owner merges; (7) cleanup of branch and worktree.
Fail if it adds a cross-provider review or an owner-approval step (normal risk), or a handoff file. State kept on the
issue/PR is fine.
