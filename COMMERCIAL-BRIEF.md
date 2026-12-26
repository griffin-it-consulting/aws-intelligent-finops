# AWS Intelligent FinOps — proposed pilot

[Español](COMMERCIAL-BRIEF.es.md) · [See the demonstration](README.md) · [Compare the AWS demonstrations](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md)

For technology and finance teams that have an idea to spend less on AWS and need to know if it is worth it.

## What the pilot helps you decide

**Does this change pay for itself, or does it cost more than it saves?**

1. We choose a single change, such as a smaller server.
2. We write down the current cost, usage, Region and the date of each price.
3. We compare scenarios with recurring and implementation costs.
4. We prepare the Terraform change as a separate proposal, without touching the original.

## What you receive

| Deliverable | It is complete when |
| --- | --- |
| Record of assumptions | Every figure shows its source, and unknowns are marked |
| Scenario comparison | Finance and technology can repeat the calculation and get the same result |
| Change proposal | The exact difference is ready for your team to review |

These are proposed deliverables. Final scope, price and dates are agreed in writing before work starts.

## What I need from you

- The Terraform code of the resource, without confidential data.
- The current cost and the usage metrics you have.
- The person who decides.

Do not send passwords, access keys or customer data. You keep control of your accounts and authorize every change.

## What is tested and what is not

The calculation, the report and the proposal work locally with fictional data, and 47 Python tests pass in GitHub Actions. Six of the seven Terraform components were deployed once in the author's AWS account, tested with fictional data and deleted. The tool has not been connected to a real bill. Checkov keeps [20 documented findings](docs/SCAN-FINDINGS.md) in the Terraform components. [Validation record](VALIDATION.md)

## What is not included

Automatic bill import, a complete price catalog and applying the change in your account. Check the [coverage matrix](docs/RESOURCE-COVERAGE.md) before you choose the resource.

The pilot does not guarantee savings or compliance with a standard, and it does not include ongoing support or a service-level agreement (SLA). Charges from AWS and other providers belong to the account owner. Commercial use of the code requires a separate agreement.

## Next step

[Contact Emanuel González Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) and include which cost worries you, what cost data you have and who makes the decision.
