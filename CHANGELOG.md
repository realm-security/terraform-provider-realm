## 0.1.0 (December 21, 2026)

### Provider

* `org_id` and `account_id` are both required, set either in the provider block or through `REALM_ORGANIZATION_ID` and `REALM_ACCOUNT_ID`. Every resource and data source operates in the provider's account; none has its own `account_id`. Import IDs and import identities leave the account out. To manage more than one account, configure one provider per account with `alias`.
* Updates start from the object Realm currently holds, so fields the provider doesn't manage, including fields added to the API after this provider version, are kept. Refresh warns when Realm returns fields this provider version doesn't recognize.
* Source, destination, and feed updates fail with a stale-version error before writing if the object changed since the plan.

### New resources

* `realm_collector`
* `realm_collector_group`
* `realm_collector_stream`
* `realm_credential` — typed payloads come from the SDK. Every payload field accepts a sensitive state-backed input or a write-only `_wo` alternative. The state-backed form works with older OpenTofu clients.
* `realm_destination`
* `realm_enrichment_dataset_config` — select an enrichment's account-wide Schema Fields.
* `realm_source_enrichment` — select a source's join fields for an enrichment.
* `realm_pipeline`
* `realm_rule_dedup`, `realm_rule_trim`, `realm_rule_top_dns` — action-specific log optimizations on a pipeline.
* `realm_rule_redact` — replace event field values on a pipeline using Privacy Guard.
* `realm_transform_field_rename` — copy or move fields in the destination’s Transforms view.
* Rules accept full UI event queries via `query_json`. Trim supports optional conditions and all four UI operations. Field rename checks overlapping paths at plan time. New Top DNS rules include subdomains by default; existing rules retain their setting when omitted.
* `realm_rule_exception` keeps matching events (PASS); `realm_rule_discard` drops them (DROP). Both support pending and active modes and can be suspended.
* `realm_source`

#### Input feeds

* `realm_input_feed_abnormal`
* `realm_input_feed_akamai`
* `realm_input_feed_aws_s3_poller`
* `realm_input_feed_azure_blob`
* `realm_input_feed_azure_event_hub`
* `realm_input_feed_cisco_duo`
* `realm_input_feed_cloud_http`
* `realm_input_feed_cloud_otlp`
* `realm_input_feed_cloud_syslog`
* `realm_input_feed_cyberark_privilege_cloud`
* `realm_input_feed_fastly`
* `realm_input_feed_gcp_pubsub`
* `realm_input_feed_google_workspace`
* `realm_input_feed_netsuite`
* `realm_input_feed_okta_client`
* `realm_input_feed_proofpoint`
* `realm_input_feed_radware_csms_ddos`
* `realm_input_feed_aws_s3`
* `realm_input_feed_salesforce_events`
* `realm_input_feed_snowflake`
* `realm_input_feed_splunk_hec`
* `realm_input_feed_stripe`
* `realm_input_feed_wiz_api`

#### Output feeds

* `realm_output_feed_azure_blob`
* `realm_output_feed_azure_monitor_dcr`
* `realm_output_feed_bigquery`
* `realm_output_feed_blackhole`
* `realm_output_feed_databricks_zerobus`
* `realm_output_feed_elasticsearch`
* `realm_output_feed_exabeam`
* `realm_output_feed_gcs`
* `realm_output_feed_google_secops`
* `realm_output_feed_http`
* `realm_output_feed_hydrolix`
* `realm_output_feed_insightidr`
* `realm_output_feed_logscale`
* `realm_output_feed_palo_xsiam`
* `realm_output_feed_panther_http`
* `realm_output_feed_aws_s3`
* `realm_output_feed_securonix_http`
* `realm_output_feed_snowflake_streaming`
* `realm_output_feed_splunk_hec`
* `realm_output_feed_sumo_logic`
* `realm_output_feed_syslog`

See the [resource reference](./docs/resources/) for schemas and examples.

### New data sources

* `realm_account`
* `realm_collector`
* `realm_credential` — look up a credential by name or id; returns metadata only, never the secret value.
