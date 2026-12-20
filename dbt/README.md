# dbt | Modeled CRM campaign lift

This demonstration uses 360 synthetic weekly aggregates: five campaigns, three segments, Control and Test, across 12 modeled weeks. The weeks are scaled from templates, not independent observations or real campaign results.

The seed is in `seeds/`. `models/weekly_campaign_lift.sql` combines each campaign, segment and week into a Control/Test pair. Conversion rate is conversions divided by delivered; `lift_pp` is the rate difference in percentage points and `relative_lift` is the difference divided by the Control rate. Zero denominators yield null.

`seeds/schema.yml` documents and checks key fields. `tests/campaign_seed_quality.sql` flags missing or duplicate variants, null measures, negative values and inconsistent funnel counts. These checks do not establish causality or statistical significance.

To try it, configure a local dbt Snowflake profile named `crm_campaign_demo` with an appropriate sandbox database, schema, role and warehouse. From this folder run `dbt debug`, `dbt seed`, `dbt run`, then `dbt test`. Seeding and running create objects in the configured schema and can incur warehouse costs. Keep credentials out of the repository.

Status: the project and tests were authored but have not been executed against Snowflake. Validate the result and adjust types or permissions for your environment before use.
