provider "google" {
  project     = var.project
  credentials = var.credentials_file != "" ? file(var.credentials_file) : null
  region      = var.region
  zone        = var.zone
}

# ==============================================================================
# NETWORK RESOURCES
# ==============================================================================

# Core VPC Network
resource "google_compute_network" "pfsense_vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
}

# LAN Subnetwork (Internal Private Network)
resource "google_compute_subnetwork" "pfsense_subnet_lan" {
  name          = var.subnet_name_lan
  ip_cidr_range = var.subnet_ip_range_lan
  network       = google_compute_network.pfsense_vpc.id
  region        = var.region
}

# WAN Subnetwork (External / Public-facing Network)
resource "google_compute_subnetwork" "pfsense_subnet_wan" {
  name          = var.subnet_name_wan
  ip_cidr_range = var.subnet_ip_range_wan
  network       = google_compute_network.pfsense_vpc.id
  region        = var.region
}

# Reserved Regional Static External IP address for pfSense WAN interface
resource "google_compute_address" "pfsense_wan_static_ip" {
  name   = "pfsense-wan-static-ip"
  region = var.region
}

# ==============================================================================
# COMPUTE INSTANCE (pfSense Appliance)
# ==============================================================================

resource "google_compute_instance" "default" {
  name           = "pf-sense"
  machine_type   = "e2-medium"
  zone           = var.zone
  tags           = ["pfsense-firewall"]
  can_ip_forward = true

  metadata = {
    serial-port-enable = "true"
  }

  boot_disk {
    initialize_params {
      image = var.pfimage
    }
  }

  # First NIC: WAN interface with reserved Static External IP
  network_interface {
    subnetwork = google_compute_subnetwork.pfsense_subnet_wan.id
    access_config {
      nat_ip = google_compute_address.pfsense_wan_static_ip.address
    }
  }

  # Second NIC: LAN interface (Internal routing only)
  network_interface {
    subnetwork = google_compute_subnetwork.pfsense_subnet_lan.id
  }
}

# ==============================================================================
# GCP INGRESS FIREWALL RULES (Security at GCE Layer)
# ==============================================================================

# Rule 1 — Allow SSH and Ping (ICMP) from authorized administrators
resource "google_compute_firewall" "allow_ssh_ping" {
  name    = "allow-ssh-ping"
  network = google_compute_network.pfsense_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  allow {
    protocol = "icmp"
  }

  source_ranges = var.admin_source_ranges
  target_tags   = ["pfsense-firewall"]
}

# Rule 2 — Allow WebGUI Access (HTTP and HTTPS) from authorized administrators
resource "google_compute_firewall" "allow_pfsense_gui" {
  name    = "allow-pfsense-gui"
  network = google_compute_network.pfsense_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["80", "443"]
  }

  source_ranges = var.admin_source_ranges
  target_tags   = ["pfsense-firewall"]
}
