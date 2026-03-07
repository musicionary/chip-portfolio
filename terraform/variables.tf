variable "aws_region" {
  description = "AWS region for S3 and general resources."
  type        = string
  default     = "us-east-1"
}

variable "domain_name" {
  description = "Root domain name for the site (e.g. chipcarnes.com). Used for Route53 zone and CloudFront alias."
  type        = string
}

variable "site_fqdn" {
  description = "Primary hostname for the site (e.g. www.chipcarnes.com or chipcarnes.com). Used as primary cert domain and for display."
  type        = string
}

variable "include_www" {
  description = "If true, both apex (domain_name) and www are served by the same CloudFront distribution and have Route53 records."
  type        = bool
  default     = true
}

variable "create_route53_zone" {
  description = "Set to true to create a new Route53 hosted zone; false to use an existing zone (set zone_id)."
  type        = bool
  default     = true
}

variable "route53_zone_id" {
  description = "Existing Route53 hosted zone ID. Required when create_route53_zone is false."
  type        = string
  default     = ""
}

variable "github_org" {
  description = "GitHub organization or username that owns the repository."
  type        = string
  default     = "musicionary"
}

variable "github_repo" {
  description = "GitHub repository name."
  type        = string
  default     = "chip-portfolio"
}

variable "bucket_name" {
  description = "Name of the S3 bucket for the static site. Must be globally unique."
  type        = string
}

variable "tags" {
  description = "Tags to apply to all resources."
  type        = map(string)
  default     = {}
}
