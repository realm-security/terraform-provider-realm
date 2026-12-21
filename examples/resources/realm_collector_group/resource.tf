resource "realm_collector_group" "dc1_network" {
  name = "Production DC1 Network"
}

resource "realm_collector_stream" "syslog" {
  collector_id = realm_collector_group.dc1_network.id
  name         = "DC1 network device syslog"
  format       = "SOURCE_FORMAT_SYSLOG"
  syslog_udp = {
    port     = 5514
    protocol = "SYSLOG_PROTOCOL_RFC5424"
  }
}
