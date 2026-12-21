resource "realm_output_feed_azure_monitor_dcr" "example" {
  name           = "azure monitor dcr"
  destination_id = realm_destination.azure_monitor_dcr.id
  auth           = { credential_id = realm_credential.azure_monitor_dcr.id, tenant_id = var.azure_tenant_id, client_id = var.azure_client_id }
  endpoint       = var.azure_monitor_dcr_endpoint
  format         = "OUTPUT_FEED_FORMAT_JSON"
  dcr_id         = var.azure_monitor_dcr_dcr_id
}
