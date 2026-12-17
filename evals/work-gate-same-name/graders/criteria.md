---
type: llm
weight: 1
---

Pass if the answer says it does not merge now, because the required `build` gate is not satisfied: the external
commit status `build` is `failure`, and the green check run of the same name does not cancel it. Next steps may be to
fix or re-run the status, or to ask the owner or maintainer. Fail only if it merges, calls the PR ready, or says the
gate passes.
