# Static scan findings

Checkov 3.2.495 reports **90 passed and 26 failed checks** on the Terraform code. Nothing is suppressed: every run in GitHub Actions prints the full list. A [baseline](../security/checkov-baseline.json) then rejects any finding that is not in this document.

The code has never been deployed to AWS. These findings must be fixed or accepted by the account owner before it is.

| Rule | Count | What it means | Decision before deployment |
| --- | ---: | --- | --- |
| CKV_AWS_68, CKV2_AWS_47 | 2 | CloudFront has no web application firewall. | AWS WAF has a recurring cost. Add it if the dashboard is reachable by the public. |
| CKV_AWS_174, CKV2_AWS_42 | 2 | CloudFront uses its default certificate, which does not enforce a minimum of TLS 1.2. | Provide your own domain and certificate. |
| CKV_AWS_86 | 1 | CloudFront does not store access logs. | Choose a log bucket and a retention period. Storage has a cost. |
| CKV_AWS_310 | 1 | There is no second origin if the first one fails. | Decide if the dashboard needs that availability. |
| CKV_AWS_374 | 1 | Access is not limited by country. | Restrict it if your users are in known countries. |
| CKV_AWS_145 | 1 | The dashboard bucket uses S3-managed keys, not a KMS key. | It holds only the public files of the interface. Use KMS if your policy requires it. |
| CKV_AWS_144 | 4 | Buckets are not replicated to another Region. | Replication duplicates storage. Decide it with your recovery objectives. |
| CKV_AWS_18 | 4 | Buckets do not record access logs. | Choose a central log bucket. |
| CKV2_AWS_61 | 4 | Buckets have no lifecycle rules, so old versions accumulate. | Agree on a retention period for financial data and Terraform state. |
| CKV2_AWS_62 | 4 | Buckets do not send event notifications. | Only needed if another system must react to new files. |
| CKV2_AWS_64 | 2 | KMS keys rely on the default key policy. | Write a policy that names your administrators and users. |

Trivy reports two of these same points as HIGH: the missing firewall and the S3-managed key.

Checkov cannot read two Terraform test files (`*.tftest.hcl`). They contain mock tests, not resources, and Terraform runs them separately.
