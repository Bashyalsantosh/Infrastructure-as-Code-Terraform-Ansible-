# --- नेटवर्क ---
resource "libvirt_network" "nrb" {
  name      = "nrb-lab"
  mode      = "nat"
  domain    = "nrb.lab"
  addresses = [var.network_cidr]
  autostart = true

  dns {
    enabled = true
  }
}

# --- Storage pool ---
resource "libvirt_pool" "nrb" {
  name = "nrb-pool"
  type = "dir"
  path = "/var/lib/libvirt/images/nrb-pool"
}

resource "libvirt_volume" "base" {
  name   = "ubuntu-base"
  pool   = libvirt_pool.nrb.name
  source = var.base_image
  format = "qcow2"
}

resource "libvirt_volume" "disk" {
  for_each       = var.vms
  name           = "${each.key}.qcow2"
  pool           = libvirt_pool.nrb.name
  base_volume_id = libvirt_volume.base.id
  size           = each.value.disk
  format         = "qcow2"
}

# --- Cloud-init ---
resource "libvirt_cloudinit_disk" "init" {
  for_each = var.vms
  name     = "${each.key}-init.iso"
  pool     = libvirt_pool.nrb.name

  user_data = templatefile("${path.module}/cloud-init.tpl", {
    hostname = each.key
    ssh_key  = var.ssh_public_key
  })

  network_config = templatefile("${path.module}/network-config.tpl", {
    ip = each.value.ip
  })
}

# --- VM हरू ---
resource "libvirt_domain" "vm" {
  for_each = var.vms
  name     = each.key
  vcpu     = each.value.vcpu
  memory   = each.value.memory
  cloudinit = libvirt_cloudinit_disk.init[each.key].id

  network_interface {
    network_id = libvirt_network.nrb.id
  }

  disk {
    volume_id = libvirt_volume.disk[each.key].id
  }

  console {
    type        = "pty"
    target_port = "0"
    target_type = "serial"
  }

  graphics {
    type        = "vnc"
    listen_type = "address"
  }
}
