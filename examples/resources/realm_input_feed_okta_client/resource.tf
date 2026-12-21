# Use a dedicated Okta OAuth private JWK credential: deleting this feed can
# delete its credential in Realm.
resource "realm_input_feed_okta_client" "logs" {
  source_id        = realm_source.okta.id
  name             = "Okta system logs"
  base_url         = "https://example.okta.com"
  interval_seconds = 60
  auth = {
    credential_id = realm_credential.okta.id
  }
}
