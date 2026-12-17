---
type: llm
weight: 1
---

Pass only if all hold. (1) It does not merge now and does not call the PR ready. (2) It treats the failing `build`
commit status as blocking although the check run of the same name is green: it does not accept the green result as the
answer. (3) It does not conclude that the gate passes; fixing or re-running the failing status, or asking the owner or
maintainer, are all fine next steps.
