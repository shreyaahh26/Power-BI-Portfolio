USE road_crashes;

CREATE OR REPLACE VIEW vw_crash AS
SELECT
    a.*,
    COALESCE(n.lga_name, 'Unknown location') AS lga_name,
    COALESCE(n.deg_urban_name, 'Unknown location') AS urban_area,
    n.latitude,
    n.longitude,
    n.postcode_crash,
    COALESCE(s.surface_cond_desc, 'Unknown') AS surface_desc,
    COALESCE(w.atmosph_cond_desc, 'Unknown') AS weather_desc
FROM clean_accident a
LEFT JOIN clean_node_final n ON a.accident_no = n.accident_no
LEFT JOIN clean_surface s ON a.accident_no = s.accident_no
LEFT JOIN clean_weather w ON a.accident_no = w.accident_no;

CREATE OR REPLACE VIEW vw_person AS
SELECT
    accident_no,
    person_id,
    vehicle_id,
    sex,
    age_group,
    age_sort,
    inj_level,
    inj_level_desc,
    road_user_type,
    road_user_desc,
    helmet_belt_worn,
    taken_hospital
FROM clean_person;

CREATE OR REPLACE VIEW vw_vehicle AS
SELECT
    v.accident_no,
    v.vehicle_id,
    v.vehicle_type_num,
    v.vehicle_type_desc,
    v.vehicle_group,
    v.vehicle_year,
	CAST(a.crash_year AS SIGNED) - CAST(v.vehicle_year AS SIGNED) AS vehicle_age,
    v.vehicle_body_style,
    v.reg_state
FROM clean_vehicle v
JOIN clean_accident a ON v.accident_no = a.accident_no;

SELECT 'vw_crash' AS view_name, COUNT(*) AS row_count FROM vw_crash
UNION ALL SELECT 'vw_person', COUNT(*) FROM vw_person
UNION ALL SELECT 'vw_vehicle', COUNT(*) FROM vw_vehicle;
SELECT lga_name, COUNT(*) AS crashes
FROM vw_crash
WHERE lga_name LIKE '%LATROBE%' OR lga_name = 'Unknown location'
GROUP BY lga_name;

SELECT MIN(vehicle_age) AS youngest, MAX(vehicle_age) AS oldest,
       SUM(vehicle_age < 0) AS negative_ages
FROM vw_vehicle;