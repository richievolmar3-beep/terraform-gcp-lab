terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "5.40.0" # stable recent version
    }
  }
}

provider "google" {
  credentials = file("key.json") # this is your service account key
  project     = "vital-axiom-466917-f6" # your GCP project ID
  region      = "us-central1"
  zone        = "us-central1-a"
}

# Create a small VM instance
resource "google_compute_instance" "vm_instance" {
  name         = "terraform-vm"
  machine_type = "e2-micro"

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = "default"
    access_config {} # gives the VM an external IP
  }
}
