resource "realm_output_feed_sumo_logic" "example" {
  name           = "sumo_logic"
  destination_id = realm_destination.example.id
  endpoint       = var.sumo_logic_http_source_url
  format         = "OUTPUT_FEED_FORMAT_JSON"
}
