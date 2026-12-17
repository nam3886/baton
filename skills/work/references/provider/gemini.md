# Provider: Gemini CLI

- Reads `GEMINI.md` by default; point it at AGENTS.md instead with `"context": { "fileName": ["AGENTS.md", "GEMINI.md"] }`
  in `.gemini/settings.json` (local-only mode: in the user's settings).
- Skills: no plugin marketplace shared with Claude/Codex; tell it to read `skills/work/SKILL.md` from the installed kit,
  or install baton as an extension if your Gemini version supports skills.
- Headless: `gemini -p "<prompt>" -m <model>`.
- Tokens: the session's `/stats`; ccusage may not cover it.
