---
title: "This Portfolio"
summary: "Static site built with Astro, provisioned on AWS via Terraform, and deployed through a GitHub Actions CI/CD pipeline."
tags: ["Terraform", "AWS", "GitHub Actions", "Astro", "IaC"]
date: 2026-07-11
featured: true
---

The site you're looking at is itself a DevOps project: infrastructure
(S3 + CloudFront) is defined in `infra/` with Terraform, and every push to
`main` runs a GitHub Actions pipeline that builds the static site, applies
the Terraform plan, syncs the build output to S3, and invalidates the
CloudFront cache.

Add a link to the repo once it's public.
