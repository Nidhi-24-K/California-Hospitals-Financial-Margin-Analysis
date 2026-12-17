--inspect data types
SELECT table_name, ordinal_position, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'raw'
ORDER BY table_name, ordinal_position;

--total count
WITH total_count AS (
	SELECT COUNT(*) AS row_count FROM raw."2025_Q1"
	UNION ALL 
	SELECT COUNT(*) AS row_count FROM raw."2025_Q2"
	UNION ALL
	SELECT COUNT(*) AS row_count FROM raw."2025_Q3"
	UNION ALL
	SELECT COUNT(*) AS row_count FROM raw."2025_Q4"
	UNION ALL
	SELECT COUNT(*) AS row_count FROM raw."2026_Q1"
	UNION ALL 
	SELECT COUNT(*) AS row_count FROM raw."2026_Q2"
)
SELECT SUM(row_count) AS total_counts
FROM total_count;




