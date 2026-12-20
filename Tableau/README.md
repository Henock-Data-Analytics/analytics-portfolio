# CRM campaign performance | Tableau

A synthetic portfolio demonstration of campaign response across weeks, segments and control/test variants. The modeled data contains no customer records and does not represent observed employer results.

[Explore the dashboard on Tableau Public](https://public.tableau.com/app/profile/henock6969/viz/CRMCampaignPerformance-SyntheticWeeklyDemo/CRMcampaignperformance-synthetic#1)

## Explore
Select a campaign bar to filter the trend and lift views; select it again to reset. The line chart compares weekly conversion rates, the heatmap compares test versus control lift by campaign and segment, and the bars show delivered volume.

## Data and measures
The source contains 360 modeled aggregate rows: five campaigns, three segments, two variants and 12 weeks. Weekly rows were derived deterministically from 30 synthetic templates; they are not independent observations or evidence of causal effects.

Conversion rate is conversions divided by delivered volume; lift is the test rate minus the control rate in percentage points. Summed counts weight the aggregate rates.

The packaged workbook can be opened with a compatible Tableau version. The CSV is provided for inspection and practice; this is not a production pipeline.
