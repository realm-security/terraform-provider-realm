# Realm Security Terraform Provider

Terraform and OpenTofu provider for the [Realm Security](https://realm.security) API.

## Usage

```hcl
terraform {
  required_providers {
    realm = {
      source  = "realm-security/realm"
      version = "~> 0.1.0"
    }
  }
}

provider "realm" {
  # endpoint defaults to https://api.realmsec.us; set it (or REALM_ENDPOINT)
  # only to use a different Realm deployment.
  api_key    = "..." # or REALM_TOKEN
  org_id     = "..." # or REALM_ORGANIZATION_ID
  account_id = "..." # or REALM_ACCOUNT_ID
}
```

See [`docs/`](./docs) or the Terraform Registry for every resource and data source, and [`examples/`](./examples) for sample configurations.

This repository holds the provider's documentation and releases. The source code is not public.
