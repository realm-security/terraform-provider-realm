resource "realm_input_feed_gcp_pubsub" "example" {
  name         = "gcp pubsub"
  source_id    = realm_source.gcp_pubsub.id
  auth         = { credential_id = realm_credential.gcp_pubsub.id }
  project      = "security-logs"
  subscription = "audit-events"
}
