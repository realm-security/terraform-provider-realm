# Use a dedicated Realm token credential containing the Stripe API key.
resource "realm_input_feed_stripe" "activity" {
  source_id     = realm_source.stripe.id
  name          = "Stripe activity logs"
  credential_id = realm_credential.stripe_key.id
  page_size     = 50
}
