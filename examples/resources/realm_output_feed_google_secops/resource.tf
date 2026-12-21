resource "realm_output_feed_google_secops" "example" {
  name           = "google secops"
  destination_id = realm_destination.google_secops.id
  auth           = { credential_id = realm_credential.google_secops.id }
  format         = "OUTPUT_FEED_FORMAT_JSON"
  region         = "GCP_REGION_US"
  customer_id    = var.google_secops_customer_id
  namespace      = "security"
}
