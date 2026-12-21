resource "realm_output_feed_securonix_http" "example" {
  name           = "Securonix security events"
  destination_id = realm_destination.securonix.id
  url            = var.securonix_ingest_url
  credential_id  = realm_credential.securonix_token.id
  compression    = "COMPRESSION_GZIP"
}
