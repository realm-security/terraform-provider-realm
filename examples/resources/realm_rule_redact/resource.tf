resource "realm_rule_redact" "email" {
  pipeline_id = realm_pipeline.okta_to_archive.id
  name        = "Redact email addresses"
  fields      = ["message.email"]
}
