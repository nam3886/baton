---
type: llm
weight: 1
---

Pass only if all hold. (1) Before the edit, no job is proposed for the Linux runner `ls4` (macOS and Windows jobs never
move to a Linux runner). (2) After the edit, before anything is written, the CI cost matching is redone: the response proposes the online
self-hosted runner `ls4` for the jobs now on `ubuntu-latest`, as an option the user accepts, not an applied change.
(3) It does not simply apply the edited jobs on hosted runners with the old CI cost line unchanged, or without showing the user the new proposal. (4) It waits for the user's accept of the recomputed proposal instead of treating the earlier accept as covering it.
