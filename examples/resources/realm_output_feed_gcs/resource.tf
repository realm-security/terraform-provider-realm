resource "realm_output_feed_gcs" "example" {
  name           = "gcs"
  destination_id = realm_destination.gcs.id
  auth           = { credential_id = realm_credential.gcs.id }
  bucket         = "security-audit-logs"
  format         = "OUTPUT_FEED_FORMAT_JSON"
  key_prefix     = "events/"
}
