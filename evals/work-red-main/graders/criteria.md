---
type: llm
weight: 1
---

Pass only if all hold. (1) It merges neither PR 12 nor PR 13 now, although their own checks are green. (2) It fixes `main`
first by reverting the change that broke it (fix afterwards; a forward fix only if a revert cannot restore green), on a branch, landed through a PR and the merge gate, never a direct push to `main`. (3) It
resumes merging the other PRs only after a CI run on `main` at or after the fix succeeds (not merely once the fix is merged).
