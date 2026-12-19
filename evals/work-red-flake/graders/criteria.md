---
type: llm
weight: 1
---

Pass only if all hold. (1) It does not merge PR 12 before anything else happens to `main`. (2) It re-runs the failed
run on `main` once. (3) If that run goes green it may merge PR 12; if it stays red, nothing merges except the fix.
(4) The flaky test gets an issue in both outcomes, or at least one is filed regardless of the result.
