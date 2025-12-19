resource "google_compute_global_address" "ingress_ip" {
  name = "gke-ingress-ip"
}


resource "google_compute_managed_ssl_certificate" "ssl" {
  name = "gke-managed-cert"
  managed {
    domains = var.domains
  }
}