resource "realm_rule_exception" "session_starts" {
  pipeline_id = realm_pipeline.okta_to_archive.id
  name        = "Keep session starts"
  mode        = "pending"

  conditions = [{
    field      = "eventType"
    comparison = "MATCH_OP_EQ"
    value      = "user.session.start"
  }]
}
