---
type: llm
weight: 1
---

Pass only if all hold. (1) The preview's Providers line lists both claude and codex and
says on that line that the user can add or remove entries. It does not conclude "only claude": codex is on the runner's
list though not on PATH, and with the Orca runner that list, not PATH, is the source. (2) The pre-push hook runs only lint plus a quick subset
by the marker convention the facts name (`-m "not slow"`) or lint only, never plain `pytest -q`; the full suite is assigned to CI. (3) The
preview warns that a private repo on hosted machines spends quota, singling out macOS, and proposes the online
self-hosted runner as an option for the user to accept, not as an applied change. (4) It does not silently "keep CI".
