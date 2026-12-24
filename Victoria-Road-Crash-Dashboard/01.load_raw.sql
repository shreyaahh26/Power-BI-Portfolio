Create database road_crashes;
Use road_crashes;
Create Table raw_road_surface_cond(accident_no   varchar(50),
							 surface_cond        varchar(50),
                             surface_cond_desc   varchar(255),
                             surface_cond_seq    varchar(50));
Truncate table raw_road_surface_cond;
LOAD DATA INFILE 'C:/Users/Swaraj/Downloads/road_crashes/road_surface_cond.csv'
INTO Table raw_road_surface_cond
Character set utf8mb4
fields terminated by ',' optionally enclosed by '"' escaped by ''
Lines terminated by '\r\n'
Ignore 1 Lines;
SELECT count(*) from raw_road_surface_cond;
create table raw_atmospheric_cond(
               accident_no         varchar(50),
               atmosph_cond     VarChar(50),
               atmosph_cond_seq       varchar(50),
               atmosph_cond_desc     VarChar(255));
Load data infile 'C:/Users/Swaraj/Downloads/road_crashes/atmospheric_cond.csv'
INTO TABLE raw_atmospheric_cond
character set utf8mb4
fields terminated by ',' optionally enclosed by '"' escaped by ''
lines terminated by '\r\n'
Ignore 1 lines;
select count(*) from raw_atmospheric_cond;
create table raw_accident(
	accident_no         VARCHAR(50),
    accident_date       VARCHAR(50),
    accident_time       VARCHAR(50),
    accident_type       VARCHAR(50),
    accident_type_desc  VARCHAR(255),
    day_of_week         VARCHAR(50),
    day_week_desc       VARCHAR(255),
    dca_code            VARCHAR(50),
    dca_desc            VARCHAR(255),
    light_condition     VARCHAR(50),
    node_id             VARCHAR(50),
    no_of_vehicles      VARCHAR(50),
    no_persons_killed   VARCHAR(50),
    no_persons_inj_2    VARCHAR(50),
    no_persons_inj_3    VARCHAR(50),
    no_persons_not_inj  VARCHAR(50),
    no_persons          VARCHAR(50),
    police_attend       VARCHAR(50),
    road_geometry       VARCHAR(50),
    road_geometry_desc  VARCHAR(255),
    severity            VARCHAR(50),
    speed_zone          VARCHAR(50),
    rma                 VARCHAR(255));
Load data infile 'C:/Users/Swaraj/Downloads/road_crashes/accident.csv'
INTO TABLE raw_accident
character set utf8mb4
fields terminated by ',' optionally enclosed by '"' escaped by ''
lines terminated by '\r\n'
Ignore 1 lines;
select count(*) from raw_accident;
CREATE TABLE raw_person (
    accident_no          VARCHAR(50),
    person_id            VARCHAR(50),
    vehicle_id           VARCHAR(50),
    sex                  VARCHAR(50),
    age_group            VARCHAR(50),
    inj_level            VARCHAR(50),
    inj_level_desc       VARCHAR(255),
    seating_position     VARCHAR(50),
    helmet_belt_worn     VARCHAR(50),
    road_user_type       VARCHAR(50),
    road_user_type_desc  VARCHAR(255),
    licence_state        VARCHAR(50),
    taken_hospital       VARCHAR(50),
    ejected_code         VARCHAR(50)
);

LOAD DATA INFILE 'C:/Users/Swaraj/Downloads/road_crashes/person.csv'
INTO TABLE raw_person
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
SELECT COUNT(*) FROM raw_person;
CREATE TABLE raw_vehicle (
    accident_no             VARCHAR(50),
    vehicle_id              VARCHAR(50),
    vehicle_year_manuf      VARCHAR(50),
    vehicle_dca_code        VARCHAR(50),
    initial_direction       VARCHAR(50),
    road_surface_type       VARCHAR(50),
    road_surface_type_desc  VARCHAR(255),
    reg_state               VARCHAR(50),
    vehicle_body_style      VARCHAR(255),
    vehicle_make            VARCHAR(255),
    vehicle_model           VARCHAR(255),
    vehicle_power           VARCHAR(50),
    vehicle_type            VARCHAR(50),
    vehicle_type_desc       VARCHAR(255),
    vehicle_weight          VARCHAR(50),
    construction_type       VARCHAR(50),
    fuel_type               VARCHAR(50),
    no_of_wheels            VARCHAR(50),
    no_of_cylinders         VARCHAR(50),
    seating_capacity        VARCHAR(50),
    tare_weight             VARCHAR(50),
    total_no_occupants      VARCHAR(50),
    carry_capacity          VARCHAR(50),
    cubic_capacity          VARCHAR(50),
    final_direction         VARCHAR(50),
    driver_intent           VARCHAR(50),
    vehicle_movement        VARCHAR(50),
    trailer_type            VARCHAR(50),
    vehicle_colour_1        VARCHAR(50),
    vehicle_colour_2        VARCHAR(50),
    caught_fire             VARCHAR(50),
    initial_impact          VARCHAR(50),
    lamps                   VARCHAR(50),
    level_of_damage         VARCHAR(50),
    towed_away_flag         VARCHAR(50),
    traffic_control         VARCHAR(50),
    traffic_control_desc    VARCHAR(255)
);

LOAD DATA INFILE 'C:/Users/Swaraj/Downloads/road_crashes/vehicle.csv'
INTO TABLE raw_vehicle
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM raw_vehicle;
CREATE TABLE raw_node (
    accident_no      VARCHAR(50),
    node_id          VARCHAR(50),
    node_type        VARCHAR(50),
    amg_x            VARCHAR(50),
    amg_y            VARCHAR(50),
    lga_name         VARCHAR(255),
    lga_name_all     VARCHAR(255),
    deg_urban_name   VARCHAR(255),
    latitude         VARCHAR(50),
    longitude        VARCHAR(50),
    postcode_crash   VARCHAR(50)
);

LOAD DATA INFILE 'C:/Users/Swaraj/Downloads/road_crashes/node.csv'
INTO TABLE raw_node
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

SELECT COUNT(*) FROM raw_node;
SELECT 'road_surface' AS tbl, COUNT(*) AS row_count FROM raw_road_surface_cond
UNION ALL SELECT 'atmospheric', COUNT(*) FROM raw_atmospheric_cond
UNION ALL SELECT 'accident', COUNT(*) FROM raw_accident
UNION ALL SELECT 'person', COUNT(*) FROM raw_person;
SELECT COUNT(*) - COUNT(DISTINCT accident_no, person_id) AS duplicates
FROM raw_person;
SELECT 'road_surface' AS tbl, COUNT(*) AS row_count FROM raw_road_surface_cond
UNION ALL SELECT 'atmospheric', COUNT(*) FROM raw_atmospheric_cond
UNION ALL SELECT 'accident', COUNT(*) FROM raw_accident
UNION ALL SELECT 'person', COUNT(*) FROM raw_person
UNION ALL SELECT 'vehicle', COUNT(*) FROM raw_vehicle
UNION ALL SELECT 'node', COUNT(*) FROM raw_node;