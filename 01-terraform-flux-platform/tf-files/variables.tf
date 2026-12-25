variable "owner" {
  type = string
}

variable "expires" {
  type = string

  validation {
    condition     = can(regex("^\\d{4}-\\d{2}-\\d{2}$", var.expires))
    error_message = "expires must be in YYYY-MM-DD format."
  }
}

variable "location" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "subnet_prefix" {
  type = string
}

variable "node_vm_size" {
  type = string
}

variable "api_authorized_ip_ranges" {
  type    = list(string)
  default = null
}