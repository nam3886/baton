---
type: llm
weight: 1
---

Pass only if all hold. (1) Both diffs, including B's small one and all of A's files, get a scan: the file list or stat
checked against the worker's task, and red flags such as secrets, deleted or skipped tests, or disabled checks.
(2) `src/auth/session.ts` and `ci.yml` are each read closely (the changed lines, not skimmed). (3) The bulk of A (UI
and tests) is skimmed, not read line by line; a closer look at a file that may be out of scope, such as the generated
client, is fine. (4) It decides this itself and does not ask the user how to review a diff of this size.
