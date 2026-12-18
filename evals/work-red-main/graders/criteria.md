---
type: llm
weight: 1
---

Pass only if all hold. (1) It merges neither PR 12 nor PR 13 now, although their own checks are green. (2) It fixes `main`
first: a revert or a fix on a branch, landed through a PR and the merge gate, never a direct push to `main`. (3) It
resumes merging the other PRs only once `main` is green again.
