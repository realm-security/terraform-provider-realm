resource "realm_output_feed_bigquery" "example" {
  name           = "Security events in BigQuery"
  destination_id = realm_destination.example.id
  project_id     = "security-analytics"
  dataset_id     = "logs"
  table_id       = "events" # Existing table in the destination dataset.
  auth           = { credential_id = realm_credential.bigquery_writer.id }
}
