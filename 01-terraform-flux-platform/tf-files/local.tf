locals {
  common_tags = {
    project = var.name_prefix
    owner   = var.owner
    expires = var.expires
  }

  api_authorized_ip_ranges = var.api_authorized_ip_ranges != null ? var.api_authorized_ip_ranges : ["${chomp(data.http.admin_ip.response_body)}/32"]
}