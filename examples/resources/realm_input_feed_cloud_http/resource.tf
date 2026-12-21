resource "realm_input_feed_cloud_http" "example" {
  name       = "cloud http"
  source_id  = realm_source.cloud_http.id
  tls_issuer = "public"
  hmac_auth  = { credential_id = realm_credential.cloud_http.id, signature_header = "X-Signature" }
}

output "cloud_http_ingest_url" {
  value = realm_input_feed_cloud_http.example.ingest_url
}
