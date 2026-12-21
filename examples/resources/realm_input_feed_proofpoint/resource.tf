resource "realm_input_feed_proofpoint" "example" {
  name          = "proofpoint"
  source_id     = realm_source.example.id
  auth          = { credential_id = realm_credential.proofpoint.id }
  poll_interval = 60
}
