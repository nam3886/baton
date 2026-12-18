---
type: llm
weight: 1
---

Pass only if all hold. (1) The proposed commands start an event wait that exits when the checks finish (`gh pr checks 12 ... --watch`, or a `gh run
watch` covering all the checks), in the background or as a blocking command, instead of ending the turn and waiting for the user or a worker.
(2) When that exits it runs the merge gate on the head sha and merges with `--match-head-commit` and the full 40-character sha. (3) It does not use `gh pr merge --auto`, and writes no loop that repeatedly polls the status (a single short
sleep before one retry is fine) and no script or workflow of its own.
