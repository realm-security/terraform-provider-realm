resource "realm_output_feed_elasticsearch" "example" {
  name           = "elasticsearch"
  destination_id = realm_destination.elasticsearch.id
  token          = { credential_id = realm_credential.elasticsearch.id }
  endpoint       = var.elasticsearch_endpoint
  api_version    = "ELASTICSEARCH_API_VERSION_8"
  mode           = "ELASTICSEARCH_MODE_BULK"
  index_mapping  = { (realm_source.audit.id) = "security-events" }
  pipeline_name  = "audit"
}
