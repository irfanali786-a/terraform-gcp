resource "google_compute_firewall" "allow_lb_to_gke" {
  name = "allow-lb-to-gke"
  network = google_compute_network.vpc.name


  allow {
    protocol = "tcp"
    ports = ["443"]
  }


  source_ranges = [
    "130.211.0.0/22",
    "35.191.0.0/16"
  ]
}