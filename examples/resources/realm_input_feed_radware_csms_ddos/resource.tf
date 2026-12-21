resource "realm_input_feed_radware_csms_ddos" "example" {
  name               = "radware csms ddos"
  source_id          = realm_source.radware_csms_ddos.id
  credential_id      = realm_credential.radware_csms_ddos.id
  radware_account_id = var.radware_csms_ddos_radware_account_id
  page_size          = 100
}
