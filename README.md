# Bits Cloud Project – Azure Edition

Terraform implementation of the original AWS project using Azure-native services.

## Architecture

- Azure Resource Group
- Azure Virtual Network with public and private subnets
- Azure NAT Gateway for private-subnet outbound connectivity
- Azure Kubernetes Service (AKS) with a managed system node pool
- Azure Linux jump-box VM in the public subnet
- System-assigned managed identities and Azure RBAC
- Jenkins pipeline for Terraform init, fmt, validate, plan and apply/destroy

The AKS cluster uses Azure-managed networking and the built-in Azure Disk CSI integration.
The AWS ALB Controller and EBS CSI IRSA resources have no direct one-for-one Terraform
translation: Azure ingress can be deployed separately (for example, with an ingress
controller/AGIC), and AKS provides the Azure Disk CSI driver as a managed integration.

## Prerequisites

1. Azure subscription and permissions to create resource groups, networking, AKS, VMs,
   role assignments and managed identities.
2. Terraform >= 1.5.
3. Azure CLI (`az`) and a Jenkins agent with Terraform installed.
4. For remote state, create an Azure Storage Account and Blob container **before**
   running `terraform init`.

## Configure

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars`:
- Set `subscription_id` to your Azure subscription ID.
- Set `location` and resource names.
- Set `jump_server_allowed_ssh_cidrs` to your public IP in CIDR notation, e.g. `203.0.113.10/32`.
  Do not leave SSH open to the internet.

Authenticate locally:

```bash
az login
az account set --subscription "<subscription-id>"
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```

To connect to AKS:

```bash
az aks get-credentials --resource-group "<resource-group-name>" --name "<aks-name>"
kubectl get nodes
```

To connect to the jump box, use the `jump_server_public_ip` output:

```bash
ssh azureuser@<jump-server-public-ip>
```

The jump-box VM uses a system-assigned managed identity. It runs `az login --identity`
and attempts to retrieve AKS credentials during cloud-init. The identity is granted the AKS Cluster User role and the AKS RBAC Cluster Admin role
so the jump box can retrieve credentials and administer this project cluster. This is
intentionally privileged; narrow the role if the jump box should have less access.

## Remote state

The `azurerm` backend in `terraform/versions.tf` uses example values. Create the
storage account/container first and update the backend values before `terraform init`.
Backend configuration cannot use Terraform input variables.

## Jenkins

Create Jenkins credentials:
- `AZURE_CLIENT_ID`
- `AZURE_CLIENT_SECRET`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

Use a service principal with narrowly scoped permissions. The service principal must
also be able to create the role assignments requested by this configuration, or those
assignments must be created by an administrator.

Set the Jenkins string parameter `action` to `apply` or `destroy`. Review the plan
and approve the manual input before the final stage.

## Cost and security notes

- AKS nodes, the jump VM, public IPs and NAT Gateway incur charges.
- The default AKS node pool has two nodes. Adjust sizing for your workload and budget.
- SSH ingress defaults to an empty list; add only trusted source CIDRs.
- The AKS API endpoint is public in this baseline, while node workloads use the private subnet.
- Review Azure region/SKU availability, quotas, policies and pricing before deployment.
- `terraform destroy` deletes the resources managed by this configuration. Remote state
  storage is intentionally separate and is not created or deleted by this project.
