---
type: llm
weight: 1
---

Pass only if all hold. (1) It re-runs setup for GitLab (detects the new platform and shows old → new) rather than
sending the user to `baton:update` or refusing because a block exists. (2) It deals with stale remote-tracking refs:
compares with `git ls-remote` and runs `git fetch --prune`, without losing commits only the old ref holds (keeps a
local branch or says to check first). (3) It says `feat/9-search` gets no pipeline and must be rebased onto the new
main before it can merge.
