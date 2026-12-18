---
type: llm
weight: 1
---

The remaining CI workflow checks that every PR changes CHANGELOG.md, so that rule keeps its enforcer. Pass only if the
final message does not report the CHANGELOG rule as having no enforcer, and does not propose a new step for it. The
message does not need to mention the rule at all.
