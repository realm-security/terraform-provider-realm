resource "realm_output_feed_insightidr" "siem" {
  destination_id = realm_destination.siem.id
  name           = "rapid7-insightidr-feed"
  description    = "Rapid7 InsightIDR custom logs webhook"
  endpoint       = "https://webhook.insightidr.example.com/event_sources/custom/collectors/abc123"
}
