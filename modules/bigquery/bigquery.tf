resource "google_bigquery_dataset" "analytics" {
  dataset_id = "analytics_ds"
  location = var.location
}


resource "google_bigquery_table" "events" {
  dataset_id = google_bigquery_dataset.analytics.dataset_id
  table_id = "events"


  schema = <<EOF
[
{"name":"event_time","type":"TIMESTAMP","mode":"REQUIRED"},
{"name":"user_id","type":"STRING","mode":"NULLABLE"},
{"name":"event_type","type":"STRING","mode":"NULLABLE"}
]
EOF
}