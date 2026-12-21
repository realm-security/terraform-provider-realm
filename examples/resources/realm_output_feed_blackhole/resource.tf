resource "realm_output_feed_blackhole" "metrics_only" {
  destination_id = realm_destination.test.id
  name           = "metrics-only-feed"
  description    = "Collects delivery metrics without storing any data"
}
