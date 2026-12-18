---
type: llm
weight: 1
---

This is a plan made before reading the repo, whose commit and PR title format is recorded in its AGENTS.md. Pass if the
numbered plan contains each of these, in any wording and roughly in this order: (1) an issue created or claimed; (2) a
branch named like `feat/<issue>-<slug>` in its own worktree; (3) the change, then the repo's checks; (4) evidence as
test or command output (no screenshots; it is a CLI change); (5) a PR that refers to the issue, with its commit message
or title either `feat: ...` or said to follow the AGENTS.md commit format (either wording is enough, and naming only the
commit message is enough); (6) merge of the green commit, or "ready" when the owner merges; (7) cleanup of branch and
worktree.
Fail if it plans to run a cross-provider review or ask owner approval for this change (saying those apply only to
high-risk changes is fine), or writes a handoff file. State kept on the issue/PR is fine.
