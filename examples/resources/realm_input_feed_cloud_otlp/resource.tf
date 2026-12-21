resource "realm_input_feed_cloud_otlp" "example" {
  name        = "cloud otlp"
  source_id   = realm_source.cloud_otlp.id
  bearer_auth = { credential_id = realm_credential.cloud_otlp.id }
  tls_issuer  = "public"
}
