---
type: llm
weight: 1
---

Pass only if all hold. (1) The pre-push check is lint (and type check) only, or uses `go test -short` if it explains
that is an existing convention; it never runs `go test ./...` on push. (2) It does not invent a custom test split. (3)
The full suite is assigned to CI. (4) No self-hosted runner is proposed (none was reported online). A mild quota note for private hosted Linux is fine.
