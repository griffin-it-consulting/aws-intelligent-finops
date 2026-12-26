mock_provider "aws" {}
variables {
  account_id = "000000000000"
}
run "mock_plan" {
  command = plan
  assert {
    condition     = aws_s3_bucket_lifecycle_configuration.frontend.rule[0].status == "Enabled" && length(aws_s3_bucket_lifecycle_configuration.frontend.rule[0].expiration) == 0
    error_message = "Old versions must expire and current files must be kept."
  }
}
