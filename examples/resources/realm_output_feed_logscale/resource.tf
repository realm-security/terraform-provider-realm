# Use the LogScale base URL and a repository ingest token.
resource "realm_output_feed_logscale" "example" {
  name           = "Falcon LogScale security events"
  destination_id = realm_destination.logscale.id
  endpoint       = var.logscale_base_url
  credential_id  = realm_credential.logscale_ingest_token.id
  format         = "OUTPUT_FEED_FORMAT_JSON"
}
