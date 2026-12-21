resource "realm_output_feed_splunk_hec" "example" {
  name            = "splunk hec"
  destination_id  = realm_destination.splunk_hec.id
  credential_id   = realm_credential.splunk_hec.id
  endpoint        = var.splunk_hec_endpoint
  format          = "OUTPUT_FEED_FORMAT_JSON"
  endpoint_target = "SPLUNK_ENDPOINT_TARGET_EVENT"
  index           = "security"
}
