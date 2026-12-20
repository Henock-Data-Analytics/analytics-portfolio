-- Singular test: returns campaign/segment/weeks with invalid pairs or counts.
select campaign, segment, week
from {{ ref('crm_campaign_weekly_synthetic') }}
group by campaign, segment, week
having count(*) <> 2
or sum(case when variant = 'Control' then 1 else 0 end) <> 1
or sum(case when variant = 'Test' then 1 else 0 end) <> 1
or sum(case when sent is null or delivered is null or clicks is null
  or conversions is null or revenue is null then 1 else 0 end) > 0
or sum(case when sent < 0 or delivered < 0 or clicks < 0
  or conversions < 0 or revenue < 0 or delivered > sent
  or clicks > delivered or conversions > clicks then 1 else 0 end) > 0
