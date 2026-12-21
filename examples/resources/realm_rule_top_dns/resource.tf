resource "realm_rule_top_dns" "common_domains" {
  pipeline_id        = realm_pipeline.fortigate_to_splunk.id
  name               = "Discard common DNS traffic"
  include_subdomains = true
}
