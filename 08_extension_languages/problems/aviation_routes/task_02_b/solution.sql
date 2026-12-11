-- Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 2.B: Shortest route in plain SQL (search of all routes)
-- (run ../setup.sql and ../../aviation/task_01_a/solution.sql first — needs aviation.haversine)

-- Plain SQL has no loops or variables, so instead of Dijkstra (another algorithm is allowed):
-- a recursive CTE goes through all routes without repeating airports (visited array, as for the cycles in Factory)
-- and finally picks the route with the smallest total km. Fast for 8 airports; for a large graph it would be too slow.

DROP FUNCTION IF EXISTS aviation.dijkstra_sql(text, text);

CREATE OR REPLACE FUNCTION aviation.dijkstra_sql(from_airport text, to_airport text)
    RETURNS TABLE (
        departure_airport text,
        arrival_airport text,
        distance double precision
    )
    LANGUAGE 'sql'
    COST 1
    STABLE              -- the function reads data from tables
    STRICT
    PARALLEL SAFE
AS $$
    WITH RECURSIVE edge AS (
        -- graph edges: connections with their distance
        SELECT DISTINCT c.iata_airport_code_from::text AS from_code,
               c.iata_airport_code_to::text AS to_code,
               aviation.haversine(a_from.location, a_to.location) AS km
        FROM aviation.connection c
            INNER JOIN aviation.airport a_from ON a_from.iata_airport_code = c.iata_airport_code_from
            INNER JOIN aviation.airport a_to   ON a_to.iata_airport_code   = c.iata_airport_code_to
    ),
    route AS (
        -- start: we are at the departure airport, 0 km
        SELECT ARRAY[from_airport] AS visited,
               ARRAY[]::double precision[] AS legs,
               0::double precision AS total
        UNION ALL
        -- step: fly from the last airport of the route to a neighbour not visited yet
        SELECT r.visited || e.to_code,
               r.legs || e.km,
               r.total + e.km
        FROM route r
            INNER JOIN edge e ON e.from_code = r.visited[array_length(r.visited, 1)]
        WHERE NOT e.to_code = ANY(r.visited)
          AND r.visited[array_length(r.visited, 1)] <> to_airport   -- once at the destination we stop
    ),
    best AS (
        -- the shortest of the routes ending at the destination
        SELECT visited, legs
        FROM route
        WHERE visited[array_length(visited, 1)] = to_airport
        ORDER BY total
        LIMIT 1
    )
    -- split the route into single flights
    SELECT b.visited[s.n], b.visited[s.n + 1], b.legs[s.n]
    FROM best b
        CROSS JOIN generate_series(1, array_length(b.legs, 1)) AS s(n)
    ORDER BY s.n;
$$;

COMMENT ON FUNCTION aviation.dijkstra_sql(text, text) IS 'Arguments denote origin airport and destination airport (from_airport, to_airport).';

-- Tests (same results as aviation.dijkstra)

-- RZE -> BTS 410.69, BTS -> BGY 633.83 (1044.52 km)
SELECT * FROM aviation.dijkstra_sql('RZE', 'BGY');

-- KTW -> KRK 68.01, KRK -> VIE 320.69, VIE -> BGY 587.54 (976.24 km)
SELECT * FROM aviation.dijkstra_sql('KTW', 'BGY');

-- TAT has no connections: empty result
SELECT * FROM aviation.dijkstra_sql('RZE', 'TAT');
