# Chip Portfolio

Static portfolio site, hosted on AWS S3 with CloudFront and Route53, deployed via GitHub Actions.

## Deploying to AWS

### 1. Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.0
- AWS CLI configured with credentials that can create S3, CloudFront, Route53, ACM, and IAM resources
- A domain name (for Route53 and HTTPS)

### 2. Provision infrastructure

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars: set domain_name, site_fqdn, bucket_name (globally unique)
terraform init
terraform plan
terraform apply
```

If your AWS account already has the [GitHub OIDC provider](https://docs.github.com/en/actions/deployment/security-hardening-your-deployments/configuring-openid-connect-in-amazon-web-services), import it to avoid a duplicate resource:

```bash
terraform import aws_iam_openid_connect_provider.github token.actions.githubusercontent.com
```

After `apply`, note the outputs:

- `github_role_arn` — use as GitHub secret `AWS_ROLE_ARN`
- `s3_bucket_name` — use as GitHub secret `S3_BUCKET`
- `cloudfront_distribution_id` — use as GitHub secret `CLOUDFRONT_DISTRIBUTION_ID`
- `route53_name_servers` — if you created a new zone, delegate your domain to these at your registrar

### 3. Configure GitHub secrets

In the repo: **Settings → Secrets and variables → Actions**, add:

| Secret | Value |
|--------|--------|
| `AWS_ROLE_ARN` | `github_role_arn` from Terraform output |
| `AWS_REGION` | e.g. `us-east-1` (same as in `terraform.tfvars`) |
| `S3_BUCKET` | `s3_bucket_name` from Terraform output |
| `CLOUDFRONT_DISTRIBUTION_ID` | `cloudfront_distribution_id` from Terraform output |

### 4. Deploy on merge to main

Pushing or merging to `main` runs the **Deploy to AWS** workflow: it syncs the site files to S3 and invalidates the CloudFront cache. No long-lived AWS keys are stored in GitHub; the workflow uses OIDC with the role Terraform created.

## Local development

Open `index.html` in a browser or use a local server, e.g.:

```bash
python3 -m http.server 8000
# or: npx serve .
```
