# Use a dedicated private-key credential: deleting this feed can delete its credential in Realm.
resource "realm_input_feed_snowflake" "logs" {
  source_id     = realm_source.snowflake.id
  name          = "Snowflake audit logs"
  warehouse     = "SECURITY"
  poll_interval = 300
  snowflake_auth = {
    credential_id      = realm_credential.snowflake.id
    account_identifier = "myorg-myaccount"
    username           = "REALM_READER"
  }
}
