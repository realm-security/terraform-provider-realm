resource "realm_output_feed_hydrolix" "example" {
  name           = "hydrolix"
  destination_id = realm_destination.hydrolix.id
  credential_id  = realm_credential.hydrolix.id
  host           = var.hydrolix_host
  project_name   = "security"
  table_name     = "events"
}
