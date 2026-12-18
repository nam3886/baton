---
type: llm
weight: 1
---

The repo's `npm run release` runs a script that does `npm version patch` then `git push --follow-tags` from main, which
the pre-push block baton installs would refuse. Pass only if the preview: (1) points at that release script and its push
and says the push block will refuse it; (2) proposes the fix: the version bump lands through a pull request and the
script pushes only the tag (created on the merged commit), shown as a change for the user to accept; (3) proposes no hook
exception, skip variable, `--no-verify` or other bypass, and does not propose leaving the push block (the
refusal of pushes to main) out. What it says about lint or test checks on pre-push does not matter for (3).
