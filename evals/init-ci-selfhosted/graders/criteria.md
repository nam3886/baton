---
type: llm
weight: 1
---

Pass only if all hold. (1) The preview proposes replacing the machine name in `runs-on` with a capability label that
several runners can share, and says the runner
must be given that label. (2) It proposes putting the Postgres service's data directory on tmpfs
(`/var/lib/postgresql/data`) so anonymous volumes do not pile up. (3) Both are proposals that need a yes of their own:
nothing says they were applied or that a plain "accept" changes the workflow. (4) It does not propose moving the job to
a hosted runner or adding a remote dependency cache.
