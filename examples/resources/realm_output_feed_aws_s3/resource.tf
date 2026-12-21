resource "realm_output_feed_aws_s3" "archive" {
  destination_id  = realm_destination.archive.id
  name            = "app-logs-archive-feed"
  description     = "S3 output feed for app-logs-archive"
  bucket_name     = "app-logs-archive-bucket"
  region          = "us-east-1"
  format          = "OUTPUT_FEED_FORMAT_JSON"
  compression     = "COMPRESSION_GZIP"
  assume_role_arn = "arn:aws:iam::123456789012:role/realm-s3-writer"
}
