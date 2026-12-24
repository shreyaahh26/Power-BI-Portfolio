use road_crashes;
show tables;
DESCRIBE raw_vehicle;
select accident_no, vehicle_id, count(*) as times
from raw_vehicle
group by accident_no, vehicle_id
having count(*) >1
limit 5;
select count(*) as orphan_cars
from raw_vehicle v
left join raw_accident a
     on v.accident_no = a.accident_no
where a.accident_no is null;
SELECT COUNT(*) AS orphan_people
FROM raw_person p
LEFT JOIN raw_accident a
  ON p.accident_no = a.accident_no
WHERE a.accident_no IS NULL;
SELECT COUNT(*) AS orphan_nodes
FROM raw_node n
LEFT JOIN raw_accident a
  ON n.accident_no = a.accident_no
WHERE a.accident_no IS NULL;
SELECT COUNT(*) AS orphan_surface
FROM raw_road_surface_cond r
LEFT JOIN raw_accident a
  ON r.accident_no = a.accident_no
WHERE a.accident_no IS NULL;
SELECT COUNT(*) AS orphan_atmos
FROM raw_atmospheric_cond w
LEFT JOIN raw_accident a
  ON w.accident_no = a.accident_no
WHERE a.accident_no IS NULL;
DESCRIBE raw_accident;
SELECT COUNT(*) AS blank_dates
FROM raw_accident
WHERE accident_date IS NULL
   OR accident_date = '';
SELECT COUNT(*) AS blank_severity
FROM raw_accident
WHERE severity IS NULL
   OR severity = '';
SELECT severity, COUNT(*) AS crashes
FROM raw_accident
GROUP BY severity
ORDER BY severity;
SELECT speed_zone, COUNT(*) AS crashes
FROM raw_accident
GROUP BY speed_zone
ORDER BY speed_zone;
SELECT light_condition, COUNT(*) AS crashes 
FROM raw_accident 
GROUP BY light_condition 
ORDER BY light_condition;
SELECT day_week_desc, COUNT(*) AS crashes 
FROM raw_accident 
GROUP BY day_week_desc 
ORDER BY day_week_desc;
SELECT police_attend, COUNT(*) AS crashes 
FROM raw_accident 
GROUP BY police_attend 
ORDER BY police_attend;
SELECT
  SUM(accident_time IS NULL OR accident_time = '') AS blank_time,
  SUM(node_id IS NULL OR node_id = '') AS blank_node
FROM raw_accident;
SELECT COUNT(*) AS mismatches
FROM raw_accident
WHERE no_persons <> no_persons_killed + no_persons_inj_2 + no_persons_inj_3 + no_persons_not_inj;
SELECT
  SUM(a.node_id IS NULL OR a.node_id = '') AS blank_id,
  SUM(a.node_id <> '') AS has_id
FROM raw_accident a
LEFT JOIN raw_node n
  ON a.accident_no = n.accident_no
WHERE n.accident_no IS NULL;
DESCRIBE raw_person;
SELECT sex, COUNT(*) AS people FROM raw_person GROUP BY sex ORDER BY sex;
SELECT age_group, COUNT(*) AS people FROM raw_person GROUP BY age_group ORDER BY age_group;
SELECT inj_level, inj_level_desc, COUNT(*) AS people FROM raw_person GROUP BY inj_level, inj_level_desc ORDER BY inj_level;
SELECT road_user_type, road_user_type_desc, COUNT(*) AS people FROM raw_person GROUP BY road_user_type, road_user_type_desc ORDER BY road_user_type;
SELECT vehicle_type, vehicle_type_desc, COUNT(*) AS vehicles FROM raw_vehicle GROUP BY vehicle_type, vehicle_type_desc ORDER BY vehicle_type;
SELECT vehicle_year_manuf, COUNT(*) AS vehicles FROM raw_vehicle GROUP BY vehicle_year_manuf ORDER BY vehicle_year_manuf;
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
