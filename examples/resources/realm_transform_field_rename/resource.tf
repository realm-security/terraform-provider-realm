resource "realm_transform_field_rename" "rename_sensor" {
  pipeline_id = realm_pipeline.harness_http_to_splunk.id
  name        = "Rename device to sensor ID"
  operation   = "replace"
  mappings = [{
    source_field = "message.device"
    target_field = "message.sensor_id"
  }]
}
