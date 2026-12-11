-- Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 2.A: Shortest route (Dijkstra) in PL/pgSQL
-- (run ../setup.sql and ../../aviation/task_01_a/solution.sql first — needs aviation.haversine)

-- Graph: vertices = airports (aviation.airport), edges = connections (aviation.connection),
-- edge weight = haversine distance between the airports.
-- Edges come from aviation.connection, not "every airport to every airport": otherwise a direct flight would always be the shortest.

DROP FUNCTION IF EXISTS aviation.dijkstra(text, text);

CREATE OR REPLACE FUNCTION aviation.dijkstra(from_airport text, to_airport text)
    RETURNS TABLE (
        departure_airport text,
        arrival_airport text,
        distance double precision
    )
    LANGUAGE 'plpgsql'
    COST 100
    STABLE              -- the function reads data from tables
    STRICT
    PARALLEL SAFE
AS $$
DECLARE
    nodes    text[];                -- all airports; from here on an airport = its index in this array
    dist     double precision[];    -- dist[i]  = shortest known distance from from_airport to airport i
    prev     integer[];             -- prev[i]  = where we flew to i from (previous airport)
    leg      double precision[];    -- leg[i]   = length of the last flight prev[i] -> i
    visited  boolean[];             -- visited[i] = the distance to i is final
    n        integer;               -- number of airports
    u        integer;               -- airport currently being visited
    i        integer;
    best     double precision;
    target   integer;
    path     integer[];             -- route as airport indexes, from start to destination
    e        RECORD;
BEGIN
    -- do both airports exist
    IF NOT EXISTS (SELECT 1 FROM aviation.airport a WHERE a.iata_airport_code = $1) THEN
        RAISE EXCEPTION 'There is no airport % in aviation.airport', $1;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM aviation.airport a WHERE a.iata_airport_code = $2) THEN
        RAISE EXCEPTION 'There is no airport % in aviation.airport', $2;
    END IF;

    -- setup: at the start everything is infinitely far and unvisited
    SELECT array_agg(a.iata_airport_code::text ORDER BY a.iata_airport_code)
    INTO nodes
    FROM aviation.airport a;

    n       := array_length(nodes, 1);
    dist    := array_fill('Infinity'::double precision, ARRAY[n]);
    prev    := array_fill(NULL::integer, ARRAY[n]);
    leg     := array_fill(NULL::double precision, ARRAY[n]);
    visited := array_fill(FALSE, ARRAY[n]);
    target  := array_position(nodes, $2);

    dist[array_position(nodes, $1)] := 0;   -- 0 km to the start

    LOOP
        -- 1) pick the unvisited airport with the smallest distance
        u := NULL;
        best := 'Infinity';
        FOR i IN 1..n LOOP
            IF NOT visited[i] AND dist[i] < best THEN
                best := dist[i];
                u := i;
            END IF;
        END LOOP;

        EXIT WHEN u IS NULL;      -- the remaining airports are unreachable
        EXIT WHEN u = target;     -- destination reached, its distance is final

        visited[u] := TRUE;

        -- 2) improve the distances to the neighbours of u (flights departing from u)
        FOR e IN
            SELECT DISTINCT c.iata_airport_code_to::text AS code,
                   aviation.haversine(a_from.location, a_to.location) AS km
            FROM aviation.connection c
                INNER JOIN aviation.airport a_from ON a_from.iata_airport_code = c.iata_airport_code_from
                INNER JOIN aviation.airport a_to   ON a_to.iata_airport_code   = c.iata_airport_code_to
            WHERE c.iata_airport_code_from = nodes[u]
        LOOP
            i := array_position(nodes, e.code);
            IF NOT visited[i] AND dist[u] + e.km < dist[i] THEN
                dist[i] := dist[u] + e.km;
                prev[i] := u;
                leg[i]  := e.km;
            END IF;
        END LOOP;
    END LOOP;

    IF dist[target] = 'Infinity' THEN
        RAISE NOTICE 'No route from % to %', $1, $2;
        RETURN;
    END IF;

    -- 3) rebuild the route backwards from the destination via prev[], then return it from the start
    path := ARRAY[target];
    i := target;
    WHILE prev[i] IS NOT NULL LOOP
        i := prev[i];
        path := i || path;
    END LOOP;

    FOR i IN 1..array_length(path, 1) - 1 LOOP
        departure_airport := nodes[path[i]];
        arrival_airport   := nodes[path[i + 1]];
        distance          := leg[path[i + 1]];
        RETURN NEXT;
    END LOOP;

    RETURN;
END;
$$;

COMMENT ON FUNCTION aviation.dijkstra(text, text) IS 'Arguments denote origin airport and destination airport (from_airport, to_airport);';

-- Tests

-- RZE -> BGY: RZE -> BTS 410.69 + BTS -> BGY 633.83 = 1044.52 km (distances from aviation.haversine)
SELECT * FROM aviation.dijkstra('RZE', 'BGY');

-- route total
SELECT SUM(distance) AS total_km FROM aviation.dijkstra('RZE', 'BGY');

-- KTW -> BGY: KTW -> KRK 68.01, KRK -> VIE 320.69, VIE -> BGY 587.54 (976.24 km)
SELECT * FROM aviation.dijkstra('KTW', 'BGY');

-- TAT has no connections: empty result + NOTICE "No route"
SELECT * FROM aviation.dijkstra('RZE', 'TAT');
