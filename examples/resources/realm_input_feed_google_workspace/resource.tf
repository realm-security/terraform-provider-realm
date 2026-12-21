# Use a dedicated Google Workspace domain-wide delegation credential.
resource "realm_input_feed_google_workspace" "audit" {
  name          = "Workspace audit logs"
  source_id     = realm_source.workspace.id
  resources     = ["GOOGLE_WORKSPACE_APPLICATION_LOGIN", "GOOGLE_WORKSPACE_APPLICATION_ADMIN"]
  poll_interval = 300
  auth = {
    credential_id = realm_credential.workspace.id
  }
}
