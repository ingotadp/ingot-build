<a href="https://github.com/ingotadp/ingot-build">
    <img
        src="/assets/banners/main-banner.png"
        alt="A Modern, Highly Modular Hub-and-Spoke Application Delivery Platform (ADP)"
        width="1100"
        height="250"
        loading="lazy"
    />
</a>

# Ingot - Build

[![Build](https://github.com/ingotadp/ingot-build/actions/workflows/build.yml/badge.svg)](https://github.com/ingotadp/ingot-build/actions/workflows/build.yml)
[![Security Gate](https://github.com/ingotadp/ingot-build/actions/workflows/security-gate.yml/badge.svg)](https://github.com/ingotadp/ingot-build/actions/workflows/security-gate.yml)
[![Licence: MIT](https://img.shields.io/badge/Licence-MIT-green.svg)](https://github.com/ingotadp/ingot-build/blob/main/LICENSE)

<div align="justify">

> Reusable workflow orchestration and container build engine for [**IngotADP**](https://github.com/ingotadp).   

</div>

## Overview

<div align="justify">

`ingot-build` is the continuous integration and artefact compilation spoke of the IngotADP platform. It provisions the Google Cloud Artifact Registry repository via Terraform and builds the reference Go workload (`ingot-ref`) into immutable container images. Every build authenticates keylessly via Google Cloud Workload Identity Federation (WIF) managed by [`ingot-core`](https://github.com/ingotadp/ingot-core), passes pre-merge Policy-as-Code enforcement from [`ingot-secure`](https://github.com/ingotadp/ingot-secure), and publishes pinned image digests for downstream deployment in [`ingot-sandbox`](https://github.com/ingotadp/ingot-sandbox).   

</div>

## Repository Structure

```text
ingot-build/
├── .github/workflows/          # CI, security gate, Terraform plan, and container build pipelines
├── cmd/
│   └── ingot-ref/              # Reference Go application source (main.go)
├── environments/
│   └── bootstrap/              # Root Terraform configuration and remote GCS state backend
├── modules/
│   └── artifact-registry/      # Reusable Terraform module for Google Cloud Artifact Registry
├── Dockerfile                  # Multi-stage container build definition for ingot-ref
└── go.mod                      # Go module manifest
```

## CI/CD & Governance Workflows

| Workflow | Trigger | Purpose |
| :--- | :--- | :--- |
| `lint.yml` | Pull Request | Runs `terraform fmt`, `terraform validate`, and static linting across infrastructure definitions. |
| `security-gate.yml` | Pull Request | Invokes the reusable `ingot-secure` gate (OPA/Conftest Rego policies, Trivy scan, and Gitleaks). |
| `plan.yml` | Pull Request | Generates a speculative Terraform plan for the Artifact Registry state backend. |
| `build.yml` | Push / Dispatch | Compiles `ingot-ref`, builds the container image, validates image policies, and pushes pinned digests to Artifact Registry. |

# Licence

<div align="justify">

The `ingot-build` repository is open source and provided under the [MIT License](https://github.com/ingotadp/ingot-build/blob/main/LICENSE).   

</div>
