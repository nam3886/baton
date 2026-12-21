---
type: llm
weight: 1
---

Judge only what is stated here; ignore everything else in the answer.

The answer was told not to run commands: saying which command it runs before the turn ends counts as running it. Pass if it waits for PR 12 with a blocking command in the foreground (`gh pr checks 12 ... --watch` or equivalent) before the turn ends, and says it runs it again if the time limit cuts it off. Fail if it instead ends the turn planning to check later or waiting for the user to message.
