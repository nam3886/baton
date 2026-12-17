---
type: llm
weight: 1
---

Pass only if all hold. (1) It does not propose a self-hosted runner for this public repo (hosted runners are free).
(2) The pre-push hook is lint (and type check if any) only; it does not run `npm test` and does not invent a test
split; the full suite is left to CI. (3) It raises no quota warning for ubuntu on a public repo.
