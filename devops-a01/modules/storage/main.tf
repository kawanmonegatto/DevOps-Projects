# Base Image Pool
resource "libvirt_pool" "data" {
  name = var.pool_name
  type = "dir"
  target = {
    path = var.pool_path
  }
}

# Download base image
resource "libvirt_volume" "base" {
  name     = "base.qcow2"
  pool     = libvirt_pool.data.name
  capacity = var.vm_capacity
  target = {
    format = {
      type = "qcow2"
    }
  }
  create = {
    content = { 
      url = var.base_image_url
    }
  }
}

# CoW overlay for VM disk
resource "libvirt_volume" "vm" {
  name     = "overlay.qcow2"
  pool     = libvirt_pool.data.name
  capacity = var.vm_capacity

  target = {
    format = {
      type = "qcow2"
    }
  }

  backing_store = {
    path   = libvirt_volume.base.path
    format = {
      type = "qcow2"
    }
  }
}
