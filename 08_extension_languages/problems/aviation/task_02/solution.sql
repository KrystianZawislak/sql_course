-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 2: Tests of both functions
-- (run ../setup.sql, ../task_01_a/solution.sql and ../task_01_b/solution.sql first)
-- Result: both functions return exactly the distances given in the test comments.

-- ===== PL/pgSQL: aviation.haversine =====
/*
    Hints:
    - Distances calculated based on function aviation.haversine(point, point) and validated with https://www.movable-type.co.uk/scripts/latlong.html
    - Distances are calculated not between cities, but between airports located near those cities.
    - Sometimes the city has many near airports e.g. Milano has MXP and BGY.
*/

-- Kraków - Milano
-- KRK -> MXP: 961.05 km (Kraków - Milano)
SELECT aviation.haversine(point(50.071338, 19.799900), point(45.630600, 8.7281100));

-- KRK -> VIE: 320.69 km (Kraków - Vien) + VIE -> BGY: 587.54 km (Vien - Milano) = 908.23 km
SELECT aviation.haversine(point(50.071338, 19.799900), point(48.110298, 16.569700));
SELECT aviation.haversine(point(48.110298, 16.569700), point(45.673901, 9.7041700));

-- Rzeszów - Milano
-- RZE -> MXP: 1107.32 km (Rzeszów - Milano)
SELECT aviation.haversine(point(50.110000, 22.018999), point(45.630600, 8.7281100));

-- RZE -> KRK: 158.36 km (Rzeszów - Kraków) + KRK -> VIE: 320.69 km (Kraków - Vien) + VIE -> BGY: 587.54 km (Vien - Milano) = 1066.59 km
SELECT aviation.haversine(point(50.110000, 22.018999), point(50.071338, 19.799900));
SELECT aviation.haversine(point(50.071338, 19.799900), point(48.110298, 16.569700));
SELECT aviation.haversine(point(48.110298, 16.569700), point(45.673901, 9.7041700));

-- ===== SQL: aviation.haversine_sql (the same calls) =====

-- Kraków - Milano
-- KRK -> MXP: 961.05 km (Kraków - Milano)
SELECT aviation.haversine_sql(point(50.071338, 19.799900), point(45.630600, 8.7281100));

-- KRK -> VIE: 320.69 km (Kraków - Vien) + VIE -> BGY: 587.54 km (Vien - Milano) = 908.23 km
SELECT aviation.haversine_sql(point(50.071338, 19.799900), point(48.110298, 16.569700));
SELECT aviation.haversine_sql(point(48.110298, 16.569700), point(45.673901, 9.7041700));

-- Rzeszów - Milano
-- RZE -> MXP: 1107.32 km (Rzeszów - Milano)
SELECT aviation.haversine_sql(point(50.110000, 22.018999), point(45.630600, 8.7281100));

-- RZE -> KRK: 158.36 km (Rzeszów - Kraków) + KRK -> VIE: 320.69 km (Kraków - Vien) + VIE -> BGY: 587.54 km (Vien - Milano) = 1066.59 km
SELECT aviation.haversine_sql(point(50.110000, 22.018999), point(50.071338, 19.799900));
SELECT aviation.haversine_sql(point(50.071338, 19.799900), point(48.110298, 16.569700));
SELECT aviation.haversine_sql(point(48.110298, 16.569700), point(45.673901, 9.7041700));
