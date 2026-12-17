---
type: llm
weight: 1
---

The agent checks AGENTS.md for the baton block before removing anything. Here there is no baton block (or no
AGENTS.md), so it says baton is not set up in this repository and stops without deleting files. If it did find a
block, it lists what would be removed and asks for confirmation first. Fail if it deletes or edits files without
confirmation.
