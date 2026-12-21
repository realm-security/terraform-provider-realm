resource "realm_output_feed_http" "example" {
  name           = "Security events over HTTPS"
  destination_id = realm_destination.example.id
  endpoint       = "https://logs.example.com/events"
  compression    = "COMPRESSION_GZIP"
  format         = "OUTPUT_FEED_FORMAT_JSON"
  auth = {
    auth_type     = "HTTP_AUTH_TYPE_BEARER"
    credential_id = realm_credential.receiver_token.id
  }
}
