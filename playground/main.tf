# playground: built once and kept up. The installation Papertrail builds
# against. No customer data; the controller database is dumped nightly
# with `make backup`.
# The UpCloud token comes from UPCLOUD_TOKEN in the environment.

terraform {
  required_version = ">= 1.5"

  required_providers {
    upcloud = {
      source  = "UpCloudLtd/upcloud"
      version = "~> 5.0"
    }
  }
}

provider "upcloud" {}

variable "name" { type = string }
variable "zone" { type = string }
variable "controller_plan" { type = string }
variable "controller_storage_gb" { type = number }
variable "worker_plan" { type = string }
variable "worker_storage_gb" { type = number }
variable "egress_enabled" { type = bool }
variable "egress_plan" {
  type    = string
  default = null
}
variable "egress_storage_gb" {
  type    = number
  default = null
}
variable "worker_public_outbound" { type = bool }
variable "admin_cidrs" { type = list(string) }
variable "wireguard_cidrs" { type = list(string) }
variable "ssh_public_key_file" { type = string }

module "installation" {
  # By path while nordkraft-deploy has no tag. Becomes
  # git::https://github.com/ft-karlsson/nordkraft-deploy.git//terraform/modules/upcloud-installation?ref=v0.1.0
  source = "../../nordkraft-deploy/terraform/modules/upcloud-installation"

  name                   = var.name
  zone                   = var.zone
  controller_plan        = var.controller_plan
  controller_storage_gb  = var.controller_storage_gb
  worker_plan            = var.worker_plan
  worker_storage_gb      = var.worker_storage_gb
  egress_enabled         = var.egress_enabled
  egress_plan            = var.egress_plan
  egress_storage_gb      = var.egress_storage_gb
  ssh_public_keys        = [trimspace(file(pathexpand(var.ssh_public_key_file)))]
  admin_cidrs            = var.admin_cidrs
  wireguard_cidrs        = var.wireguard_cidrs
  controller_public      = true
  worker_public_outbound = var.worker_public_outbound
}

output "nodes" {
  value = module.installation.nodes
}

output "inventory" {
  value = module.installation.inventory
}
