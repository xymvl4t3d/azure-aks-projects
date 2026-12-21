# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.1.0] - 2026-12-21

### Added

- Repository scaffold: `.editorconfig`, `.gitignore`, `README.md`, and this changelog.
- Problem statements for the seven AKS lab projects:
  - 01 Terraform and Flux platform
  - 02 Workload identity
  - 03 Ingress, TLS, canary
  - 04 KEDA, node autoscaling, cost
  - 05 CIS audit evidence
  - 06 Upgrade and disruption
  - 07 AKS Automatic evaluation
- Terraform scaffold for lab 1 (`01-terraform–flux-platform/tf-files`): azurerm provider 5.16.0, `azurerm` backend on Azure Blob Storage (`rg-tfstate`, container `tfstate`, key `p1/terraform.tfstate`, Entra ID auth), `location` variable, and `dev.tfvars` set to `southeastasia`.

[Unreleased]: https://github.com/xymvl4t3d/azure-aks-projects/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/xymvl4t3d/azure-aks-projects/releases/tag/v0.1.0
