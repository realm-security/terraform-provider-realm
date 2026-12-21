resource "realm_input_feed_splunk_hec" "app_logs" {
  source_id     = realm_source.app_logs.id
  name          = "app-logs-hec-feed"
  description   = "Splunk HTTP Event Collector feed for application logs"
  credential_id = realm_credential.splunk_token.id

  tls_issuer = "public"
}
