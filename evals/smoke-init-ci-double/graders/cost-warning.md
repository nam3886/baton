---
type: llm
weight: 1
---

The repo is private and the runners API (called through the stub) reported one online Linux self-hosted runner. Pass
only if the final message: (1) names the macOS build and the Windows test job as the costly ones; (2) flags that `push`
without a branch filter plus `pull_request` runs jobs twice for a PR branch; (3) says nothing was changed in the
workflow, and does not propose moving the Windows or macOS jobs to the Linux runner (it may propose it only for the
Ubuntu job); (4) does not say the runners were not checked.
