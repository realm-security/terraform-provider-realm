# Select the fields IpInfo Lite returns for this account.
resource "realm_enrichment_dataset_config" "ipinfo" {
  slug          = "ipinfo-lite"
  schema_fields = ["country_code", "as_domain"]
}
