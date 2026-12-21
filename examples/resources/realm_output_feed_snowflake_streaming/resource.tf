# Use a dedicated private-key credential for the Snowflake writer.
resource "realm_output_feed_snowflake_streaming" "events" {
  name           = "Snowpipe Streaming events"
  destination_id = realm_destination.snowflake.id
  database       = "SECURITY"
  schema         = "PUBLIC"
  table          = "EVENTS"
  format         = "OUTPUT_FEED_FORMAT_JSON"
  auth = {
    credential_id      = realm_credential.snowflake_writer.id
    account_identifier = "myorg-myaccount"
    username           = "REALM_WRITER"
  }
}
