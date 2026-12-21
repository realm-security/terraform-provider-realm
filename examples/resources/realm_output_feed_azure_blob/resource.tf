# Use a dedicated token credential containing the writer application's client secret.
resource "realm_output_feed_azure_blob" "archive" {
  destination_id  = realm_destination.azure_archive.id
  name            = "Azure Blob archive"
  storage_account = "securityarchive"
  container       = "archive"
  blob_prefix     = "events/"
  format          = "OUTPUT_FEED_FORMAT_JSON"
  auth = {
    credential_id = realm_credential.azure_writer.id
    tenant_id     = var.azure_tenant_id
    client_id     = var.azure_client_id
  }
}
