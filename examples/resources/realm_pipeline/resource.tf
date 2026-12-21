resource "realm_pipeline" "logs_to_archive" {
  name           = "app-logs-to-archive"
  source_id      = realm_source.logs.id
  destination_id = realm_destination.archive.id
}
