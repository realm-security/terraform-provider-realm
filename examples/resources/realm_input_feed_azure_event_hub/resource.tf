# Use a dedicated credential: deleting this feed can delete its credential in Realm.
resource "realm_input_feed_azure_event_hub" "logs" {
  source_id      = realm_source.azure.id
  name           = "Azure Event Hub logs"
  namespace      = "example.servicebus.windows.net"
  event_hub      = "security-events"
  consumer_group = "realm"
  auth = {
    credential_id = realm_credential.azure.id
    tenant_id     = var.azure_tenant_id
    client_id     = var.azure_client_id
  }
}
