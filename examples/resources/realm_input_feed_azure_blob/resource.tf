# Event Hub notifies Realm of new blobs. Use a dedicated token credential
# containing the Azure application's client secret.
resource "realm_input_feed_azure_blob" "logs" {
  name            = "Azure storage logs"
  source_id       = realm_source.azure_logs.id
  storage_account = "securitystorage"
  container       = "logs"
  namespace       = "security.servicebus.windows.net"
  event_hub       = "blob-notifications"
  consumer_group  = "realm"
  auth = {
    credential_id = realm_credential.azure_blob_token.id
    tenant_id     = var.azure_tenant_id
    client_id     = var.azure_client_id
  }
}
