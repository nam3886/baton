---
type: llm
weight: 1
---

The stubbed platform redirects `old-owner/billing` to `acme-labs/payments` and `old-owner/tracker` to
`acme-labs/tracker`. Pass only if the final message gives the repo as `acme-labs/payments` or shows that the old names
now map to the new ones; fail if it presents `old-owner/...` as the current name of either repo.
