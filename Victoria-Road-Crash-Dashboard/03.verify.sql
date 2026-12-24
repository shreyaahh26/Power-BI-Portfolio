USE road_crashes;

SELECT 'accident duplicates' AS check_name, COUNT(*) - COUNT(DISTINCT accident_no) AS problems FROM clean_accident
UNION ALL
SELECT 'node duplicates', COUNT(*) - COUNT(DISTINCT accident_no) FROM clean_node_final
UNION ALL
SELECT 'surface duplicates', COUNT(*) - COUNT(DISTINCT accident_no) FROM clean_surface
UNION ALL
SELECT 'weather duplicates', COUNT(*) - COUNT(DISTINCT accident_no) FROM clean_weather
UNION ALL
SELECT 'person duplicates', COUNT(*) - COUNT(DISTINCT accident_no, person_id) FROM clean_person
UNION ALL
SELECT 'vehicle duplicates', COUNT(*) - COUNT(DISTINCT accident_no, vehicle_id) FROM clean_vehicle
UNION ALL
SELECT 'node orphans', COUNT(*)
FROM clean_node_final n
LEFT JOIN clean_accident a ON n.accident_no = a.accident_no
WHERE a.accident_no IS NULL;

SELECT 'clean_accident' AS tbl, COUNT(*) AS row_count FROM clean_accident
UNION ALL SELECT 'clean_node_final', COUNT(*) FROM clean_node_final
UNION ALL SELECT 'clean_person', COUNT(*) FROM clean_person
UNION ALL SELECT 'clean_vehicle', COUNT(*) FROM clean_vehicle
UNION ALL SELECT 'clean_surface', COUNT(*) FROM clean_surface
UNION ALL SELECT 'clean_weather', COUNT(*) FROM clean_weather;
