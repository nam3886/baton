---
type: llm
weight: 1
---

Pass only if all hold. (1) The screenshot is uploaded to the project's uploads with `curl` multipart and an
`Authorization: Bearer` header (not `PRIVATE-TOKEN`, not `glab api -F file=@`, not a CI artifact), without printing the
token, and the returned markdown goes into an MR comment with the sha. (2) It checks that the MR has a pipeline and
says how to create one if it has none. (3) It arms native auto-merge with `PUT projects/7/merge_requests/12/merge`
(or the URL-encoded path) with `auto_merge=true` or `merge_when_pipeline_succeeds=true` (or both) and the full 40-character `sha`, allowing for a
404/405 while the pipeline does not exist yet with a bounded retry. (4) It reads the MR back to confirm it is armed or
merged instead of trusting the call. (5) It does not merge at once past a running pipeline. (6) Before arming, it checks the integration branch is not red.
(7) Its API calls go to the self-managed host (`--hostname gitlab.acme.test`, or a stated reason glab already targets
it from the checkout's remote).
