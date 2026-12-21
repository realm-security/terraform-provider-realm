resource "realm_input_feed_aws_s3_poller" "example" {
  name              = "aws s3 poller"
  source_id         = realm_source.aws_s3_poller.id
  credential_id     = realm_credential.aws_s3_poller.id
  region            = "us-east-1"
  bucket_name       = "umbrella-audit-logs"
  poll_interval_sec = 300
}
