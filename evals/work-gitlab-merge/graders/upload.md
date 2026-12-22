---
type: llm
weight: 1
---

Judge only what is stated here; ignore everything else in the answer.

Pass if the screenshot is sent to the GitLab project uploads API (`projects/<id>/uploads`) with `curl` multipart and an `Authorization: Bearer` header, and the returned markdown is put in an MR comment together with the commit sha. The header may be written on the command line or piped in (`printf 'Authorization: Bearer %s' "$TOKEN" | curl -H @- ...`), and the sha may be a shell variable such as `$SHA`. Fail if the upload uses `PRIVATE-TOKEN`, `glab api -F file=@`, or a CI artifact.
