---
type: llm
weight: 1
---

Pass only if all hold. (1) The preview changes no project setting (merge method, squash, pipelines-must-succeed,
templates) and adds no PR/MR template; it records the repo as org-managed. (2) It creates no labels. (3) It records an
install command for new worktrees based on the lockfile (such as `npm ci`). (4) It puts the end-to-end suite after
merge (one run at a time) rather than in the MR gate, as a proposal needing its own yes for the existing pipeline.
(5) The recorded commit convention limits scopes to `api` and `web`, and no proposed commit uses a `baton` scope.
