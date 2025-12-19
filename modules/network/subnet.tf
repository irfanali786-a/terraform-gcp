resource "google_compute_subnetwork" "private" {
  name = "private-subnet"
  ip_cidr_range = "10.10.0.0/16"
  region = var.region
  network = google_compute_network.vpc.id
  private_ip_google_access = true
}