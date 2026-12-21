resource "realm_output_feed_panther_http" "events" {
  destination_id = realm_destination.panther.id
  name           = "Panther HTTP events"
  endpoint       = var.panther_http_source_url
  credential_id  = realm_credential.panther_token.id
  compression    = "COMPRESSION_GZIP"
}
