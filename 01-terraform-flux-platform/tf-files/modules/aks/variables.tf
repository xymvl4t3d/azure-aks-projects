variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "dns_prefix" {
  type    = string
  default = null
}

variable "node_vm_size" {
  type = string
}

variable "api_authorized_ip_ranges" {
  type = list(string)
}