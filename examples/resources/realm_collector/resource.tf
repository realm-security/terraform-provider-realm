resource "realm_collector_group" "dc1_network" {
  name = "Production DC1 Network"
}

resource "realm_collector" "example" {
  name               = "prod-dc1-syslog-01"
  description        = "Receives RFC 5424 syslog from firewalls and switches in production DC1."
  collector_group_id = realm_collector_group.dc1_network.id
}
