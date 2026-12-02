USE gtm_analytics;

-- Four small, flat views for the Live View page. Each one is already joined and
-- limited, so Power BI needs no relationships and every refresh stays fast.

-- 1) One row with the headline numbers for the cards
CREATE OR REPLACE VIEW vw_live_summary AS
SELECT
  (SELECT COUNT(*) FROM fact_leads)                                   AS total_leads,
  (SELECT COUNT(*) FROM fact_opportunities)                           AS opportunities,
  (SELECT COALESCE(SUM(amount), 0) FROM fact_opportunities
     WHERE current_stage IN ('Qualified','Discovery','Proposal','Negotiation')) AS open_pipeline,
  (SELECT MAX(created_at) FROM fact_leads)                            AS last_lead_time;

-- 2) Newest leads
CREATE OR REPLACE VIEW vw_live_recent_leads AS
SELECT l.lead_id, l.created_at, l.contact_name, ch.channel_name, l.status
FROM fact_leads l
JOIN dim_channel ch ON ch.channel_id = l.channel_id
ORDER BY l.lead_id DESC
LIMIT 15;

-- 3) Newest deal stage changes
CREATE OR REPLACE VIEW vw_live_recent_stage_changes AS
SELECT h.history_id, h.entered_at, h.stage, h.opp_id, a.account_name
FROM fact_stage_history h
JOIN fact_opportunities o ON o.opp_id = h.opp_id
JOIN dim_account a        ON a.account_id = o.account_id
ORDER BY h.history_id DESC
LIMIT 15;

-- 4) Leads per channel in the last 24 hours
CREATE OR REPLACE VIEW vw_live_leads_by_channel_24h AS
SELECT ch.channel_name, COUNT(*) AS leads_last_24h
FROM fact_leads l
JOIN dim_channel ch ON ch.channel_id = l.channel_id
WHERE l.created_at >= NOW() - INTERVAL 1 DAY
GROUP BY ch.channel_name;
