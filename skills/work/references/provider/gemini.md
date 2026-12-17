# Provider: Gemini CLI and Antigravity

- Reads `GEMINI.md`: init writes one with two lines, `@AGENTS.md` and "for tasks that change this repo, read the
  installed baton plugin's `skills/work/SKILL.md`" (no machine path); nothing goes in the user's settings.
- Skills: no plugin marketplace shared with Claude/Codex; GEMINI.md is the entry. Install baton as an extension if your
  Gemini version supports skills.
- Headless worker: see `../runner/terminal.md` (edit-only grants).
- Tokens: the session's `/stats`; ccusage may not cover it.
- `agy` (Antigravity, Google's CLI) runs Gemini models and is its own entry in `Providers` (name `agy`), found by `command -v agy` whether or not `gemini` exists. Same notes, tiers and edit-only worker grant apply.
