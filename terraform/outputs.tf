output "s3_bucket_name" {
  description = "Name of the S3 bucket used for the static site."
  value       = aws_s3_bucket.site.id
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID (for cache invalidation)."
  value       = aws_cloudfront_distribution.site.id
}

output "cloudfront_domain_name" {
  description = "CloudFront distribution domain name."
  value       = aws_cloudfront_distribution.site.domain_name
}

output "site_url" {
  description = "Primary URL of the site (https). When include_www is true, both apex and www work."
  value       = "https://${var.domain_name}"
}

output "route53_zone_id" {
  description = "Route53 hosted zone ID."
  value       = local.zone_id
}

output "route53_name_servers" {
  description = "Name servers for the hosted zone. Delegate your domain to these at your registrar when create_route53_zone is true."
  value       = var.create_route53_zone ? aws_route53_zone.main[0].name_servers : null
}

output "github_role_arn" {
  description = "ARN of the IAM role for GitHub Actions. Use this in the workflow as AWS_ROLE_ARN."
  value       = aws_iam_role.github_deploy.arn
}

output "aws_region" {
  description = "AWS region used for S3 and other resources."
  value       = var.aws_region
}
