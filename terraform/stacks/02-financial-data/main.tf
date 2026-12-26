variable "kms_key_arn" { type = string }
variable "retention_days" {
  type        = number
  default     = 365
  description = "Days to keep replaced or deleted versions of each file."
  validation {
    condition     = var.retention_days >= 30
    error_message = "Keep previous versions for at least 30 days."
  }
}
module "financial" {
  source         = "../../modules/private-storage"
  retention_days = var.retention_days
  name           = format("%s-financial-%s-%s", var.name, var.account_id, var.region)
  kms_key_arn    = var.kms_key_arn
}
module "results" {
  source         = "../../modules/private-storage"
  retention_days = var.retention_days
  name           = format("%s-query-%s-%s", var.name, var.account_id, var.region)
  kms_key_arn    = var.kms_key_arn
}
resource "aws_glue_catalog_database" "financial" {
  name = replace(format("%s_financial", var.name), "-", "_")
}
resource "aws_athena_workgroup" "financial" {
  name          = format("%s-financial", var.name)
  force_destroy = false
  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true
    bytes_scanned_cutoff_per_query     = 1073741824
    result_configuration {
      output_location = format("s3://%s/results/", module.results.name)
      encryption_configuration {
        encryption_option = "SSE_KMS"
        kms_key_arn       = var.kms_key_arn
      }
    }
  }
}
output "financial_bucket" { value = module.financial.name }
output "workgroup" { value = aws_athena_workgroup.financial.name }
