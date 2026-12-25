variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name tag and prefix"
  type        = string
  default     = "fcaj-event-workshop"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "dynamodb_table_name" {
  description = "Name of DynamoDB table"
  type        = string
  default     = "fcaj-project-events"
}

variable "allowed_origins" {
  description = "Extra control over trusted origins (comma separated). Leave empty to trust only the CloudFront website"
  type        = string
  default     = ""

  validation {
    condition     = !strcontains(var.allowed_origins, "*")
    error_message = "Khong dung dau * vi se cho moi website goi API. De trong de chi nhan website CloudFront cua du an."
  }
}

variable "alert_email" {
  description = "Email receiving CloudWatch alarms. Set it in terraform.tfvars, never in Git. Empty means no email"
  type        = string
  default     = ""
  sensitive   = true

  validation {
    condition     = var.alert_email == "" || can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alert_email))
    error_message = "alert_email phai la dia chi email hop le hoac de trong."
  }
}
