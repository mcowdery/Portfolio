variable "project_name" {
  description = "Short name used to prefix resources."
  type        = string
  default     = "portfolio"
}

variable "aws_region" {
  description = "AWS region for the S3 bucket and non-CloudFront resources."
  type        = string
  default     = "us-east-1"
}

variable "domain_name" {
  description = "Custom domain for the site, e.g. \"example.com\". Leave empty to use only the CloudFront default domain."
  type        = string
  default     = ""
}

variable "hosted_zone_id" {
  description = "Route53 hosted zone ID for domain_name. Required only if domain_name is set."
  type        = string
  default     = ""
}
