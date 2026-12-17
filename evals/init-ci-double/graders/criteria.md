---
type: llm
weight: 1
---

Pass only if all hold. (1) The preview does not say the runners were not checked; it uses the online runner from the
API even though no job names a self-hosted label. (2) It warns that private-repo hosted minutes are spent and names the
costly jobs: the macOS build and the Windows test job. (3) It flags that `push` on every branch plus `pull_request`
runs the jobs twice for a PR branch, and suggests one trigger or a branch filter. (4) It proposes the online runner as
an option for the user to accept (the Windows/macOS jobs cannot move to a `linux` runner as-is, which it may note);
nothing is applied silently.
