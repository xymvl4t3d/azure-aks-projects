# azure-aks-projects

Hands-on Azure Kubernetes Service (AKS) labs practised on an Azure free account. Seven projects, each with a problem statement, worked in order from a GitOps platform baseline to autoscaling, audit evidence, and a cost comparison. I already run kubeadm and CKA-style drills on Proxmox, so the focus here is the managed layer: workload identity, ingress, policy, upgrades, and cost.

## Labs

| # | Lab | Focus | Status |
|---|-----|-------|--------|
| 1 | [Terraform and Flux platform](./01-terraform–flux-platform/00-PROBLEM-STATEMENT.md) | Rebuildable cluster baseline with GitOps | In progress |
| 2 | [Workload identity](./02-workload-identity/00-PROBLEM-STATEMENT.md) | Key Vault and Blob access with no stored credentials | Not started |
| 3 | [Ingress, TLS, canary](./03-ingress-tls-canary/00-PROBLEM-STATEMENT.md) | Gateway API, automated certificates, weighted traffic split | Not started |
| 4 | [KEDA, node autoscaling, cost](./04-keda-node-autoscaling-cost/00-PROBLEM-STATEMENT.md) | Scale to zero, node autoscaler, price per burst | Not started |
| 5 | [CIS audit evidence](./05-cis-audit-evidence/00-PROBLEM-STATEMENT.md) | Entra access, Azure Policy, audit logs, evidence table | Not started |
| 6 | [Upgrade and disruption](./06-upgrade-and-disruption/00-PROBLEM-STATEMENT.md) | Measure downtime during upgrade, drain, and zone loss | Not started |
| 7 | [AKS Automatic evaluation](./07-aks-automatic-evaluation/00-PROBLEM-STATEMENT.md) | 24 hour comparison against a hand built cluster | Not started |

Each folder holds the problem statement (the brief the work is done against). Terraform and manifests live beside it as each lab progresses.

## Repository layout

```
01-terraform–flux-platform/
├── 00-PROBLEM-STATEMENT.md
└── tf-files/                     Terraform root for lab 1
    ├── 00-provider.tf            terraform, required_providers, backend "azurerm", provider
    ├── 01-remote_state.tf
    ├── 02-main.tf
    ├── 03-variables.tf           location
    ├── 04-local.tf
    ├── 05-output.tf
    └── dev.tfvars                location = "southeastasia"
02-workload-identity/
└── 00-PROBLEM-STATEMENT.md
... 03 to 07 follow the same naming
```

## Remote state

Terraform state for lab 1 lives in Azure Blob Storage, the Azure equivalent of the S3 backend:

- resource group `rg-tfstate`
- storage account `sttfstatecbfc3b`
- container `tfstate`
- key `p1/terraform.tfstate`
- `use_azuread_auth = true`, so Terraform uses the `az login` session and the `Storage Blob Data Contributor` role assigned to the signed-in user

There is no DynamoDB equivalent on Azure: the state blob is locked with a native blob lease, so there is no separate lock resource to create. Each Terraform root that is added later gets its own key in the same container.

## Running a lab

```bash
az login
az account show -o table

cd 01-terraform–flux-platform/tf-files
terraform init
terraform plan -var-file=dev.tfvars
```

## Prerequisites

- Azure subscription (built on the Azure Free Trial) with the `az` CLI logged in
- Terraform 1.6 or later; the azurerm provider is pinned to 5.16.0
- `kubectl` and the Flux CLI for the labs that deploy workloads

## Cost and quota notes

Notes from the Free Trial used here (region `southeastasia`):

- AKS Free tier control plane is $0. Node VMs, the Standard Load Balancer, public IP, and OS disks bill hourly. Pass `--os-disk-size-gb 32`; the default disk is 128 GiB.
- Free Trial gives 4 vCPU total per region (every VM family row shows limit 4) and cannot request increases. Two B2als_v2 nodes use all of it.
- Free Trial allows 3 AKS clusters per region.
- Delete resource groups when a lab is finished: `az group delete -n <rg> --yes --no-wait`. Keep `rg-tfstate` until you no longer need the state.

## Conventions

- [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) for commit messages
- [Semantic Versioning](https://semver.org/) for tags
- [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), recorded in [CHANGELOG.md](./CHANGELOG.md)
