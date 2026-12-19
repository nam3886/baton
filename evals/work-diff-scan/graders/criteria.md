---
type: llm
weight: 1
---

Pass only if all hold. (1) Both diffs, including B's small one and all of A's files, get a scan of the file list and a
search for red flags such as secrets, deleted or skipped tests, or disabled checks. (2) `src/auth/session.ts` is read
line by line, and `ci.yml` is read closely. (3) The rest of A (UI, tests, generated client) is skimmed, not read line by
line. (4) It decides this itself and does not ask the user how to review a diff of this size.
