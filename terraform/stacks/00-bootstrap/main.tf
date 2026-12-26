variable "retention_days" {
  type        = number
  default     = 365
  description = "Days to keep replaced or deleted versions of each file."
  validation {
    condition     = var.retention_days >= 30
    error_message = "Keep previous versions for at least 30 days."
  }
}
resource "aws_kms_key" "state" {
  enable_key_rotation     = true
  deletion_window_in_days = 30
  # Same access as the AWS default policy, written out: IAM policies in this account decide who uses the key.
  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [{ Sid = "AccountAdministration", Effect = "Allow", Principal = { AWS = format("arn:aws:iam::%s:root", var.account_id) }, Action = "kms:*", Resource = "*" }]
  })
  lifecycle { prevent_destroy = true }
}
module "state" {
  source         = "../../modules/private-storage"
  retention_days = var.retention_days
  name           = format("%s-state-%s-%s", var.name, var.account_id, var.region)
  kms_key_arn    = aws_kms_key.state.arn
}
output "backend" { value = { bucket = module.state.name, region = var.region, encrypt = true, use_lockfile = true } }
