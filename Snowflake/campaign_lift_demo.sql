-- Campaign conversion lift | synthetic data only
-- Run in a Snowflake worksheet with an active warehouse. No objects are created.
-- One row is a campaign/segment/variant aggregate; conversions are per delivered message.
WITH sample AS (
  SELECT * FROM VALUES
  ('Spring', 'New', 'Control', 1000, 950, 100, 40, 2000.00),
  ('Spring', 'New', 'Test',    1000, 940, 125, 55, 2750.00),
  ('Spring', 'Loyal', 'Control', 800, 780, 130, 65, 3900.00),
  ('Spring', 'Loyal', 'Test',    800, 770, 145, 80, 4800.00)
  AS v(campaign, segment, variant, sent, delivered, clicks, conversions, revenue)
  ),
rates AS (
  SELECT campaign, segment, variant, sent, delivered, clicks, conversions, revenue,
  clicks / NULLIF(delivered, 0) AS click_rate,
  conversions / NULLIF(delivered, 0) AS conversion_rate,
  revenue / NULLIF(delivered, 0) AS revenue_per_delivered
  FROM sample
  ),
compared AS (
  SELECT *, MAX(IFF(variant = 'Control', conversion_rate, NULL))
  OVER (PARTITION BY campaign, segment) AS control_rate
  FROM rates
  )
SELECT campaign, segment, variant, sent, delivered, clicks, conversions, revenue,
ROUND(100 * click_rate, 2) AS click_rate_pct,
ROUND(100 * conversion_rate, 2) AS conversion_rate_pct,
ROUND(revenue_per_delivered, 2) AS revenue_per_delivered,
ROUND(100 * (conversion_rate - control_rate), 2) AS lift_pp,
ROUND(100 * (conversion_rate / NULLIF(control_rate, 0) - 1), 2) AS relative_lift_pct
FROM compared
ORDER BY campaign, segment, variant;
-- Illustrative rates, not measured business outcomes or statistical significance.
