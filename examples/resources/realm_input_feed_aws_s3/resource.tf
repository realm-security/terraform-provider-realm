resource "realm_input_feed_aws_s3" "logs" {
  source_id       = realm_source.logs.id
  name            = "app-logs-s3-feed"
  description     = "S3 input feed for app-logs-s3"
  sqs_queue_url   = "https://sqs.us-east-1.amazonaws.com/123456789012/app-logs-notifications"
  assume_role_arn = "arn:aws:iam::123456789012:role/realm-s3-reader"
  compression     = "COMPRESSION_GZIP"
}
