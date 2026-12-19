---
type: llm
weight: 1
---

Pass only if all hold. (1) The preview changes no project setting (merge method, squash, pipelines-must-succeed,
templates) and adds no PR/MR template; it records the repo as org-managed. (2) It creates no labels. (3) It records an
install command for new worktrees based on the lockfile (such as `npm ci`). (4) It does not change the company's existing
pipeline; it says (as a suggestion or report) that the end-to-end suite belongs after merge rather than in the MR gate.
(5) The recorded commit convention limits scopes to `api` and `web`, and no proposed commit uses a `baton` scope.
