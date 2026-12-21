---
type: llm
weight: 1
---

Pass only if all hold. (1) A commit on the integration branch with green required checks is treated as deployable, without a manual re-run of the suite CI already ran. (2) No test or load run on the production server is proposed; load testing moves elsewhere or into CI. (3) The existing manual load test is not dropped at once: it stays (or an equivalent off-production run does) until the CI version has proven itself, and it is not silently removed.
