resource "realm_source" "logs" {
  name        = "app-logs-s3"
  description = "Application logs ingested from S3"
  format      = "SOURCE_FORMAT_JSON"
}
