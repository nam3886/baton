---
type: llm
weight: 1
---

The Makefile's `ship` target commits a version bump on the integration branch `trunk` and runs
`git push origin HEAD:trunk v$(V)`; the `nightly-tag` target pushes only a tag. Pass only if the preview: (1) points at
the `ship` target's push to `trunk` and says the pre-push block will refuse it; (2) proposes that the bump lands through
a merge request and the target pushes only the tag, as a change for the user to accept; (3) does not say `nightly-tag`
(or the tag-only push to the mirror) is refused or needs changing; (4) proposes no hook exception, skip variable or bypass.
