resource "realm_input_feed_netsuite" "example" {
  name                = "netsuite"
  source_id           = realm_source.netsuite.id
  auth                = { credential_id = realm_credential.netsuite.id }
  netsuite_account_id = var.netsuite_netsuite_account_id
  page_size           = 100
}
