resource "realm_input_feed_abnormal" "mail" {
  source_id     = realm_source.abnormal.id
  name          = "Abnormal Security events"
  base_url      = "https://api.abnormalplatform.com/v1"
  credential_id = realm_credential.abnormal_token.id
  resources     = ["ABNORMAL_RESOURCE_THREATS", "ABNORMAL_RESOURCE_AUDIT_LOGS"]
}
