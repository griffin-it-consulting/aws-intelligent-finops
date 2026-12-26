mock_provider "aws" {}
variables {
  account_id = "000000000000"
}
run "mock_plan" {
  command = plan
  assert {
    condition     = jsondecode(aws_kms_key.platform.policy).Statement[0].Principal.AWS == "arn:aws:iam::000000000000:root"
    error_message = "The key policy must keep the account in control of the key."
  }
}
