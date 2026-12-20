{{ config(materialized='view') }}

-- Modeled weekly aggregates; not observed campaign results.
-- Grain: campaign, segment and modeled week.
with paired as (
  select campaign, segment, week,
  sum(case when variant = 'Control' then delivered end) as control_delivered,
  sum(case when variant = 'Test' then delivered end) as test_delivered,
  sum(case when variant = 'Control' then conversions end) as control_conversions,
  sum(case when variant = 'Test' then conversions end) as test_conversions
  from {{ ref('crm_campaign_weekly_synthetic') }}
  group by campaign, segment, week
  ),
rates as (
  select *,
  control_conversions / nullif(control_delivered, 0) as control_rate,
  test_conversions / nullif(test_delivered, 0) as test_rate
  from paired
  )
select *,
(test_rate - control_rate) * 100 as lift_pp,
(test_rate - control_rate) / nullif(control_rate, 0) as relative_lift
from rates
