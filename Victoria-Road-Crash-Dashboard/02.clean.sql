USE road_crashes;

DROP TABLE IF EXISTS clean_accident;
CREATE TABLE clean_accident AS
SELECT
    accident_no,
    CAST(accident_date AS DATE) AS accident_date,
    CAST(accident_time AS TIME) AS accident_time,
    YEAR(CAST(accident_date AS DATE)) AS crash_year,
    CASE WHEN YEAR(CAST(accident_date AS DATE)) <= 2025 THEN 1 ELSE 0 END AS full_year,
    CAST(day_of_week AS UNSIGNED) AS day_of_week,
    day_week_desc,
    accident_type,
    accident_type_desc,
    dca_code,
    dca_desc,
    road_geometry,
    road_geometry_desc,
    NULLIF(node_id, '') AS node_id,
    rma,
    CAST(severity AS UNSIGNED) AS severity,
    CASE severity
        WHEN '1' THEN 'Fatal'
        WHEN '2' THEN 'Serious injury'
        WHEN '3' THEN 'Other injury'
    END AS severity_desc,
    CASE
        WHEN speed_zone IN ('777', '888', '999') THEN NULL
        ELSE CAST(speed_zone AS UNSIGNED)
    END AS speed_limit,
    CASE speed_zone
        WHEN '777' THEN 'Other'
        WHEN '888' THEN 'Off road'
        WHEN '999' THEN 'Unknown'
        ELSE CONCAT(CAST(speed_zone AS UNSIGNED), ' km/h')
    END AS speed_zone_desc,
    CASE light_condition
        WHEN '1' THEN 'Day'
        WHEN '2' THEN 'Dusk or dawn'
        WHEN '3' THEN 'Dark, street lights on'
        WHEN '4' THEN 'Dark, street lights off'
        WHEN '5' THEN 'Dark, no street lights'
        WHEN '6' THEN 'Dark, street lights unknown'
        ELSE 'Unknown'
    END AS light_desc,
    CASE police_attend
        WHEN '1' THEN 'Yes'
        WHEN '2' THEN 'No'
        ELSE 'Unknown'
    END AS police_attend_desc,
    CAST(no_of_vehicles AS UNSIGNED) AS no_of_vehicles,
    CAST(no_persons AS UNSIGNED) AS no_persons,
    CAST(no_persons_killed AS UNSIGNED) AS no_persons_killed,
    CAST(no_persons_inj_2 AS UNSIGNED) AS no_persons_serious_inj,
    CAST(no_persons_inj_3 AS UNSIGNED) AS no_persons_other_inj,
    CAST(no_persons_not_inj AS UNSIGNED) AS no_persons_not_inj
FROM raw_accident
WHERE severity <> '4';

DROP TABLE IF EXISTS clean_node;
CREATE TABLE clean_node AS
SELECT DISTINCT *
FROM raw_node;

DROP TABLE IF EXISTS clean_node_final;
CREATE TABLE clean_node_final AS
WITH ranked AS (
    SELECT n.*,
           ROW_NUMBER() OVER (
               PARTITION BY n.accident_no
               ORDER BY CASE n.deg_urban_name
                   WHEN 'MELBOURNE_CBD' THEN 1
                   WHEN 'MELB_URBAN' THEN 2
                   WHEN 'LARGE_PROVINCIAL_CITIES' THEN 3
                   WHEN 'SMALL_CITIES' THEN 4
                   WHEN 'TOWNS' THEN 5
                   WHEN 'SMALL_TOWNS' THEN 6
                   WHEN 'RURAL_VICTORIA' THEN 7
                   ELSE 8
               END
           ) AS rn
    FROM clean_node n
    JOIN clean_accident a
        ON n.accident_no = a.accident_no
)
SELECT accident_no, node_id, node_type, amg_x, amg_y, lga_name, lga_name_all,
       deg_urban_name, latitude, longitude, postcode_crash
FROM ranked
WHERE rn = 1;

DROP TABLE IF EXISTS clean_person;
CREATE TABLE clean_person AS
SELECT
    p.accident_no,
    p.person_id,
    NULLIF(p.vehicle_id, '') AS vehicle_id,
    CASE p.sex
        WHEN 'F' THEN 'Female'
        WHEN 'M' THEN 'Male'
        ELSE 'Unknown'
    END AS sex,
    p.age_group,
    CASE p.age_group
        WHEN '0-4' THEN 1
        WHEN '5-12' THEN 2
        WHEN '13-15' THEN 3
        WHEN '16-17' THEN 4
        WHEN '18-21' THEN 5
        WHEN '22-25' THEN 6
        WHEN '26-29' THEN 7
        WHEN '30-39' THEN 8
        WHEN '40-49' THEN 9
        WHEN '50-59' THEN 10
        WHEN '60-64' THEN 11
        WHEN '65-69' THEN 12
        WHEN '70+' THEN 13
        ELSE 14
    END AS age_sort,
    CAST(p.inj_level AS UNSIGNED) AS inj_level,
    p.inj_level_desc,
    CAST(p.road_user_type AS UNSIGNED) AS road_user_type,
    CASE
        WHEN p.road_user_type = '9' THEN 'Unknown'
        ELSE p.road_user_type_desc
    END AS road_user_desc,
    p.seating_position,
    p.helmet_belt_worn,
    p.licence_state,
    p.taken_hospital,
    p.ejected_code
FROM raw_person p
JOIN clean_accident a
    ON p.accident_no = a.accident_no;

DROP TABLE IF EXISTS clean_vehicle;
CREATE TABLE clean_vehicle AS
SELECT
    v.*,
    CASE
        WHEN v.vehicle_year_manuf IS NULL
          OR v.vehicle_year_manuf IN ('', '0', '1900', '3001') THEN NULL
        ELSE CAST(v.vehicle_year_manuf AS UNSIGNED)
    END AS vehicle_year,
    CAST(v.vehicle_type AS UNSIGNED) AS vehicle_type_num,
    CASE
        WHEN v.vehicle_type IN ('01', '02', '03', '04', '05') THEN 'Car'
        WHEN v.vehicle_type IN ('10', '11', '12') THEN 'Motorcycle'
        WHEN v.vehicle_type = '13' THEN 'Bicycle'
        WHEN v.vehicle_type IN ('06', '07', '60', '61', '62', '63', '71', '72') THEN 'Truck'
        WHEN v.vehicle_type IN ('08', '09') THEN 'Bus'
        WHEN v.vehicle_type = '21' THEN 'Electric Device'
        WHEN v.vehicle_type IN ('99', '18') THEN 'Unknown'
        ELSE 'Other'
    END AS vehicle_group
FROM raw_vehicle v
JOIN clean_accident a
    ON v.accident_no = a.accident_no;

DROP TABLE IF EXISTS clean_surface;
CREATE TABLE clean_surface AS
WITH ranked AS (
    SELECT s.*,
           ROW_NUMBER() OVER (
               PARTITION BY s.accident_no
               ORDER BY CAST(s.surface_cond_seq AS UNSIGNED)
           ) AS rn
    FROM raw_road_surface_cond s
    JOIN clean_accident a
        ON s.accident_no = a.accident_no
)
SELECT accident_no, surface_cond, surface_cond_desc
FROM ranked
WHERE rn = 1;

DROP TABLE IF EXISTS clean_weather;
CREATE TABLE clean_weather AS
WITH ranked AS (
    SELECT w.*,
           ROW_NUMBER() OVER (
               PARTITION BY w.accident_no
               ORDER BY CAST(w.atmosph_cond_seq AS UNSIGNED)
           ) AS rn
    FROM raw_atmospheric_cond w
    JOIN clean_accident a
        ON w.accident_no = a.accident_no
)
SELECT accident_no, atmosph_cond, atmosph_cond_desc
FROM ranked
WHERE rn = 1;

SELECT 'clean_accident' AS tbl, COUNT(*) AS row_count FROM clean_accident
UNION ALL SELECT 'clean_node_final', COUNT(*) FROM clean_node_final
UNION ALL SELECT 'clean_person', COUNT(*) FROM clean_person
UNION ALL SELECT 'clean_vehicle', COUNT(*) FROM clean_vehicle
UNION ALL SELECT 'clean_surface', COUNT(*) FROM clean_surface
UNION ALL SELECT 'clean_weather', COUNT(*) FROM clean_weather;