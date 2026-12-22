# Model tiers (equivalents across providers)

Pick the tier, not the biggest model. Default **medium** + effort medium. Raise only after one failure, with the
reason on the issue. Check names with the provider's own list before using (`claude --help` / `/model`,
`codex debug models`, `gemini` `/model`, `agy` uses the Gemini names); names change, this table may lag. Keep the session's model for routine work; choose a tier only when opening a new session or delegating, and name the model and effort in the hand-off instead of relying on the harness default.

| Tier | Use for | Claude | Codex (OpenAI) | Gemini |
|---|---|---|---|---|
| strong | lead, design, high-risk review, hard debugging | Opus | the strongest model it lists | Pro |
| **medium** (default) | code, fixes, tests, QA | Sonnet | its default model | Pro at medium effort |
| light | counting, reading logs, sorting issues | Haiku | its smallest model | Flash |

Effort: low for light work, medium by default, high only after a failure. Do not stack strong model + high effort by
habit.
