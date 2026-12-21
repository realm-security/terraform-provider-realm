resource "realm_rule_discard" "health_checks" {
  pipeline_id = realm_pipeline.logs_to_archive.id
  name        = "Discard health checks"
  mode        = "pending"

  conditions = [{
    field      = "eventType"
    comparison = "MATCH_OP_EQ"
    value      = "health_check"
  }]
}
