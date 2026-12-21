# Use a dedicated Realm token credential containing the Duo integration secret.
resource "realm_input_feed_cisco_duo" "admin" {
  source_id       = realm_source.duo.id
  name            = "Duo Admin API"
  host            = "api-00000000.duosecurity.com"
  integration_key = var.duo_integration_key
  credential_id   = realm_credential.duo_secret.id
  poll_interval   = 120
}
