resource "realm_input_feed_cloud_syslog" "example" {
  name       = "cloud syslog"
  source_id  = realm_source.cloud_syslog.id
  tls_issuer = "public"
}
