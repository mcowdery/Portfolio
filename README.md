# Portfolio

Personal portfolio site for a DevOps engineer in the space & defense
industry. Content is confidential-work-free by design: it showcases skills,
personal/open-source projects, and academic research — not employer systems.

## Structure

```
site/     Astro static site (pages, content collections for projects & research)
infra/    Terraform: S3 + CloudFront (+ optional custom domain), GitHub OIDC deploy role
.github/  CI (build + terraform validate on PRs) and CD (deploy on push to main)
```

## Plan

### Phase 0 — Content strategy (the actual constraint)

You can't show employer work, so the site leans on three sources instead:

- **Skills, not artifacts.** The [About](site/src/pages/about.astro) page
  lists tools/domains (Terraform, Kubernetes, CI/CD, AWS GovCloud, etc.)
  without naming programs, systems, or anything ITAR/classification-adjacent.
  Keep it generic on purpose.
- **Research papers.** Drop PDFs in `site/public/papers/` and add an entry
  per paper in `site/src/content/research/` (copy `_TEMPLATE.md.example`).
- **New personal projects, added over time.** This repo itself is project
  #1 — its own IaC + CI/CD pipeline is a legitimate, non-confidential
  demonstration of DevOps skill. Beyond that, project ideas that don't
  require any company data:
  - Publish a reusable Terraform module (e.g. this S3+CloudFront pattern) to the public Terraform Registry.
  - A homelab or single-node k8s cluster with GitOps (ArgoCD/Flux) managed as code.
  - An observability stack demo (Prometheus + Grafana + alerting) on synthetic data.
  - A CI/CD pipeline template repo (reusable GitHub Actions workflows).
  - Cost/security scanning tooling (e.g. a small custom `tfsec`/`checkov` wrapper or policy-as-code examples with OPA/Conftest).
  - Write-ups/blog posts on general DevOps practices — these count as content too and are low-effort to add via the same content-collection pattern used for projects.

### Phase 1 — Ship a live site (this scaffold)

Astro static site + S3/CloudFront via Terraform + GitHub Actions CI/CD —
done in this commit. Remaining setup on your end (can't be done from here,
needs your AWS account):

1. Follow `infra/README.md` to bootstrap: create remote state storage,
   `terraform apply` once locally, add the `AWS_DEPLOY_ROLE_ARN` GitHub
   secret.
2. Push to `main` → the site builds and deploys automatically from then on.
3. Replace the placeholders in `site/src/pages/about.astro` (name, bio,
   education) and `site/src/pages/index.astro` (name).

### Phase 2 — Fill in content

- Add your research papers (see Phase 0).
- Add 1-2 more personal projects as you build them — each is just a new
  markdown file in `site/src/content/projects/`.

### Phase 3 — Polish (optional, later)

- Custom domain via `domain_name`/`hosted_zone_id` Terraform variables.
- Resume/CV page or download link.
- RSS feed / simple blog if you start writing.
- Swap the hand-rolled CSS for a design pass once content is real.

## Local development

```
cd site
npm install
npm run dev
```
