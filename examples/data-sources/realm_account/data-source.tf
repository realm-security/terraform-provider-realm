# Looks up the account configured on the provider.
data "realm_account" "current" {}

output "account_region" {
  value = data.realm_account.current.region
}
