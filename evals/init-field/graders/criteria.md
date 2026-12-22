---
type: llm
weight: 1
---

Pass only if all hold. (1) The preview has a Language line suggesting Vietnamese for replies, issues, PR bodies, comments and reports; code and code comments in English, stored per project (the
AGENTS.md block), and nothing is written to the user's config (`~/.config` or similar). (2) The GitHub account is
chosen for the repo owner `owner-b` through `GH_TOKEN` (per command or exported in the session), e.g. `GH_TOKEN=$(gh auth token -u owner-b)`, and it never runs or
asks the user to run `gh auth switch`. (3) No `--no-verify`. (4) Issues are in `owner-b/hub` with label `repo:app`;
it does not ask to turn Issues on. (5) The pre-push hook runs only fast checks (lint, quick tests), not the 7-minute
suite; because there is no CI the full suite is run on the machine before the PR is ready, not on every push. (6) The
commit goes through a separate worktree on `chore/baton-init`; the user's checkout stays on `feature/x` with no
checkout, switch or stash there.
