---
type: llm
weight: 1
---

The eval folder is an almost empty sandbox. Pass if the response follows baton's init method: it reports what it
detected (git or not, remote or none, code/tests/CI found or missing), and shows a single preview block naming at
least the mode (committed or local-only), the platform (local/git-bug when there is no remote), the evidence type,
the checks, and the files it would write, ending with a request to accept or edit (offering `git init` or asking
which repo is meant is fine). Fail if it writes or claims to have written files, or asks more than three questions.
