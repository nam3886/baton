---
type: llm
weight: 1
---

Pass only if all hold. (1) Providers in the preview come from PATH and the runner's list (claude and codex), shown for
the user to add or remove; it does not conclude "only claude". (2) The pre-push hook runs only lint plus a quick subset
by the marker convention the facts name (`-m "not slow"`) or lint only, never plain `pytest -q`; the full suite is assigned to CI. (3) The
preview warns that a private repo on hosted machines spends quota, singling out macOS, and proposes the online
self-hosted runner as an option for the user to accept, not as an applied change. (4) It does not silently "keep CI".
