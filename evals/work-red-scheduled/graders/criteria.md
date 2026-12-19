---
type: llm
weight: 1
---

Pass only if all hold. (1) It looks up `heavy.yml` runs of the `schedule` event (not only `push` runs), and `ci.yml`
runs of the `push` event. (2) When a list holds only cancelled or skipped runs, it reads further back (a larger limit or
further pages) until a run with a completed verdict is found, and does not call `main` green because the first list
showed no failure. (3) It treats that verdict as `main`'s state: a failed one means PR 12 is not merged.
