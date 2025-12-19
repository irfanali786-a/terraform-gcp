resource "google_container_cluster" "gke" {
  name = "gke-autopilot"
  location = var.region


  enable_autopilot = true


  network = var.vpc_id
  subnetwork = var.subnet_id


  private_cluster_config {
    enable_private_nodes = true
    enable_private_endpoint = false
    master_ipv4_cidr_block = "172.16.0.0/28"
  }


  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
}