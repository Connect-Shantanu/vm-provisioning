provider "google" {
  project = var.project_id
  region  = var.region
}

# 1. Internal Static IP Reserve
resource "google_compute_address" "internal_static_ip" {
  count        = 2 # Bina quotes ke bhi chalta hai
  name         = "rhel-cluster-static-ip-${count.index + 1}" # Unique naming
  subnetwork   = "default"
  address_type = "INTERNAL"
  address      = "10.160.0.${11 + count.index}" 
  region       = var.region
}

# 2. RHEL 9 VM Creation (Fixed count context)
resource "google_compute_instance" "rhel_node" {
  count        = 2
  name         = "rhel-cluster-node-0${count.index + 1}"
  machine_type = "e2-medium"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.rhel_image
      size  = 20
      type  = "pd-balanced"
    }
  }

  network_interface {
    network    = "default"
    network_ip = google_compute_address.internal_static_ip[count.index].address

    access_config {
      # to get external IP
    }
  }

  metadata = {
    serial-port-enable = "TRUE"
  }

  tags = ["http-server", "https-server", "cluster-node"]
}

# 3. For output (Fixed for multiple VMs)
output "vm_public_ips" {
  # to print external IP
  value = google_compute_instance.rhel_node[*].network_interface.0.access_config.0.nat_ip
}
