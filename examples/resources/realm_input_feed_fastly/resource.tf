resource "realm_input_feed_fastly" "example" {
  name      = "fastly"
  source_id = realm_source.example.id

  # Basic credential: Fastly user email as the username, API token as the password.
  auth  = { credential_id = realm_credential.fastly.id }
  corp  = "my-company"
  sites = ["production"]
}
