SELECT relname, pg_size_pretty(pg_total_relation_size(relid))
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC
LIMIT 20;

-- Active queries older than 5 seconds
SELECT pid, now() - query_start AS duration, left(query, 80)
FROM pg_stat_activity WHERE state = 'active';

-- Cache hit ratio
SELECT sum(blks_hit) / nullif(sum(blks_hit + blks_read), 0) AS ratio FROM pg_stat_database;
-- rev 12 (2026-12-15): polish notes (check=54ms, ref=51b0)
-- rev 13 (2026-12-17): update formatting (check=159ms, ref=29ef)
-- rev 14 (2026-12-19): adjust edge case (check=79ms, ref=2e9b)
-- rev 15 (2026-12-22): fix setup (check=24ms, ref=29ff)
-- rev 16 (2026-12-24): adjust formatting (check=154ms, ref=0351)
-- limit=402 strict=1
-- limit=132 strict=1
-- limit=374 strict=0
