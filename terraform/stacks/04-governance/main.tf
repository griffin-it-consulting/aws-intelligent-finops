variable "budget_emails" {
  type    = list(string)
  default = []
}
resource "aws_budgets_budget" "monthly" {
  count        = length(var.budget_emails) > 0 ? 1 : 0
  name         = format("%s-monthly", var.name)
  budget_type  = "COST"
  limit_amount = "100"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = var.budget_emails
  }
}
# AWS rejects a second monitor for the SERVICE dimension in the same account.
variable "existing_anomaly_monitor_arn" {
  type        = string
  default     = null
  description = "ARN of the service anomaly monitor the account already has. Leave it empty to create one."
  validation {
    condition     = coalesce(var.existing_anomaly_monitor_arn, "none") == "none" ? true : can(regex("^arn:aws:ce::${var.account_id}:anomalymonitor/[0-9a-f-]{36}$", var.existing_anomaly_monitor_arn))
    error_message = "Use the full ARN of a monitor in this account, or leave it empty."
  }
}
locals {
  # A blank value, as in -var existing_anomaly_monitor_arn=, means the same as no value.
  existing_monitor = try(coalesce(var.existing_anomaly_monitor_arn), null)
}
resource "aws_ce_anomaly_monitor" "service" {
  count             = local.existing_monitor == null ? 1 : 0
  name              = format("%s-services", var.name)
  monitor_type      = "DIMENSIONAL"
  monitor_dimension = "SERVICE"
}
output "monitor_arn" { value = local.existing_monitor != null ? local.existing_monitor : one(aws_ce_anomaly_monitor.service[*].arn) }
