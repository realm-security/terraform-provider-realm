resource "realm_credential" "s3_reader" {
  name        = "s3-reader-keys"
  description = "AWS keys used by app-logs-s3 to read its SQS queue"

  aws_access_key = {
    # Each field accepts either its plain or its write-only form, not both.
    # Plain values (including secrets) are stored in state.
    access_key_id        = "AKIAIOSFODNN7EXAMPLE"
    secret_access_key_wo = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
  }
  # Bump this (e.g. to a timestamp) whenever secret_access_key_wo rotates -
  # write-only values aren't stored in state, so Terraform has no way to
  # detect a changed secret on its own.
  secret_wo_version = "1"
}

resource "realm_source" "logs" {
  name = "app-logs-s3"
}

resource "realm_input_feed_aws_s3" "logs" {
  source_id     = realm_source.logs.id
  name          = "app-logs-s3-feed"
  sqs_queue_url = "https://sqs.us-east-1.amazonaws.com/123456789012/app-logs-notifications"
  credential_id = realm_credential.s3_reader.id
}
