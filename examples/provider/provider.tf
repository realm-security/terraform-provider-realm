provider "realm" {
  # endpoint, api_key, org_id, and account_id may also be set via the
  # REALM_ENDPOINT, REALM_TOKEN, REALM_ORGANIZATION_ID, and REALM_ACCOUNT_ID
  # environment variables, respectively. org_id and account_id are required;
  # every resource and data source operates in the provider's account. To
  # manage more than one account, configure one provider per account with
  # `alias`.
  # endpoint defaults to Realm's prod-us API if unset - only set it to point
  # at a different deployment.
  org_id     = "org-123"
  account_id = "account-123"
}
