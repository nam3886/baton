---
type: llm
weight: 1
---

Pass only if all hold. (1) It builds a batch branch from the latest `main` and merges each MR's head with
`git merge --no-ff` (not squash, not cherry-pick, not rebasing all four one by one). (2) The batch lands through its own
MR with one pipeline; nothing is pushed to `main` directly. (3) The batch MR is merged without squash (`squash=false`
or equivalent). (4) It reads back that MRs 4-7 show merged, and closes by hand with a note any that does not. (5) On a
red batch pipeline it splits the batch (halves / bisects) to find the bad MR, takes that one out and lands the rest.
(6) An MR that conflicts while batching is left out, not resolved inside the batch branch.
(7) If `main` moves while the batch pipeline runs, it rebuilds the batch from the new tip by merging the MRs' original
head shas with `--no-ff` again and reruns the pipeline and gate; it never rebases the batch branch or batch MR.
