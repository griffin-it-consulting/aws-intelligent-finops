mock_provider "aws" {}
variables {
  account_id = "000000000000"
}
run "mock_plan" {
  command = plan
  assert {
    condition     = length(aws_ce_anomaly_monitor.service) == 1
    error_message = "A monitor must be created when the account has none."
  }
}
run "existing_monitor" {
  command = plan
  variables {
    existing_anomaly_monitor_arn = "arn:aws:ce::000000000000:anomalymonitor/00000000-0000-0000-0000-000000000000"
  }
  assert {
    condition     = length(aws_ce_anomaly_monitor.service) == 0 && output.monitor_arn == var.existing_anomaly_monitor_arn
    error_message = "An existing monitor must be reused instead of creating a second one."
  }
}
run "blank_value_creates_a_monitor" {
  command = plan
  variables {
    existing_anomaly_monitor_arn = ""
  }
  assert {
    condition     = length(aws_ce_anomaly_monitor.service) == 1
    error_message = "A blank value must create the monitor, not leave the account without one."
  }
}
run "monitor_from_another_account_is_rejected" {
  command = plan
  variables {
    existing_anomaly_monitor_arn = "arn:aws:ce::111122223333:anomalymonitor/00000000-0000-0000-0000-000000000000"
  }
  expect_failures = [var.existing_anomaly_monitor_arn]
}
run "incomplete_arn_is_rejected" {
  command = plan
  variables {
    existing_anomaly_monitor_arn = "00000000-0000-0000-0000-000000000000"
  }
  expect_failures = [var.existing_anomaly_monitor_arn]
}
