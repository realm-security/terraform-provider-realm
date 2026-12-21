resource "realm_input_feed_cyberark_privilege_cloud" "example" {
  name                = "cyberark privilege cloud"
  source_id           = realm_source.cyberark_privilege_cloud.id
  auth                = { credential_id = realm_credential.cyberark_privilege_cloud.id }
  identity_tenant_url = var.cyberark_privilege_cloud_identity_tenant_url
  api_url             = var.cyberark_privilege_cloud_api_url
  page_size           = 100
}
