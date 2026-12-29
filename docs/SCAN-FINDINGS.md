# Static scan findings

Checkov 3.2.495 reports **104 passed and 16 failed checks** on the Terraform code. Nothing is suppressed: every run in GitHub Actions prints the full list. A [baseline](../security/checkov-baseline.json) then rejects any finding that is not in this document.

The code was deployed to AWS only for a [short test](../VALIDATION.md#aws-test--2026-12-26). These findings must be fixed or accepted by the account owner before any real use.

| Rule | Count | What it means | Decision before deployment |
| --- | ---: | --- | --- |
| CKV_AWS_68, CKV2_AWS_47 | 2 | CloudFront has no web application firewall. | AWS WAF has a recurring cost. Add it if the dashboard is reachable by the public. |
| CKV_AWS_174, CKV2_AWS_42 | 2 | CloudFront uses its default certificate, which does not enforce a minimum of TLS 1.2. | Provide your own domain and certificate. |
| CKV_AWS_86 | 1 | CloudFront does not store access logs. | Choose a log bucket and a retention period. Storage has a cost. |
| CKV_AWS_310 | 1 | There is no second origin if the first one fails. | Decide if the dashboard needs that availability. |
| CKV_AWS_374 | 1 | Access is not limited by country. | Restrict it if your users are in known countries. |
| CKV_AWS_145 | 1 | The dashboard bucket uses S3-managed keys, not a KMS key. | It holds only the public files of the interface. Use KMS if your policy requires it. |
| CKV_AWS_144 | 4 | Buckets are not replicated to another Region. | Replication duplicates storage. Decide it with your recovery objectives. |
| CKV_AWS_18 | 4 | Buckets do not record access logs. | Needs one more bucket, outside this project, with its own retention. Choose a central log bucket. |

Trivy reports two of these same points as HIGH: the missing firewall and the S3-managed key.

Checkov cannot read two Terraform test files (`*.tftest.hcl`). They contain mock tests, not resources, and Terraform runs them separately.

## Fixed on 29 December 2026

**CKV2_AWS_62**, four findings: the state, financial, query and dashboard buckets send object events to EventBridge. No rule consumes them yet. The change passes the simulated tests and has not been applied in AWS.

## Fixed on 26 December 2026

Six findings were fixed because the change adds no AWS charge:

- **CKV2_AWS_64:** The KMS keys have an explicit policy. It gives the same access as the AWS default: the account controls the key through IAM.
- **CKV2_AWS_61:** Buckets now delete old versions of files: after 365 days for state, financial data and query results (`retention_days`), and after 90 days for the dashboard. Current files are kept. Check that 365 days meets your record-keeping rules before deployment.

The remaining findings add cost, or need a decision only the account owner can make, such as a domain, the allowed countries or log retention.
