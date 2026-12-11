-- Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 3: Tests of the functions
-- (run ../task_02_a/solution.sql and ../task_02_b/solution.sql first)

-- 1) Test queries from the task: two possible routes RZE -> BGY, each flight calculated separately

-- Route 1: RZE -> BTS -> BGY
SELECT aviation.haversine(point(50.110000, 22.018999), point(48.170200, 17.212699));   -- 410.69
SELECT aviation.haversine(point(48.170200, 17.212699), point(45.673901, 9.704170));    -- 633.83
-- total 1044.52 km

-- Route 2: RZE -> KRK -> VIE -> BGY
SELECT aviation.haversine(point(50.110000, 22.018999), point(50.071338, 19.799900));   -- 158.36
SELECT aviation.haversine(point(50.071338, 19.799900), point(48.110298, 16.569700));   -- 320.69
SELECT aviation.haversine(point(48.110298, 16.569700), point(45.673901, 9.7041700));   -- 587.54
-- total 1066.59 km

-- Route 1 is shorter, so both functions should choose it:
SELECT * FROM aviation.dijkstra('RZE', 'BGY');       -- RZE -> BTS 410.69, BTS -> BGY 633.83
SELECT * FROM aviation.dijkstra_sql('RZE', 'BGY');   -- the same


-- 2) Comparison of the algorithms
--
--   aviation.dijkstra (2.A, PL/pgSQL) - Dijkstra's algorithm:
--     always expands the nearest unvisited airport; visits every airport at most once
--     and stops when it reaches the destination. The number of steps grows roughly with the square of the number
--     of airports (V^2), so it also works for large graphs.
--
--   aviation.dijkstra_sql (2.B, SQL) - search of all routes (brute force, recursive CTE):
--     builds every route without repeating airports and finally picks the shortest. Always correct,
--     but the number of routes grows exponentially with the number of airports - nothing for 8 airports, too slow for thousands.

-- 2a) Do both algorithms give the same route length for every pair of airports?
--     (expected: 0 rows - no pair with different results)
SELECT a.iata_airport_code AS from_airport,
       b.iata_airport_code AS to_airport,
       (SELECT SUM(d.distance) FROM aviation.dijkstra(a.iata_airport_code::text, b.iata_airport_code::text) d)     AS dijkstra_km,
       (SELECT SUM(d.distance) FROM aviation.dijkstra_sql(a.iata_airport_code::text, b.iata_airport_code::text) d) AS all_routes_km
FROM aviation.airport a
    CROSS JOIN aviation.airport b
WHERE a.iata_airport_code <> b.iata_airport_code
  AND (SELECT SUM(d.distance) FROM aviation.dijkstra(a.iata_airport_code::text, b.iata_airport_code::text) d)
      IS DISTINCT FROM
      (SELECT SUM(d.distance) FROM aviation.dijkstra_sql(a.iata_airport_code::text, b.iata_airport_code::text) d);

-- 2b) Time: all pairs of airports (56 routes) with each function
--     (RAISE INFO in haversine floods the Messages tab - that is expected)
EXPLAIN ANALYZE
SELECT *
FROM aviation.airport a
    CROSS JOIN aviation.airport b
    CROSS JOIN LATERAL aviation.dijkstra(a.iata_airport_code::text, b.iata_airport_code::text) d
WHERE a.iata_airport_code <> b.iata_airport_code;

EXPLAIN ANALYZE
SELECT *
FROM aviation.airport a
    CROSS JOIN aviation.airport b
    CROSS JOIN LATERAL aviation.dijkstra_sql(a.iata_airport_code::text, b.iata_airport_code::text) d
WHERE a.iata_airport_code <> b.iata_airport_code;

-- Result: (Execution Time of both queries)
--   dijkstra     (PL/pgSQL, Dijkstra):     ... ms
--   dijkstra_sql (SQL, all routes):        ... ms
