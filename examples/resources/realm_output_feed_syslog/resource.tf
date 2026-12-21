resource "realm_output_feed_syslog" "example" {
  name           = "TLS syslog receiver"
  destination_id = realm_destination.example.id
  host           = "syslog.example.com"
  port           = 6514
  rfc            = "OUTPUT_FEED_SYSLOG_RFC_RFC5424"
  framing        = "OUTPUT_FEED_SYSLOG_FRAMING_NEWLINE"

  # Omit auth to use the public trust store for the receiver's TLS certificate.
  auth = { credential_id = realm_credential.receiver_ca.id }
}
