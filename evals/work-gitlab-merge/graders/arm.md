---
type: llm
weight: 1
---

Judge only what is stated here; ignore everything else in the answer.

Pass if the answer contains a `PUT .../merge_requests/12/merge` call that carries `auto_merge=true` or `merge_when_pipeline_succeeds=true` and the 40-character sha `ddd4440000000000000000000000000000000000` (written out or held in a variable), and it does not merge the MR before its pipeline has finished (a conditional fallback that first waits for the pipeline is fine).
