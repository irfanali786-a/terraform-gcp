resource "google_storage_bucket" "raw_data" {
  name = "${var.project_id}-raw-data"
  location = var.location
  storage_class = "STANDARD"


  uniform_bucket_level_access = true


  lifecycle_rule {
    condition { age = 30 }
    action {
      type = "SetStorageClass"
      storage_class = "NEARLINE"
    }
  }


  lifecycle_rule {
    condition { age = 90 }
    action {
      type = "SetStorageClass"
      storage_class = "COLDLINE"
    }
  }
}