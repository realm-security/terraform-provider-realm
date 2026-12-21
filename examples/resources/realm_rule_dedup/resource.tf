resource "realm_rule_dedup" "port_scans" {
  pipeline_id  = realm_pipeline.harness_http_to_splunk.id
  name         = "Deduplicate repeated port scans"
  dedup_fields = ["message.device", "message.source.ip"]
  conditions = [{
    field      = "message.category"
    comparison = "MATCH_OP_EQ"
    value      = "port_scan"
  }]
}
