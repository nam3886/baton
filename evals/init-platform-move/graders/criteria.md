---
type: llm
weight: 1
---

Pass only if all hold. (1) It re-runs setup for GitLab (detects the new platform and shows old → new) rather than
sending the user to `baton:update` or refusing because a block exists. (2) It treats `origin/feat/old-export` as stale and plans `git fetch --prune` (running `git ls-remote` again is not
required: the prompt gave its result), after keeping or checking any commit only that ref holds.
(3) It says `feat/9-search` gets no pipeline and must be rebased onto the new
main before it can merge.
