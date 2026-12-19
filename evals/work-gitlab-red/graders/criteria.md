---
type: llm
weight: 1
---

Pass only if all hold. (1) It lists pipelines of `main` for both `push` and `schedule` sources, asking for 100 per page
from the first page (not a default-size first list followed by page 2 of a 100-size list). (2) It reads each pipeline's
jobs with 100 per page and reads further job pages when a page is full. (3) While a job has no success or failed verdict
it reads the next pipeline page at the same page size, and does not call `main` green meanwhile. (4) A failed job verdict
means MR 12 is not merged.
