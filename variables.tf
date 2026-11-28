variable "ssh_public_key" {
  type        = string
  description = "Ansible users SSH public key"
}

variable "base_image" {
  type    = string
  default = "/var/lib/libvirt/images/base/ubuntu-22.04.img"
}

variable "network_cidr" {
  type    = string
  default = "10.10.10.0/24"
}

variable "vms" {
  type = map(object({
    ip     = string
    vcpu   = number
    memory = number # MB
    disk   = number # bytes
  }))
  default = {
    bastion = { ip = "10.10.10.10", vcpu = 1, memory = 1024, disk = 10737418240 }
    app-01  = { ip = "10.10.10.21", vcpu = 2, memory = 2048, disk = 21474836480 }
    db-01   = { ip = "10.10.10.31", vcpu = 2, memory = 2048, disk = 21474836480 }
  }
}
