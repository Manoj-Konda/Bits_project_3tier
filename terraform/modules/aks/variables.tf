variable "name" { type = string }
variable "resource_group_name" { type = string }
variable "location" { type = string }
variable "kubernetes_version" {
  type     = string
  default  = null
  nullable = true
}
variable "node_vm_size" { type = string }
variable "node_count" { type = number }
variable "node_min_count" { type = number }
variable "node_max_count" { type = number }
variable "subnet_id" { type = string }
variable "tags" {
  type    = map(string)
  default = {}
}
