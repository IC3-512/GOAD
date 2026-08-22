variable "proxmox_url" {}
variable "proxmox_username" {}
variable "proxmox_password" {}
variable "proxmox_skip_tls_verify" {}
variable "proxmox_node" {}
variable "proxmox_pool" {}
variable "proxmox_vm_storage" {}
variable "proxmox_iso_storage" {}
variable "winrm_username" {}
variable "winrm_password" {}
variable "vm_name" {}
variable "template_description" {}
variable "iso_file" {}
variable "autounattend_iso" {}
variable "autounattend_checksum" {}
variable "vm_cpu_cores" {}
variable "vm_memory" {}
variable "vm_disk_size" {}
variable "vm_disk_format" {}
variable "vm_sockets" {}
variable "os" {}

# Network the build VM is attached to. Defaults preserve the previous hardcoded
# values. These must match the bridge the template's clones will use -- see
# pm_network_bridge / pm_vlan in goad.ini.
variable "proxmox_bridge" {
  type    = string
  default = "vmbr3"
}
variable "proxmox_network_model" {
  type    = string
  default = "virtio"
}
# Proxmox accepts 1-4094; it rejects tag=0. Set this to "" for a bridge that is not
# VLAN-aware, which omits the tag instead of sending an invalid one.
variable "proxmox_vlan_tag" {
  type    = string
  default = "10"
}

