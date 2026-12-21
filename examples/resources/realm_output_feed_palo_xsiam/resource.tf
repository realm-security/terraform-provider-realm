resource "realm_output_feed_palo_xsiam" "example" {
  name           = "palo xsiam"
  destination_id = realm_destination.palo_xsiam.id
  credential_id  = realm_credential.palo_xsiam.id
  format         = "OUTPUT_FEED_FORMAT_JSON"
  collector_url  = var.palo_xsiam_collector_url
}
