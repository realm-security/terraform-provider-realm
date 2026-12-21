resource "realm_output_feed_exabeam" "example" {
  name           = "exabeam"
  destination_id = realm_destination.exabeam.id
  credential_id  = realm_credential.exabeam.id
  format         = "OUTPUT_FEED_FORMAT_JSON"
  endpoint       = var.exabeam_endpoint
}
