-- 1. Funnel conversion & no-show rate by promotion channel
WITH channel_stats AS (
    SELECT
        c.channel_name,
        COUNT(*) AS registrations,
        SUM(CASE WHEN f.checked_in THEN 1 ELSE 0 END) AS checkins,
        AVG(f.rating_1_to_5::NUMERIC) AS avg_csat
    FROM fact_registrations f
    JOIN dim_channels c ON c.channel_id = f.channel_id
    GROUP BY c.channel_name
)
SELECT
    channel_name,
    registrations,
    checkins,
    ROUND(100.0 * checkins / NULLIF(registrations, 0), 1) AS checkin_rate_pct,
    ROUND(100.0 * (registrations - checkins) / NULLIF(registrations, 0), 1) AS noshow_rate_pct,
    ROUND(avg_csat, 2) AS avg_csat
FROM channel_stats
WHERE registrations >= 5
ORDER BY checkin_rate_pct DESC;

-- 2. Budget utilisation & cost per actual attendee
SELECT
    e.track_name,
    e.budget_inr,
    COALESCE(SUM(s.actual_inr), 0) AS actual_spend_inr,
    ROUND(100.0 * COALESCE(SUM(s.actual_inr), 0) / NULLIF(e.budget_inr, 0), 1) AS utilisation_pct,
    COUNT(CASE WHEN r.checked_in THEN 1 END) AS actual_attendees,
    ROUND(COALESCE(SUM(s.actual_inr), 0) / NULLIF(COUNT(CASE WHEN r.checked_in THEN 1 END), 0), 2) AS cpa_inr
FROM dim_events e
LEFT JOIN fact_spend s ON s.event_id = e.event_id
LEFT JOIN fact_registrations r ON r.event_id = e.event_id
GROUP BY e.event_id, e.track_name, e.budget_inr
ORDER BY utilisation_pct DESC;

-- 3. Late vs. early registration check-in lift
SELECT
    CASE WHEN reg_day_offset <= -5 THEN 'Early (5+ days prior)' ELSE 'Late (<5 days prior)' END AS reg_window,
    COUNT(*) AS regs,
    ROUND(100.0 * AVG(CASE WHEN checked_in THEN 1.0 ELSE 0.0 END), 1) AS checkin_rate_pct
FROM fact_registrations
GROUP BY 1;
