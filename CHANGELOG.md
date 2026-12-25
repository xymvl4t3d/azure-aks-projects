# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.3.1] - 2026-12-26

### Fixed

- ingress-nginx: set the Azure load balancer health probe path to `/healthz` so probes return 200 and the LoadBalancer forwards traffic.

## [0.3.0] - 2026-12-25

### Added

- Flux bootstrap manifests for lab 1 in `clusters/p1/flux-system/` (Flux v2.10.2), syncing `01-terraform-flux-platform/clusters/p1`.
- `clusters/p1/kustomization.yaml` with an explicit resource list (`flux-system`, `infra.yaml`) so the root sync does not rely on Flux's auto-generated kustomization.
- `clusters/p1/infra.yaml` Flux Kustomization and `infrastructure/ingress-nginx/`: namespace, HelmRepository and HelmRelease (chart ingress-nginx `~4.15`).
- NSG rule on `nsg-p1` allowing inbound TCP 80/443 only from the allowed IP ranges, so the ingress-nginx LoadBalancer is reachable only from the operator's public IP.

### Changed

- The network module takes the allowed IP ranges as an input and adds the ingress NSG rule.

## [0.2.0] - 2026-12-25

### Added

- Lab 1 Terraform creates the network and the AKS cluster:
  - `modules/network`: VNet, node subnet, NSG and the subnet/NSG association; outputs `subnet_id`, `vnet_id`, `vnet_name` and `nsg_id`.
  - `modules/aks`: user-assigned identity, Network Contributor role assignment on the subnet, and the Free-tier cluster with OIDC issuer, workload identity, Azure CNI Overlay with Cilium and manual node provisioning.
  - `api_server_access_profile.authorized_ip_ranges` limits the API server to the operator's public IP, detected with the `hashicorp/http` data source (`https://api.ipify.org`) or set explicitly with `api_authorized_ip_ranges`.
  - Service CIDR `172.16.0.0/16` and DNS service IP `172.16.0.10` to avoid overlapping the VNet address space.
- Terraform variables for `owner`, `expires`, `name_prefix`, `address_space`, `subnet_prefix`, `node_vm_size`, `api_authorized_ip_ranges` and `dns_prefix` (derived from the subscription id when unset); resource tags built from these values.

### Changed

- Lab 1 folder renamed from `01-terraform–flux-platform` to `01-terraform-flux-platform`.
- Lab 1 Terraform restructured from the flat `00-provider.tf` ... `05-output.tf` layout into a root (`provider.tf`, `main.tf`, `variables.tf`, `local.tf`, `output.tf`, `dev.tfvars`) with `modules/`.
- Node VM size is a `dev.tfvars` value (`Standard_FX2ms_v2`): AKS rejects B-series VMs for system node pools, and Free Trial subscriptions get a restricted AKS VM-size allow-list.
- `README.md` updated for the new folder name and layout.

### Removed

- Flat `00-provider.tf` ... `05-output.tf` Terraform files.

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

[Unreleased]: https://github.com/xymvl4t3d/azure-aks-projects/compare/v0.3.0...HEAD
[0.3.0]: https://github.com/xymvl4t3d/azure-aks-projects/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/xymvl4t3d/azure-aks-projects/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/xymvl4t3d/azure-aks-projects/releases/tag/v0.1.0
