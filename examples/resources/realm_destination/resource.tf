resource "realm_destination" "archive" {
  name             = "app-logs-archive"
  description      = "Archive of app-logs-s3 events"
  destination_type = "DESTINATION_TYPE_ARCHIVE"
}
