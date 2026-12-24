USE road_crashes;

DROP TABLE IF EXISTS lga_population;

CREATE TABLE lga_population (
    lga_name VARCHAR(50) PRIMARY KEY,
    population INT
);

INSERT INTO lga_population (lga_name, population) VALUES
('ALPINE', 13236), ('ARARAT', 11732), ('BALLARAT', 122661),
('BANYULE', 132770), ('BASS COAST', 44377), ('BAW BAW', 62784),
('BAYSIDE', 107164), ('BENALLA', 14581), ('BOROONDARA', 178601),
('BRIMBANK', 198181), ('BULOKE', 5887), ('CAMPASPE', 37954),
('CARDINIA', 133472), ('CASEY', 414929), ('CENTRAL GOLDFIELDS', 13753),
('COLAC OTWAY', 22209), ('CORANGAMITE', 15712), ('DAREBIN', 162496),
('EAST GIPPSLAND', 49669), ('FRANKSTON', 145369), ('GANNAWARRA', 10311),
('GLEN EIRA', 163025), ('GLENELG', 19908), ('GOLDEN PLAINS', 26620),
('GREATER BENDIGO', 126568), ('GREATER DANDENONG', 168684), ('GREATER GEELONG', 295052),
('GREATER SHEPPARTON', 69865), ('HEPBURN', 17011), ('HINDMARSH', 5447),
('HOBSONS BAY', 97031), ('HORSHAM', 20252), ('HUME', 278885),
('INDIGO', 17758), ('KINGSTON', 168061), ('KNOX', 163820),
('LATROBE', 79112), ('LODDON', 7718), ('MACEDON RANGES', 54464),
('MANNINGHAM', 132912), ('MANSFIELD', 10979), ('MARIBYRNONG', 94672),
('MAROONDAH', 120247), ('MELBOURNE', 194481), ('MELTON', 231567),
('MERRI-BEK', 189108), ('MILDURA', 57309), ('MITCHELL', 58459),
('MOIRA', 30866), ('MONASH', 211833), ('MOONEE VALLEY', 130501),
('MOORABOOL', 40472), ('MORNINGTON PENINSULA', 172217), ('MOUNT ALEXANDER', 20939),
('MOYNE', 17760), ('MURRINDINDI', 15648), ('NILLUMBIK', 63797),
('NORTHERN GRAMPIANS', 11804), ('PORT PHILLIP', 114434), ('PYRENEES', 7957),
('QUEENSCLIFFE', 3317), ('SOUTHERN GRAMPIANS', 16483), ('SOUTH GIPPSLAND', 31109),
('STONNINGTON', 114789), ('STRATHBOGIE', 11839), ('SURF COAST', 40265),
('SWAN HILL', 20962), ('TOWONG', 6158), ('WANGARATTA', 30089),
('WARRNAMBOOL', 36255), ('WELLINGTON', 46551), ('WEST WIMMERA', 3915),
('WHITEHORSE', 185256), ('WHITTLESEA', 259759), ('WODONGA', 44717),
('WYNDHAM', 347830), ('YARRA', 101356), ('YARRA RANGES', 160906),
('YARRIAMBIACK', 6295);

SELECT c.lga_name, COUNT(*) AS crashes
FROM vw_crash c
LEFT JOIN lga_population p ON c.lga_name = p.lga_name
WHERE p.lga_name IS NULL
GROUP BY c.lga_name
ORDER BY crashes DESC;
INSERT INTO lga_population (lga_name, population) VALUES
('MOUNT HOTHAM', NULL), ('FALLS CREEK', NULL), ('LAKE MOUNTAIN', NULL),
('MOUNT BULLER', NULL), ('MOUNT BAW BAW', NULL), ('MOUNT STIRLING', NULL),
('FRENCH ISLAND', NULL), ('Unknown location', NULL);

CREATE OR REPLACE VIEW vw_crash AS
SELECT
    a.*,
    CASE
        WHEN n.lga_name IS NULL OR TRIM(n.lga_name) = '' THEN 'Unknown location'
        WHEN n.lga_name = 'GEELONG' THEN 'GREATER GEELONG'
        WHEN n.lga_name = 'DANDENONG' THEN 'GREATER DANDENONG'
        WHEN n.lga_name = 'BENDIGO' THEN 'GREATER BENDIGO'
        WHEN n.lga_name = 'SHEPPARTON' THEN 'GREATER SHEPPARTON'
        WHEN n.lga_name = 'MORELAND' THEN 'MERRI-BEK'
        ELSE REPLACE(REPLACE(n.lga_name, '(', ''), ')', '')
    END AS lga_name,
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

SELECT COUNT(*) AS crashes,
       SUM(p.lga_name IS NULL) AS unmatched,
       SUM(c.lga_name = 'Unknown location') AS unknown_location
FROM vw_crash c
LEFT JOIN lga_population p ON c.lga_name = p.lga_name;