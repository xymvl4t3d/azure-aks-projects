# az | tf | k8s Projects

Hands-on Azure Kubernetes Service (AKS) labs practised on an Azure free account. Seven projects, each with a problem statement, worked in order from a GitOps platform baseline to autoscaling, audit evidence, and a cost comparison. I already run kubeadm and CKA-style drills on Proxmox, so the focus here is the managed layer: workload identity, ingress, policy, upgrades, and cost.

## Labs

| # | Lab | Focus | Status |
|---|-----|-------|--------|
| 1 | [Terraform and Flux platform](./01-terraform-flux-platform/00-PROBLEM-STATEMENT.md) | Rebuildable cluster baseline with GitOps | In progress |
| 2 | [Workload identity](./02-workload-identity/00-PROBLEM-STATEMENT.md) | Key Vault and Blob access with no stored credentials | Not started |
| 3 | [Ingress, TLS, canary](./03-ingress-tls-canary/00-PROBLEM-STATEMENT.md) | Gateway API, automated certificates, weighted traffic split | Not started |
| 4 | [KEDA, node autoscaling, cost](./04-keda-node-autoscaling-cost/00-PROBLEM-STATEMENT.md) | Scale to zero, node autoscaler, price per burst | Not started |
| 5 | [CIS audit evidence](./05-cis-audit-evidence/00-PROBLEM-STATEMENT.md) | Entra access, Azure Policy, audit logs, evidence table | Not started |
| 6 | [Upgrade and disruption](./06-upgrade-and-disruption/00-PROBLEM-STATEMENT.md) | Measure downtime during upgrade, drain, and zone loss | Not started |
| 7 | [AKS Automatic evaluation](./07-aks-automatic-evaluation/00-PROBLEM-STATEMENT.md) | 24 hour comparison against a hand built cluster | Not started |

Each folder holds the problem statement (the brief the work is done against). Terraform and manifests live beside it as each lab progresses.

## Repository layout

```
01-terraform-flux-platform/
├── 00-PROBLEM-STATEMENT.md
├── tf-files/                     Terraform root for lab 1
│   ├── provider.tf               terraform block, required providers, azurerm backend
│   ├── main.tf                   resource group and module calls
│   ├── variables.tf
│   ├── local.tf                  common tags and API server allowed IP ranges
│   ├── output.tf
│   ├── dev.tfvars                lab 1 values
│   └── modules/
│       ├── network/              VNet, subnet, NSG, subnet and NSG association
│       └── aks/                  identity, role assignment, AKS cluster
└── clusters/p1/                  Flux manifests, added by `flux bootstrap`
02-workload-identity/
└── 00-PROBLEM-STATEMENT.md
... 03 to 07 follow the same naming
```

## Lab 1 inputs

`dev.tfvars` holds every deployment value. The modules take them as inputs, so nothing in the code is tied to one account or region.

| Variable | Value here | Notes |
|---|---|---|
| `owner` | `xymvl4t3d` | `owner` tag |
| `expires` | `2027-01-14` | `expires` tag, `YYYY-MM-DD` |
| `location` | `southeastasia` | |
| `name_prefix` | `p1` | prefixes resource names and the `project` tag |
| `address_space` | `["10.0.0.0/16"]` | VNet address space |
| `subnet_prefix` | `10.0.1.0/24` | node subnet |
| `node_vm_size` | `Standard_FX2ms_v2` | must be on the subscription's AKS VM-size allow-list |
| `api_authorized_ip_ranges` | not set | CIDRs allowed to reach the API server; when unset, the public IP of the machine running Terraform is used (looked up at plan time) |

`dns_prefix` is optional: the AKS module derives it from the subscription id (`aks-<name_prefix>-<first 8 of subscription id>`), and a caller can override it with the module input of the same name.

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

cd 01-terraform-flux-platform/tf-files
terraform init
terraform plan -var-file=dev.tfvars
terraform apply -var-file=dev.tfvars
```

## Prerequisites

- Azure subscription (built on the Azure Free Trial) with the `az` CLI logged in
- Terraform 1.6 or later; the azurerm provider is pinned to 5.16.0 and `hashicorp/http` to 3.2
- `kubectl` for the cluster and the `flux` CLI for the GitOps half of lab 1

## Cost and quota notes

Notes from the Free Trial used here (region `southeastasia`):

- AKS Free tier control plane is $0. Node VMs, the Standard Load Balancer, public IP, and OS disks bill hourly. The node pool sets `os_disk_size_gb = 32`; the AKS default is 128 GiB.
- Free Trial gives 4 vCPU and 3 AKS clusters per region, with no quota increase.
- AKS does not support B-series VMs for system node pools, and Free Trial subscriptions get a restricted AKS VM-size allow-list per region. `az vm list-skus` does not show that restriction; the allowed sizes come back in the AKS 400 error (or the portal node-size list). The cheapest 2 vCPU size allowed in southeastasia was `Standard_FX2ms_v2` at $0.321/hr, about $8.6/day together with the load balancer, public IP, and OS disk.
- Stop the cluster while not working to pause node billing: `az aks stop -g rg-p1-platform -n aks-p1`, resume with `az aks start -g rg-p1-platform -n aks-p1`.
- Delete resource groups when a lab is finished: `az group delete -n <rg> --yes --no-wait` (or `terraform destroy`). Keep `rg-tfstate` until you no longer need the state.

## Conventions

- [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/) for commit messages
- [Semantic Versioning](https://semver.org/) for tags
- [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), recorded in [CHANGELOG.md](./CHANGELOG.md)
