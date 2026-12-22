variable "subscription_id" {
  description = "Azure subscription ID"
  type        = string
  default     = "9abe0069-bc78-441c-913b-3209a8ba87dd"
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
  default     = "bits-project-cicd"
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
  default     = "Standard_D2s_v4"
}

variable "node_count" {
  description = "Initial AKS node count"
  type        = number
  default     = 1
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
  default     = false
}

variable "jump_server_vm_size" {
  description = "Azure VM size for the jump server"
  type        = string
  default     = "Standard_B2pts_v2"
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
  default     = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCy0tfe3TYOG06gOH1aGizwckaEpCQfop9wmCGuyODg/7IlhAsYvvZ9n+Oq2IzDl+ZfNjmy6NYMMAwz5dAwwE9WM+ZY0q6HIEDRUpe2wQ/EWnoKBPr9MRcfV0O3ecz1V4FxSVkl1st2pVwZxwcbEtjclChNbYTbp6bev8JLJmiOkDSwdrVOaRmrHrk6VvelQqb7dKNQh8+c8fFtdkvCIX2vwYA5YPsF8kf/qkLcx1hoFdVM/n8ZHtfiYd9YqJy16AsjPRJhHUJ+/sfVRI/GIyBo6aaWVLGAHY6wRaXiRrcgDcUmf6iL97O9pmd4yVgOc2XjlN27+OKILmEsDVBzG3CEJ7m+kpcfoCaTskZRl+hZI1a9s5QKajMiCUFLYjAUIKv0oQIaGwWqXyc5jP7ltMtKk4yrxyOCW+DZP+tG0Phzf+O8Q6+CQzwkVvFvxryReyF0tVeUJeXAuiinBqAAEj9lP0VW5u7SjFW8ulUML5sEb0waaIzsfTo4aZhP+R+KPFDPLieHlKe8yuLMEPXEfzVcyRwSEZmTI4UAfwYAhLgsUJ7KWpUhwKHaDzsIV5QxHWfIz/04BcjbdEnhm4H63K3PSTwF83Y98K62Ja+z/gZi/JN1Iait9bSZxxYdHaloOB6DXoyc+waj8moCz9O4EozJ5iDjpk7EcstOnACaXKPlgw== azureuser@Bits-Project-VM"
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
