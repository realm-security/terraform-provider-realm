data "realm_collector" "example" {
  name = "prod-dc1-syslog-01"
}

output "dc1_stream_names_by_id" {
  value = { for stream in data.realm_collector.example.streams : stream.id => stream.name }
}
