# Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 2.A: Shortest route (Dijkstra) in PL/pgSQL

> Course: SQL
> Date: 2026-12-04

[← Problem task — Aviation (functions working on database data)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz funkcję wyznaczającą najkrótszą trasę przelotu pomiędzy dwoma lotniskami z wykorzystaniem algorytmu Dijkstry, wypełniając n/w wytyczne:

- przyjmujemy odległość pomiędzy lotniskami jest oliczana z użyciem metryki Haversine;
- wymagamy, że funkcja będzie mieć określone własności np. COST, {IMMUTABLE, STABLE, VOLATILE} etc.;
- wymagamy, że funkcja przyjmuje dwa argumenty wskazujące lotniska pomiędzy którymi planujemy podróż;
- wymagamy, że lokalizacje lotnisk, tj. szerkość i długość geograficzna, będą pobierane z tabel bazy danych;
- wymagamy, że wynik będzie prezentował plan podróży w postaci zbioru wierszy reprezentujących lotnisko wylotu, lotnisko przylotu oraz odległość pomiędzy lotniskami.

« Wskazówka »

Lotniska są wierzchołkami grafu, natomiast krawędzie są odległościami pomiędzy lotniskami.

Funkcję zdefiniuj z wykorzystaniem wyłącznie języka PL/PgSQL, wypełniając n/w uzupełniające wytyczne:

- wymagamy schemat oraz nazwę funkcji w postaci `aviation.dijkstra`:

```sql
/*
	Draft of the PL/pgSQL function 
*/

DROP FUNCTION IF EXISTS aviation.dijkstra(text, text);

CREATE OR REPLACE FUNCTION aviation.dijkstra(from_airport text, to_airport text)
	RETURNS TABLE (
		departure_airport text,
		arrival_airport text,
		distance double precision
	)
	LANGUAGE 'plpgsql'
	COST 100
	IMMUTABLE
	STRICT
	PARALLEL SAFE
AS $$
DECLARE
/*
    Variables and constants declaration
*/
BEGIN
	-- 1st flight
	departure_airport := NULL;
	arrival_airport := NULL;
	distance := NULL;
	RETURN NEXT;

	-- ...

	-- nth flight
	departure_airport := NULL;
	arrival_airport := NULL;
	distance := NULL;
	RETURN NEXT;

	RETURN;
END;
$$;

COMMENT ON FUNCTION aviation.dijkstra(text, text) IS 'Arguments denote origin airport and destination airport (from_airport, to_airport);'
```

- wymagamy, że plan podróży pomiędzy lokalizacjami `from_airport` oraz `to_airport` jest wyznaczany następująco:

```sql
SELECT * FROM aviation.dijkstra('RZE', 'BGY');
```

### 🇬🇧 Task description (EN)

Create a function that finds the shortest flight route between two airports using Dijkstra's algorithm, following the guidelines below:

- the distance between airports is calculated with the Haversine metric;
- the function must have defined properties, e.g. COST, {IMMUTABLE, STABLE, VOLATILE} etc.;
- the function takes two arguments pointing to the airports between which we plan to travel;
- the airport locations, i.e. latitude and longitude, are read from the database tables;
- the result presents the travel plan as a set of rows: departure airport, arrival airport and the distance between them.

Hint: airports are the vertices of the graph, and the edges are the distances between airports.

Define the function using only the PL/pgSQL language, following the additional guidelines:

- the schema and function name must be `aviation.dijkstra` (see the lecturer's draft above);
- the travel plan between `from_airport` and `to_airport` is found with `SELECT * FROM aviation.dijkstra('RZE', 'BGY');`

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | `aviation.dijkstra(text, text)` in PL/pgSQL + test calls |
