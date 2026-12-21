resource "realm_input_feed_wiz_api" "cloud" {
  source_id = realm_source.wiz.id
  name      = "Wiz cloud security events"
  endpoint  = var.wiz_graphql_endpoint
  apis      = ["WIZ_API_AUDIT_LOGS", "WIZ_API_RISK_ISSUES"]
  auth      = { credential_id = realm_credential.wiz_oauth.id }
}
