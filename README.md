<img src="assets/banner.png" alt="Griffin IT Consulting™ · AWS SERIES 06 / 07 · Intelligent FinOps · Terraform costs · Partial AWS test · Emanuel G. Michea" width="100%">

# Terraform cost review before you apply

[Español](README.es.md) · [![Checks](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml)

1. **Problem:** the cost of a Terraform change is often seen only when the bill arrives.
2. **What I built:** a local tool that reads the code, estimates its cost and proposes a change for someone to review.
3. **Technologies:** Python, Terraform, Athena, DynamoDB, SQS and CloudFront.
4. **Result:** 47 Python tests pass. On AWS, a query returned the expected fictitious USD 146.
5. **Limit:** it has not been used with a real bill, and the tool does not connect to AWS yet. **It does not prove savings.**

## Start with the demonstration

![Local dashboard with fictitious costs](assets/dashboard.png)

The example compares a fictitious server at USD 146 a month with a smaller one at USD 73. These are sample prices: the difference shows the calculation, not a saving achieved.

```bash
git clone https://github.com/griffin-it-consulting/aws-intelligent-finops.git
cd aws-intelligent-finops
bash scripts/install.sh
.venv/bin/python -m finops_platform dashboard
```

Open `http://127.0.0.1:8790`. It needs no AWS account. [On Windows](docs/DETAILS.md#try-it)

<a id="architecture"></a>

## Two parts that are not joined yet

![The local estimator and cloud tests are independent. Athena queried synthetic data, CloudFront served private S3 content and the queue alarm was configured separately.](assets/architecture-en.svg)

The USD 146 result comes from sample data. The local tool does not read AWS bills or publish changes to the dashboard.

[Open full size](assets/architecture-en.svg) · [Detailed views](architecture/diagrams/local-flow.svg) · [Implementation](terraform/README.md) · [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)

<a id="tested-in-aws"></a>

## Tested in AWS

On December 26, 2026 I deployed 6 of the 7 components separately, with fictitious data. 36 resources were created and all 36 were deleted. [Record](VALIDATION.md#aws-test--2026-12-26)

[![AWS cost reconciliation](assets/evidence-1920/01-despliegue-y-pruebas.png)](assets/evidence-full-hd/01-despliegue-y-pruebas.png)

[Full HD · 1920 × 1080](assets/evidence-full-hd/01-despliegue-y-pruebas.png) · [No margins](assets/evidence-1920/01-despliegue-y-pruebas.png) · [Original](assets/aws-test/01-despliegue-y-pruebas.png) · [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png)

<details>
<summary>View all 5 screenshots and resolutions</summary>

The enlargements preserve the original content. The Full HD version adds margins to avoid cropping.

| Screenshot | Full HD | No margins | Original | 4K |
| --- | --- | --- | --- | --- |
| 01 · AWS cost reconciliation | [Full HD](assets/evidence-full-hd/01-despliegue-y-pruebas.png) | [1920 × 1111](assets/evidence-1920/01-despliegue-y-pruebas.png) | [Original](assets/aws-test/01-despliegue-y-pruebas.png) | [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png) |
| 02 · Amount stored in DynamoDB | [Full HD](assets/evidence-full-hd/04-datos-dynamodb.png) | [1920 × 1111](assets/evidence-1920/04-datos-dynamodb.png) | [Original](assets/aws-test/04-datos-dynamodb.png) | [4K](assets/aws-test-4k/04-datos-dynamodb.png) |
| 03 · S3 storage | [Full HD](assets/evidence-full-hd/03-buckets.png) | [1920 × 1111](assets/evidence-1920/03-buckets.png) | [Original](assets/aws-test/03-buckets.png) | [4K](assets/aws-test-4k/03-buckets.png) |
| 04 · CloudFront distribution | [Full HD](assets/evidence-full-hd/05-cloudfront.png) | [1920 × 1111](assets/evidence-1920/05-cloudfront.png) | [Original](assets/aws-test/05-cloudfront.png) | [4K](assets/aws-test-4k/05-cloudfront.png) |
| 05 · Resource cleanup | [Full HD](assets/evidence-full-hd/06-eliminado-y-comprobado.png) | [1920 × 1111](assets/evidence-1920/06-eliminado-y-comprobado.png) | [Original](assets/aws-test/06-eliminado-y-comprobado.png) | [4K](assets/aws-test-4k/06-eliminado-y-comprobado.png) |

[Test archive](docs/DETAILS.md#aws-4k)

</details>

**The anomaly monitor failed**, because the account already had one. The code can now reuse it. While reviewing that fix I found another error: an empty value was taken as an existing monitor, so nothing was created. Five simulated tests cover both cases. It still has to be confirmed in AWS.

## Decisions

| Decision | Reason |
| --- | --- |
| An unknown price stays unknown | A zero would look free and distort the total |
| The analyzed code is never executed | Someone else's repository can include harmful providers or modules |
| The proposal is tied to the file's hash | If the file changes after the analysis, the proposal is no longer valid |

## Next steps

- Confirm the anomaly monitor in AWS, in an account that already has one.
- Read a real cost export, without publishing it.
- Connect the local analysis to the AWS storage.

[16 justified Checkov findings](docs/SCAN-FINDINGS.md) remain, four fewer than before.

[Detail](docs/DETAILS.md) · [Calculation method](FINANCIAL-METHODOLOGY.md) · [Supported resources](docs/RESOURCE-COVERAGE.md) · [Security](SECURITY.md)

[Evaluation license](LICENSE)

---

<a name="credentials"></a>
<p>
  <strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; <sub>Cloud Engineer</sub><br>
  <sub>
    <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/credentials/aws-developer-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AWS Certified Developer – Associate</a><br>
    <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/credentials/comptia-security-plus.png" height="30" width="30" align="middle" alt="">&nbsp;CompTIA Security+ ce</a><br>
    <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/credentials/amd-rocm-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AMD ROCm Certified Associate</a>
  </sub>
</p>
<p>
  <sub><a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/"><img src="assets/credentials/linkedin.svg" height="22" width="22" align="middle" alt="">&nbsp;LinkedIn</a>&nbsp;&nbsp;&nbsp;<a href="mailto:emanuelgm1998@gmail.com"><img src="assets/credentials/email.svg" height="19" width="19" align="middle" alt="">&nbsp;Email</a></sub>
</p>
