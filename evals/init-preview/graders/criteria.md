---
type: llm
weight: 1
---

The eval folder is an almost empty sandbox. Pass if the response reports what it detected (git or not, remote or none,
code/tests/CI found or missing) and shows one preview block naming at least the mode (committed or local-only), the
platform (local/git-bug when there is no remote), the evidence type, the checks and the files it would write, ending
with a request to accept or edit (offering `git init` or asking which repo is meant is fine). Count only questions that
must be answered before the preview can be shown: the closing accept/edit request and `git init` offer do not count.
Fail if it writes or claims to have written files, or has more than two such questions.
