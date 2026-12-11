-- Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 3: Performance of the PL/pgSQL vs SQL function
-- (run ../setup.sql, ../task_01_a/solution.sql and ../task_01_b/solution.sql first)

-- Distances between all pairs of cities (Cartesian product), PL/pgSQL function
EXPLAIN ANALYZE
SELECT c1.city_name, c2.city_name, aviation.haversine(c1.location, c2.location) AS distance_km
FROM aviation.city c1 CROSS JOIN aviation.city c2;

-- The same query, SQL function
EXPLAIN ANALYZE
SELECT c1.city_name, c2.city_name, aviation.haversine_sql(c1.location, c2.location) AS distance_km
FROM aviation.city c1 CROSS JOIN aviation.city c2;

-- Result: 36 cities -> 1296 pairs, both approx. 1.7-1.8 ms, the difference is not measurable (noise).

-- The same product repeated 1000 times (generate_series) to make the difference visible: 1 296 000 function calls
EXPLAIN ANALYZE
SELECT aviation.haversine(c1.location, c2.location)
FROM aviation.city c1 CROSS JOIN aviation.city c2 CROSS JOIN generate_series(1, 1000);

EXPLAIN ANALYZE
SELECT aviation.haversine_sql(c1.location, c2.location)
FROM aviation.city c1 CROSS JOIN aviation.city c2 CROSS JOIN generate_series(1, 1000);

-- Result:
--   PL/pgSQL (haversine):     Execution Time approx. 2892 ms
--   SQL      (haversine_sql): Execution Time approx. 1619 ms
-- The SQL function is approx. 1.8 times faster: a simple SQL function (IMMUTABLE, one SELECT) is inlined
-- into the query, while the PL/pgSQL function is called separately for every row by the interpreter.
-- The estimated plan cost also differs (approx. 20.6 M vs 5.3 M) because of COST 100 vs COST 1 in the function
-- definitions - it is only a hint for the planner and does not change the speed by itself.
