resource "realm_source" "zscaler" {
  name   = "Zscaler Internet Access"
  format = "SOURCE_FORMAT_ZSCALER_ZIA_SPLUNK"
}

resource "realm_collector_stream" "zscaler_nss" {
  collector_id = data.realm_collector.example.id
  name         = "Zscaler NSS feeds"
  format       = "SOURCE_FORMAT_ZSCALER_ZIA_SPLUNK"
  source_id    = realm_source.zscaler.id
  base_port    = 30000
}

# Like the UI's NSS Feed Receiving Ports table: e.g. "30001" => "ZIA_WEB".
output "nss_receiving_ports" {
  value = realm_collector_stream.zscaler_nss.port_mappings
}

data "realm_collector" "example" {
  name = "prod-dc1-syslog-01"
}

resource "realm_source" "syslog_logs" {
  name   = "DC1 firewall and switch logs"
  format = "SOURCE_FORMAT_SYSLOG"
}

resource "realm_collector_stream" "syslog_logs" {
  collector_id = data.realm_collector.example.id
  name         = "DC1 network device syslog"
  format       = "SOURCE_FORMAT_SYSLOG"
  source_id    = realm_source.syslog_logs.id

  syslog_tcp = {
    port            = 19514
    protocol        = "SYSLOG_PROTOCOL_RFC5424"
    framing_trailer = "SYSLOG_NON_TRANSPARENT_FRAMING_TRAILER_LF"
  }
}
