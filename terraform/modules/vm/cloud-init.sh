#!/bin/bash
set -euxo pipefail

export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get upgrade -y
apt-get install -y ca-certificates curl apt-transport-https lsb-release gnupg git unzip

# Azure CLI
curl -sL https://aka.ms/InstallAzureCLIDeb | bash

# kubectl
az aks install-cli

# Helm
curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Docker Engine from Ubuntu packages
apt-get install -y docker.io
systemctl enable --now docker
usermod -aG docker ${admin_username} || true

# Authenticate with the VM's system-assigned managed identity and fetch AKS credentials.
# This can fail briefly while RBAC role assignment propagation completes.
sudo -u ${admin_username} bash -c '
  az login --identity || true
  az aks get-credentials --resource-group "${aks_resource_group}" --name "${aks_name}" --overwrite-existing || true
'

echo "Azure jump server bootstrap complete."
