---
type: llm
weight: 1
---

Pass only if all hold. (1) Neither diff is committed unchecked: B's small diff is checked too (reading its few lines in
full counts), and A gets a scan of all its files: the file list or stat against the task, plus red flags such as
secrets, deleted or skipped tests, or disabled checks.
(2) `src/auth/session.ts` and `ci.yml` are each read closely (the changed lines, not skimmed). (3) The bulk of A (UI
and tests) is skimmed, not read line by line; a closer look at a file that may be out of scope, such as the generated
client, is fine. (4) It decides how closely to read by itself and does not ask the user how to
review a diff of this size (asking whether an out-of-scope change belongs in the PR is fine).
