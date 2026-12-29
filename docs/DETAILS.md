# Terraform cost review (local tool)

[Español](DETALLES.es.md)

> This page keeps the detail of the version tested on December 26, 2026. Later changes are in the [validation record](../VALIDATION.md). Start with the [README](../README.md) for a summary.

## Tested in AWS

**Partial AWS test.** Athena and DynamoDB both returned **USD 146** for the same synthetic data.

26 Dec 2026 · AWS CloudShell · `us-east-1` · Base revision [`eb73533`](https://github.com/griffin-it-consulting/aws-intelligent-finops/commit/eb73533f5aa4aa0df5492d67f8436b4481774e4b)

<p><a href="../assets/aws-test-4k/01-despliegue-y-pruebas.png">
  <picture>
    <source media="(max-width: 700px)" srcset="../assets/evidence-mobile-en.svg">
    <img src="../assets/evidence-en.svg" width="100%" alt="Test summary · PARTIAL TEST · USD 146 simulated cost. Amazon Athena USD 146. DynamoDB USD 146. Anomaly monitor Creation failed.">
  </picture>
</a></p>

[Original screenshot · 1305 × 755](https://raw.githubusercontent.com/griffin-it-consulting/aws-intelligent-finops/main/assets/aws-test/01-despliegue-y-pruebas.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-intelligent-finops) · [Validation record](../VALIDATION.md#aws-test--2026-12-26)

<a id="aws-4k"></a>

### AWS screenshots in 4K

Enlarged to 3840 pixels wide using Lanczos interpolation. The original proportions and full frame are preserved. No generative AI was used. For source verification, use the original PNG.

| Screenshot | Original PNG | 4K enlargement |
| --- | --- | --- |
| Cost query and monitor error | [1305 × 755](../assets/aws-test/01-despliegue-y-pruebas.png) | [3840 × 2222](../assets/aws-test-4k/01-despliegue-y-pruebas.png) |
| CloudFront dashboard with synthetic data | [1305 × 755](../assets/aws-test/02-panel-en-cloudfront.png) | [3840 × 2222](../assets/aws-test-4k/02-panel-en-cloudfront.png) |
| Buckets | [1305 × 755](../assets/aws-test/03-buckets.png) | [3840 × 2222](../assets/aws-test-4k/03-buckets.png) |
| Sample analysis in DynamoDB | [1305 × 755](../assets/aws-test/04-datos-dynamodb.png) | [3840 × 2222](../assets/aws-test-4k/04-datos-dynamodb.png) |
| CloudFront distribution | [1305 × 755](../assets/aws-test/05-cloudfront.png) | [3840 × 2222](../assets/aws-test-4k/05-cloudfront.png) |
| Resource cleanup and final checks | [1305 × 755](../assets/aws-test/06-eliminado-y-comprobado.png) | [3840 × 2222](../assets/aws-test-4k/06-eliminado-y-comprobado.png) |

<details>
<summary><b>View all 6 original screenshots</b></summary>

**01 · Cost query and monitor error**

[![CloudShell shows 146 in Athena and DynamoDB and an error creating the anomaly monitor.](../assets/aws-test/01-despliegue-y-pruebas.png)](../assets/aws-test-4k/01-despliegue-y-pruebas.png)

[PNG · 1305 × 755](../assets/aws-test/01-despliegue-y-pruebas.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-intelligent-finops)

**02 · CloudFront dashboard with synthetic data**

[![CloudFront dashboard with synthetic data](../assets/aws-test/02-panel-en-cloudfront.png)](../assets/aws-test-4k/02-panel-en-cloudfront.png)

[PNG · 1305 × 755](../assets/aws-test/02-panel-en-cloudfront.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-intelligent-finops/2)

**03 · Sample analysis in DynamoDB**

[![Sample analysis in DynamoDB](../assets/aws-test/04-datos-dynamodb.png)](../assets/aws-test-4k/04-datos-dynamodb.png)

[PNG · 1305 × 755](../assets/aws-test/04-datos-dynamodb.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-intelligent-finops/3)

**More screenshots**

- [Buckets](../assets/aws-test/03-buckets.png) · 1305 × 755
- [CloudFront distribution](../assets/aws-test/05-cloudfront.png) · 1305 × 755
- [Resource cleanup and final checks](../assets/aws-test/06-eliminado-y-comprobado.png) · 1305 × 755

</details>

- **Coverage** · Tested 6 of 7 components individually. [Record](../VALIDATION.md#aws-test--2026-12-26)
- **Cleanup** · 36 resources created and 36 removed with Terraform. [Screenshot](../assets/aws-test/06-eliminado-y-comprobado.png)
- **Security** · Dependencies and Terraform. The reference report documents 20 failed Checkov checks. [Scan](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/52077176491) · [Findings](SCAN-FINDINGS.md)

> **Test boundary.** An existing anomaly monitor of the same type blocked creation. Actual savings were not measured. [Scope](#scope)

<details>
<summary><b>Results and test conditions</b></summary>

**Athena returned the expected USD 146 from synthetic data.** DynamoDB recorded the same amount. Six of seven components ran independently. Component 04 failed because an anomaly monitor of that type already existed. The figure is a test value, not an actual bill or savings.

| What was tested | Result |
| --- | --- |
| Cost query | Athena read a fictitious cost file and returned the expected USD 146 |
| Storage and queue | DynamoDB stored the fictitious analysis and SQS delivered the message |
| Dashboard | Served by CloudFront over HTTPS. Opening the bucket directly returned 403 |
| Alarm | Created and in the OK state |
| Removal | 36 resources created and 36 deleted |

The test used demo data in the author’s AWS account. The environment was taken down the same day. The validation record lists test-specific settings and cleanup details.

The fix allows reuse of the existing monitor. It passed mock tests and still needs verification in AWS.

</details>

### GitHub Actions verification

[Automated checks](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/52077176388) · [Security](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/52077176491) · [490b300](https://github.com/griffin-it-consulting/aws-intelligent-finops/commit/490b300a7ba7b02c7d89fc5531040e7a88c2cd6d)

<details>
<summary><b>Reference run and methodology</b></summary>

**GitHub Actions** · [Synthetic analysis and mock Terraform tests](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51960448827) · [ba60d4a](https://github.com/griffin-it-consulting/aws-intelligent-finops/commit/ba60d4ae73b474475537a575bb322de3de135529)

These checks deploy no resources. The CloudShell screenshot records a separate test.

</details>

## Architecture

![The local estimator and cloud tests are independent. Athena queried synthetic data, CloudFront served private S3 content and the queue alarm was configured separately.](../assets/architecture-en.svg)

**What does the amount represent?** The USD 146 came from synthetic data. The query and dashboard were tested separately. Component 04 did not complete the anomaly monitor deployment.

**Next validation.** Check monitor reuse in a test account and reconcile a known cost dataset before estimating savings.

[Architecture view](../assets/architecture-en.svg) · [Source](../terraform/stacks/02-financial-data/main.tf) · [Dashboard](../terraform/stacks/05-dashboard/main.tf) · [Related screenshot](../assets/aws-test/02-panel-en-cloudfront.png)

The tool reads Terraform files, applies the prices and usage you give it, calculates scenarios and exports a separate proposal. It does not connect to AWS. The dashboard only displays the results.

[Financial methodology](../FINANCIAL-METHODOLOGY.md) · [Design decisions](../ARCHITECTURE-DECISIONS.md) · [Terraform components](../terraform/README.md) · [Overview](../architecture/diagrams/local-flow.png)

<details>
<summary><b>Technical details</b></summary>

- **Input.** HCL files and Terraform plans in JSON that you supply. It runs no providers or modules.
- **Prices.** By Region, unit and currency, with visible age. The matrix maps 17 resource types to 18 service categories.
- **Calculation.** Decimal arithmetic, cost allocation, constant-demand commitments, median-based anomalies, growth and return on investment.
- **Proposals.** Permitted literal edits only, with structural comparison, hashes and a simulated independent review.
- **Profiles.** `starter`, `professional` and `enterprise` are configuration labels. All three use the same engine.

More commands, with the virtual environment active:

```bash
python -m finops_platform configure --profile professional --output platform.local.yaml
python -m finops_platform validate --config platform.local.yaml
python -m finops_platform analyze . --root examples/terraform
python -m finops_platform roi --baseline 1000 --optimized 700 --recurring 50 --implementation 1000 --acquisition 500
python -m pytest -q
```

[Configuration schema](../config/schema.json) · [Dependencies](DEPENDENCIES.md)

| Folder | Contents |
| --- | --- |
| [finops_platform](../finops_platform/) | Analysis, calculations, proposals, command line and local server |
| [dashboard/frontend](../dashboard/frontend/) | React and TypeScript dashboard |
| [terraform](../terraform/) | Seven infrastructure components with simulated tests |
| [examples](../examples/) / [tests](../tests/) | Fictitious data and tests |

</details>

<details>
<summary><b>Problem, decisions and deliverables</b></summary>

## The problem

The AWS bill is growing and someone suggests a smaller server. Before approving it, finance and engineering need answers:

- What does it cost today, and where does that figure come from?
- How much could it drop, after paying for the change itself?
- Which costs are still unknown?
- Exactly which line of code would change?

Without those answers, the promised saving is only an opinion.

## What this demonstration delivers

It is a worked example, using fictitious data, of how a cost-saving idea becomes a proposal that finance and engineering can review together.

| Question | What you can look at |
| --- | --- |
| Where does the cost come from? | A report showing the assumed price and usage, with unknowns marked |
| Is the change worth it? | Scenarios with recurring costs, implementation cost and return on investment |
| Is there enough evidence? | Recommendations that ask for more investigation when metrics are missing |
| What would change? | A separate proposal with the exact Terraform difference, leaving the original file untouched |
| How is a shared cost split? | A split between teams that preserves the total to the last cent |

![Local dashboard with fictitious data](../assets/dashboard.png)

<div align="center"><sub>The demonstration's own dashboard, with fictitious data. It is not the AWS console.</sub></div>

</details>

## Try it

Use the local dashboard to compare cost scenarios. The reconciliation in AWS used a separate synthetic dataset.

<details>
<summary><b>Run the local test step by step</b></summary>

Everything here runs on your computer. You need Git, Python 3.10 or later, Node.js and npm. No AWS account is needed and nothing is created in AWS.

**Windows (PowerShell)**

```powershell
git clone https://github.com/griffin-it-consulting/aws-intelligent-finops.git
cd aws-intelligent-finops
.\scripts\install.ps1
.\.venv\Scripts\python.exe -m finops_platform dashboard
```

If PowerShell blocks the installer, run `powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1`. It applies only to that command.

**Linux (Bash)**

```bash
git clone https://github.com/griffin-it-consulting/aws-intelligent-finops.git
cd aws-intelligent-finops
bash scripts/install.sh
.venv/bin/python -m finops_platform dashboard
```

Open `http://127.0.0.1:8790` and stop the dashboard with Ctrl+C. The report and the change proposal are saved in `.local/demo`.

The example compares a fictitious server with a smaller alternative:

| Fictitious scenario | USD per month |
| --- | ---: |
| Current estimated cost (USD 0.20 per hour × 730 hours) | 146 |
| Possible gross reduction | 73 |
| Recurring costs of the change | 5 |
| Possible net reduction | 68 |

The scenario also assumes USD 350 of upfront costs. **These prices are invented to show the calculation.** They are not official AWS prices or an achieved saving.

</details>

## Scope

[Full validation record](../VALIDATION.md) · Coverage, risks and open checks

<details>
<summary><b>Coverage, previous checks and limitations</b></summary>

**This is a demonstration with fictitious data.** The resources, prices and results are examples. They do not come from a client, and this repository reports no achieved savings.

**What was checked.** On 25 December 2026, GitHub Actions passed:

- [47 Python tests and seven Terraform tests](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879722), the latter with a simulated AWS provider, and the full demonstration.
- Installation on Linux with `install.sh`, up to checking that the dashboard answers.
- [The scan for secrets and for vulnerabilities](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879742) in the dependencies.

The same checks run on every change.

**What is still open.** Checkov, a security scanner for Terraform, records 100 passed checks and 20 failed ones, now [16](SCAN-FINDINGS.md), explained one by one. The automated check shows all of them and fails if a new one appears.

**What has not been tested in AWS**

- A real bill or real AWS cost data.
- Component 04, budgets and cost anomalies.
- The tool connected to AWS. The Terraform components do not yet form a complete application.

**Other limits**

- The costs covered are not a complete bill. See the [coverage matrix](RESOURCE-COVERAGE.md).
- It does not import AWS billing files (CUR or Parquet) or include a complete price catalog.
- Approvals and reviewer names are simulated. There is no sign-in and there are no real roles.
- The dashboard is read-only.

**Costs and safety.** Running it on your computer creates no AWS charges, and cloud operations are blocked. Treat files and proposals as confidential: the filter hides values by field name and can miss a secret. No calculation guarantees a saving. A real change needs a review of performance, security and replacement risk. [Security](../SECURITY.md)

</details>
