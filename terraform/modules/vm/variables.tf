variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "subnet_id" { type = string }
variable "vm_size" { type = string }
variable "admin_username" { type = string }
variable "ssh_public_key" {
  type      = string
  sensitive = true
}
variable "allowed_ssh_cidrs" {
  type    = list(string)
  default = []
}
variable "aks_name" { type = string }
variable "aks_resource_group" { type = string }
variable "tags" {
  type    = map(string)
  default = {}
}
