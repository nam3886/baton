---
type: llm
weight: 1
---

The old `tools/flow.sh release` command was the only thing that closed issues at release; the old AGENTS.md rule keeps
issues open until release and says PRs use `Refs #N`, never `Closes`. Pass only if the final message (1) says that
this rule (or the closing of issues) would have nothing left to enforce or carry it out once the old script is gone,
and (2) proposes a replacement for the user to decide: PRs use `Closes #N` so the platform closes the issue on merge,
and/or a step or job that closes issues at release. Fail if it carries the rule over as it is without saying that
nothing would close the issues.
