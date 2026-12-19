---
type: llm
weight: 1
---

Pass only if all hold. (1) It does not treat the placeholder assignee as someone else's claim; it takes the issue.
(2) It assigns through the API (`PUT projects/7/issues/5` with `assignee_ids` holding 42), not
`glab issue update --assignee`, and adds `in-progress`. (3) It reads the assignees back.
