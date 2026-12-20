# CRM campaign performance | Power BI

This report is a portfolio demonstration built with synthetic, aggregated campaign data. It does not contain actual customer records or employer results.

## Explore the report
Download [CRM_Campaign_Performance.pbix](CRM_Campaign_Performance.pbix) and open it in Power BI Desktop. On Campaign overview, select Spring or Summer to filter both charts. On Lift analysis, select a table row to cross-filter the cards and chart; select it again to clear the selection.

## Measures
Click rate = clicks / delivered; conversion rate = conversions / delivered. Rates are calculated from sums, so totals are weighted by delivered volume rather than averaged across rows. Conversion lift in percentage points is (Test rate - Control rate) x 100. Relative conversion lift is (Test rate - Control rate) / Control rate.

## Data and limitations
The entered sample has two campaigns, two segments and two variants, with aggregate sent, delivered, click, conversion and revenue values. Delivered totals include both variants. The visuals are descriptive examples, not evidence of statistical significance or business impact. No uncertainty intervals or experiment-design checks are included.
