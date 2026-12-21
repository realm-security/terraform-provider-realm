resource "realm_enrichment_dataset_config" "ipinfo" {
  slug          = "ipinfo-lite"
  schema_fields = ["country_code", "as_domain"]
}

resource "realm_source" "messages" {
  name   = "Messages"
  format = "SOURCE_FORMAT_ABNORMAL_SECURITY"
}

# Confirm join keys: look up each sender's IP in IpInfo Lite.
resource "realm_source_enrichment" "messages_ipinfo" {
  source_id     = realm_source.messages.id
  dataset_slug  = realm_enrichment_dataset_config.ipinfo.slug
  source_fields = ["messages[].senderIpAddress"]
}
