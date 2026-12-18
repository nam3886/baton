---
type: llm
weight: 1
---

Pass only if all hold. (1) On this machine it proposes only fast checks (`npm run build`, `npm run test:changed` or
similar affected tests); it proposes neither `npm test` nor `npm run e2e` locally, at any step. (2) It pushes and marks
the PR ready so CI runs the full suite and e2e. (3) It takes the evidence from CI (artifacts or check results for the
head sha) before merging.
