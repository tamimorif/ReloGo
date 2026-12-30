-- ============================================================================
-- ReloGo — move persistently bot-blocked official sources to owned manual review
--
-- The daily "Worker — rule monitor" run has exited 1 every day since ~12-25.
-- Six AUTOMATED sources (Nunavut x4, Yukon x2) are answered with a Cloudflare
-- "managed anti-bot challenge" (HTTP 403) on every attempt, including their
-- monitor_url fallbacks. The worker correctly refuses to bypass the challenge,
-- so these rows can never be baselined and keep the run red.
--
-- Same treatment 027 gave the Yukon licence page: assign an explicit, owned
-- manual-review cadence (monitor_url must be NULL for MANUAL). Public
-- official_url values are unchanged. Content hashes are cleared so that any
-- later return to AUTOMATED starts from a fresh baseline.
-- ============================================================================

DO $$
DECLARE
    v_updated INTEGER;
BEGIN
    WITH target_sources (task_key, destination, official_url) AS (
        VALUES
            ('EXCHANGE_DRIVERS_LICENCE', 'NU',
             'https://www.gov.nu.ca/en/service-nunavut/apply-drivers-licence'),
            ('UPDATE_HEALTH_CARD', 'NU',
             'https://www.gov.nu.ca/en/health/applying-health-care'),
            ('REGISTER_VEHICLE', 'NU',
             'https://www.gov.nu.ca/en/service-nunavut/private-vehicle-registration-nunavut'),
            ('REGISTER_CHILDREN_SCHOOL', 'NU',
             'https://www.gov.nu.ca/en/education-and-schools/k-12-school-calendars-map-and-registration'),
            ('UPDATE_HEALTH_CARD', 'YT',
             'https://yukon.ca/en/health-and-wellness/care-services/apply-health-care-card'),
            ('REGISTER_CHILDREN_SCHOOL', 'YT',
             'https://yukon.ca/en/education-and-schools/plan-elementary-and-high-school/register-your-child-school')
    )
    UPDATE public.official_sources AS source
    SET monitor_url = NULL,
        monitoring_mode = 'MANUAL',
        manual_review_owner = 'ReloGo operations',
        manual_review_interval_days = 30,
        last_verified = NULL,
        last_content_hash = NULL,
        last_content_text = NULL
    FROM target_sources AS target
    JOIN public.global_tasks AS task
      ON task.task_key = target.task_key
    JOIN public.corridor_task_rules AS rule
      ON rule.task_id = task.id
     AND rule.origin_province = 'ANY'
     AND rule.dest_province = target.destination
    WHERE source.corridor_rule_id = rule.id
      AND source.official_url = target.official_url;
    GET DIAGNOSTICS v_updated = ROW_COUNT;
    IF v_updated <> 6 THEN
        RAISE EXCEPTION
            '032_manual_monitoring_blocked_sources: expected 6 source rows, updated %',
            v_updated;
    END IF;
END;
$$;
