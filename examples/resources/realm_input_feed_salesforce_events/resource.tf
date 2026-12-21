# Use an OAuth client credentials grant with access to Salesforce Event Monitoring.
resource "realm_input_feed_salesforce_events" "example" {
  name        = "Salesforce login activity"
  source_id   = realm_source.salesforce.id
  url         = "https://my-company.my.salesforce.com"
  auth        = { credential_id = realm_credential.salesforce_oauth.id }
  event_types = ["SALESFORCE_EVENT_TYPE_LOGIN", "SALESFORCE_EVENT_TYPE_LOGOUT"]
}
