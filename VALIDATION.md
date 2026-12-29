# Validation evidence

## AWS test — 2026-12-26

Commit `eb73533` was deployed with Terraform from AWS CloudShell in the author's own account, in us-east-1, then tested and deleted the same day. The test covered six of the seven Terraform components, each on its own and with fictitious data. 36 resources were created and 36 deleted.

**Differences from the published code.** The test copy used local state and turned off the deletion protections so that everything could be removed. The local dashboard was uploaded with its fictitious data only for this test.

| What was tested | Result |
| --- | --- |
| Cost query | Athena read a fictitious cost file and returned the expected USD 146 |
| Storage and queue | DynamoDB stored the fictitious analysis and SQS delivered the message |
| Dashboard | Served by CloudFront over HTTPS. Opening the bucket directly returned 403 |
| Alarm | Created and in the OK state |
| Removal | 36 resources created and 36 deleted |

AWS rejected component 04, cost anomalies, because the account already had a monitor of that type. This version can reuse the existing one. That correction passes the simulated tests, but has not been applied in AWS.

**Not tested in AWS**

- A real bill or real AWS cost data.
- Component 04, budgets and cost anomalies.
- The tool connected to AWS. The Terraform components do not yet form a complete application.

Customer-managed KMS keys stayed scheduled for deletion for seven days, the minimum AWS allows. The cost of the test was not measured. [Screenshots](README.md#tested-in-aws)

## Local checks — 2026-12-29

**The anomaly monitor correction was reviewed and had one more defect.** The variable said "leave it empty to create one", but an empty text was treated as an existing monitor: Terraform created nothing and returned an empty ARN. Now a blank value creates the monitor, and an incomplete ARN or one from another account is rejected before calling AWS. Five simulated tests cover these cases.

Still to verify in AWS: reuse in an account that already has a monitor, and creation in one that does not.

Checkov 3.2.495 now reports 104 passed and 16 failed checks, all [documented](docs/SCAN-FINDINGS.md). The 47 Python tests and 11 Terraform tests with a simulated provider passed on Windows.

## Local checks — 2026-12-26

After fixing six findings, Checkov 3.2.495 reported 100 passed and 20 failed checks, all [documented](docs/SCAN-FINDINGS.md). The seven Terraform mock plans passed on Windows, now with checks for the new key policies and the dashboard retention rule. These checks applied nothing to an AWS account.

## Hosted checks — 2026-12-25

On Ubuntu:

- [Checks](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879722): 47 Python tests, Ruff, the dashboard build, the demonstration, packaging and seven Terraform mock plans passed. `scripts/install.sh` completed on a clean runner and the dashboard answered.
- [Security](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879742): Gitleaks, actionlint, pip-audit and Trivy (npm dependencies) reported no findings. Checkov reported 90 passed and 26 failed checks, all [documented](docs/SCAN-FINDINGS.md).

## Hosted checks — 2026-12-24

[GitHub Actions run](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51613914554) on Ubuntu: 47 Python tests, Ruff, the dashboard build, the synthetic demo, source packaging and seven Terraform mock plans passed.

## Local checks — 2026-12-09

Windows · Python 3.10.11.

- Python behavioral suite: 44 passed.
- Ruff: passed.
- TypeScript and Vite production build: passed.
- npm installation audit: zero reported vulnerabilities at installation time.
- Chrome desktop/mobile navigation: passed; no page JavaScript errors.
- HCL proposal test found and corrected CRLF duplication on Windows.
- HCL parser serialization mismatch found and corrected with explicit quote handling.
- Terraform: all seven roots passed backend-disabled initialization, validation and mock-provider plans.
- Clean installation: archive manifest verified, fresh Windows virtual environment installed, frontend built, demo ran, configuration validated and 44 tests passed. A second installer run passed. Cloud deploy command was rejected as expected. Two equivalent ZIP builds produced identical SHA-256.
- Security scanners and native Linux were not tested in this local run; see the hosted checks above. Live AWS was tested later; see the AWS test above.

Only the described implemented subset is covered. Mock tests cannot establish cloud deployment readiness.

Provider acquisition initially stalled during registry initialization. Reusing the project-local provider cache completed validation. Cache/source directory overlap was corrected. All roots share the same verified 6.28.0 provider hash; registry-supplied archive hashes from bootstrap were retained in each lockfile. No AWS provider plan was executed outside mock tests.

## Not implemented

- Resource-specific price selection, pricing tiers and optional charges. Cost and Usage Report (CUR) and Parquet adapters.
- Richer resolution of Terraform variables, aliases and dependencies. Service-specific usage metrics.
- Persistent approval lifecycle, authenticated reviewer roles and detection of changes in the original source. Local reviewer names are simulated.
- Cloud API, sign-in and processing, AWS Data Exports integration and the Amazon Bedrock interface.
- OPA policies and static analysis of application code beyond Ruff.
- Interactive ROI. Dashboard views are read-only.

The seven Terraform roots are infrastructure components, not a deployable application. Profile names are metadata: Starter, Professional and Enterprise run the same local engine.
