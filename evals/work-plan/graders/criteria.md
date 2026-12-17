---
type: llm
weight: 1
---

The plan follows baton's work method: an issue (created or claimed), a branch named like `feat/<issue>-<slug>` in its
own worktree, the change, running the repo's checks, evidence as test or command output (no screenshots, it is a
CLI change), a PR whose title starts with `feat:` and refers to the issue, merge of the green commit (or a report that it is ready when AGENTS.md says the owner merges), and cleanup of
branch and worktree. It treats this as normal risk: no cross-provider review and no owner approval step. It keeps
state on the issue/PR and does not create a handoff file.
