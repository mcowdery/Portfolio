# Infrastructure

Terraform for the portfolio site: a private S3 bucket behind CloudFront,
an optional custom domain (ACM + Route53), and an IAM role GitHub Actions
assumes via OIDC to deploy — no long-lived AWS keys stored in the repo.

## One-time bootstrap (do this locally, not in CI)

CI can't create the very first thing it needs to authenticate with, so the
first `terraform apply` has to run from your own machine with your own AWS
credentials.

1. **Remote state — required before `deploy.yml` will work.** GitHub Actions
   runners are ephemeral, so if Terraform state only lives in a local file it
   won't persist between deploy runs and every push will try to recreate
   resources that already exist. Create an S3 bucket and DynamoDB table for
   state by hand, then uncomment the `backend "s3"` block in `versions.tf`
   with those names and run `terraform init -migrate-state`. If you just want
   to try things locally first, you can skip this initially — state will
   live in a local `terraform.tfstate` file (don't commit it; see
   `.gitignore`) — but set it up before you enable `deploy.yml`.
2. `cd infra`
3. `terraform init`
4. `terraform apply -var="github_repository=mcowdery/Portfolio"` — add
   `-var="domain_name=yourdomain.com" -var="hosted_zone_id=Z0..."` if you
   have a Route53 hosted zone ready.
5. Note the `github_deploy_role_arn` output.
6. In the GitHub repo settings, add a repository secret
   `AWS_DEPLOY_ROLE_ARN` with that value. The `deploy.yml` workflow uses it
   to assume the role via OIDC — no AWS access keys needed in GitHub.

After that, every push to `main` re-applies Terraform and redeploys the
site automatically (see `.github/workflows/deploy.yml`).

## Variables

| Variable            | Default            | Notes                                   |
|---------------------|--------------------|------------------------------------------|
| `project_name`      | `portfolio`        | Prefixes resource names                   |
| `aws_region`        | `us-east-1`        | Region for S3 / non-CloudFront resources  |
| `domain_name`       | `""`               | Set to attach a custom domain             |
| `hosted_zone_id`    | `""`               | Required if `domain_name` is set          |
| `github_repository` | `mcowdery/Portfolio` | Repo allowed to assume the deploy role  |

## Cost

S3 + CloudFront for a low-traffic static site typically runs a few cents to
low single-digit dollars per month. ACM certificates are free. Route53
hosted zones cost ~$0.50/month if you add a custom domain.
