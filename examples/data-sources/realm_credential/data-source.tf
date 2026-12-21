data "realm_credential" "s3_log_archive_writer" {
  name = "prod-s3-log-archive-writer"
}

resource "realm_output_feed_aws_s3" "archive" {
  name           = "archive-feed"
  destination_id = realm_destination.archive.id
  bucket_name    = "app-logs-archive-bucket"
  region         = "us-east-1"
  credential_id  = data.realm_credential.s3_log_archive_writer.id
}
