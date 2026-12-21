resource "realm_output_feed_databricks_zerobus" "example" {
  name                   = "databricks zerobus"
  destination_id         = realm_destination.databricks_zerobus.id
  auth                   = { credential_id = realm_credential.databricks_zerobus.id }
  ingestion_endpoint     = var.databricks_zerobus_ingestion_endpoint
  unity_catalog_endpoint = var.databricks_zerobus_unity_catalog_endpoint
  table                  = "security.audit.events"
}
