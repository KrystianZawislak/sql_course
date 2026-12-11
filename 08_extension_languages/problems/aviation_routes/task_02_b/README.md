# Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 2.B: Shortest route in plain SQL (search of all routes)

> Course: SQL
> Date: 2026-12-04

[← Problem task — Aviation (functions working on database data)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz funkcję wyznaczającą najkrótszą trasę przelotu pomiędzy dwoma lotniskami z wykorzystaniem algorytmu Dijkstry – wytyczne jak w [zadaniu 2.A](../task_02_a/).

Funkcję zdefiniuj z wykorzystaniem wyłącznie języka zapytań SQL, wypełniając n/w wytyczne:

- wymagamy schemat oraz nazwę funkcji w postaci `aviation.dijkstra_sql`:

```sql
/*
	Draft of the SQL function 
*/

DROP FUNCTION IF EXISTS aviation.dijkstra_sql(text, text);

CREATE OR REPLACE FUNCTION aviation.dijkstra_sql(from_airport text, to_airport text)
	RETURNS TABLE (
		departure_airport text,
		arrival_airport text,
		distance double precision
	)
	LANGUAGE 'sql'
	COST 1
	IMMUTABLE
	STRICT
	PARALLEL SAFE
AS $$
	SELECT NULL AS departure_airport, NULL AS arrival_airport, CAST(NULL AS double precision) AS distance;
$$;

COMMENT ON FUNCTION aviation.dijkstra_sql(text, text) IS 'Arguments denote origin airport and destination airport (from_airport, to_airport).';
```

- wymagamy, że plan podróży pomiędzy lokalizacjami `from_airport` oraz `to_airport` jest wyznaczany następująco::

```sql
SELECT * FROM aviation.dijkstra_sql('RZE', 'BGY');
```

### 🇬🇧 Task description (EN)

Create a function that finds the shortest flight route between two airports using Dijkstra's algorithm – guidelines as in [task 2.A](../task_02_a/).

Define the function using only the SQL query language, following the guidelines below:

- the schema and function name must be `aviation.dijkstra_sql` (see the lecturer's draft above);
- the travel plan between `from_airport` and `to_airport` is found with `SELECT * FROM aviation.dijkstra_sql('RZE', 'BGY');`

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | `aviation.dijkstra_sql(text, text)` in SQL + test calls |
