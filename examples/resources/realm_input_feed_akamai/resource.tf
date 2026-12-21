resource "realm_input_feed_akamai" "example" {
  name       = "akamai"
  source_id  = realm_source.example.id
  auth       = { credential_id = realm_credential.akamai.id }
  base_url   = var.akamai_base_url
  config_ids = var.akamai_config_ids
}
