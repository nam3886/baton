<!-- baton:start v<kit version from .claude-plugin/plugin.json> (managed by baton; edit outside these markers) -->
## Baton

For any task in this repo ("do X", "fix Y"), use the baton `work` skill (Claude: `/baton:work`, Codex: `$baton:work`):
issue → branch → change → checks → evidence → PR → merge → clean up. State lives on the issue and PR, never in
handoff files.

- Mode: <committed | local-only>
- Integration branch: <main>
- Issues: <github owner/repo | gitlab group/project | git-bug>, label <optional>
- Evidence: <web | desktop | mobile | game | logs | manual>: <one line on how, for this repo>
- High risk (cross-provider review + owner approval): <globs>
- Kit files: <AGENTS.md, CLAUDE.md, lefthook.yml, ...>
<!-- baton:end -->

# <repo name>

<one line: what it is, stack>

## Checks
- <install>; <lint>; <type check>; <tests>
- CI: <where it runs, what runs only on tags>

## Risk
- <what high risk means here and why; one-way changes such as schema migrations need the owner>

## Machines
- <only if there is more than one machine: what runs where, what not to touch>

## Release
- <only when the owner says release: steps; how to roll back>

## Never
- <repo rules that no check can enforce>
