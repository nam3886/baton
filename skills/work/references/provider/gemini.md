# Provider: Gemini CLI

- Reads `GEMINI.md`: init writes one containing `@AGENTS.md` and a line to read the installed baton plugin's `skills/work/SKILL.md` (no machine path), nothing in the user's settings. Headless: `gemini -p "<prompt>" -m <model> --approval-mode yolo`; `agy -p "<prompt>" --mode auto --sandbox`.
- Skills: no plugin marketplace shared with Claude/Codex; tell it to read `skills/work/SKILL.md` from the installed kit,
  or install baton as an extension if your Gemini version supports skills.
- Headless: `gemini -p "<prompt>" -m <model>`.
- Tokens: the session's `/stats`; ccusage may not cover it.
- `agy` (Antigravity, Google's CLI) runs Gemini models: count it as the Gemini provider when `gemini` is absent.
