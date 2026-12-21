resource "realm_rule_trim" "shorten_message" {
  pipeline_id      = realm_pipeline.harness_http_to_splunk.id
  name             = "Keep the first 120 characters"
  fields           = ["message.msg"]
  keep_first_chars = 120

  # Only shorten messages from high-scoring events. Omit the query to trim all.
  query_json = jsonencode({
    field = {
      field       = "message.threat_score"
      numberMatch = { op = "OP_GTE", values = [80] }
    }
  })
}
