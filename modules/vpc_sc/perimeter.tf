resource "google_access_context_manager_service_perimeter" "perimeter" {
  parent = "accessPolicies/${var.access_policy_id}"
  name = "accessPolicies/${var.access_policy_id}/servicePerimeters/prod"
  title = "prod"


  status {
    restricted_services = [
      "storage.googleapis.com",
      "bigquery.googleapis.com",
      "sqladmin.googleapis.com"
    ]
  }
}