variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "eastus"
}

variable "project_name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "shopverse"
}

variable "resource_group_name" {
  description = "Resource group name"
  type        = string
  default     = "bits-project"
}

variable "vnet_address_space" {
  description = "Address space for the Azure VNet"
  type        = string
  default     = "10.0.0.0/16"
}

variable "aks_subnet_prefix" {
  description = "CIDR for the AKS node subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "jump_subnet_prefix" {
  description = "CIDR for the jump server subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "aks_name" {
  description = "AKS cluster name"
  type        = string
  default     = "shopverse-aks"
}

variable "kubernetes_version" {
  description = "Kubernetes version; null lets Azure select a supported default"
  type        = string
  default     = null
  nullable    = true
}

variable "node_vm_size" {
  description = "Azure VM size for AKS nodes"
  type        = string
  default     = "Standard_D2s_v5"
}

variable "node_count" {
  description = "Initial AKS node count"
  type        = number
  default     = 2
}

variable "node_min_count" {
  description = "Minimum AKS node count"
  type        = number
  default     = 1
}

variable "node_max_count" {
  description = "Maximum AKS node count"
  type        = number
  default     = 4
}

variable "create_jump_server" {
  description = "Whether to create the Linux jump server"
  type        = bool
  default     = true
}

variable "jump_server_vm_size" {
  description = "Azure VM size for the jump server"
  type        = string
  default     = "Standard_B2s"
}

variable "jump_server_admin_username" {
  description = "Linux administrator username for the jump server"
  type        = string
  default     = "azureuser"
}

variable "jump_server_ssh_public_key" {
  description = "SSH public key contents for the jump server"
  type        = string
  sensitive   = true
}

variable "jump_server_allowed_ssh_cidrs" {
  description = "CIDRs allowed to SSH to the jump server; set your public IP /32"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Additional common tags"
  type        = map(string)
  default     = {}
}
