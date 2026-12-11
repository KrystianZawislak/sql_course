# Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 1: Airports within a radius of a city

> Course: SQL
> Date: 2026-12-04

[← Problem task — Aviation (functions working on database data)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz funkcję PL/PgSQL, która wyszukuje wszystkie lotniska `iata_airport_code` znajdujące się w określonyn promieniu `radius` od wskazanego miasta `city_name` wypełniając n/w wytyczne:

- wymagamy, że funkcja będzie zwracać zbiór lotnisk wraz z obliczonymi funkcją `aviation.haversine(point, point)` odległościami od wskazanego miasta;
- wymagamy, że wynik będzie zwracany w postaci wierszy (`iata_airport_code`, `distance`);
- wymagamy, że wynik będzie wyznaczany wg n/w porządku:
  - wpierw wyszukiwane są lotniska których odległość jest <= zadanemu promieniowi oraz znajdują się w tym samym kraju co wskazane miasto;
  - jeżeli w/w wyszukiwanie nie zwróci co najmniej 1 lotniska, wyszukiwane są lotniska których odległość jest <= zadanemu promieniowi oraz znajdują się w dowolnym kraju;
  - jeżeli w/w wyszukiwanie nie zwróci co najmniej 1 lotniska, wyszukiwane są lotniska znajdujące się w odległości równej 2-krotności zadanemu promieniowi znajdujące się w tym samym kraju co wskazane miasto;
  - jeżeli w/w wyszukiwanie nie zwróci co najmniej 1 lotniska, wyszukiwane są lotniska znajdujące się w odległości równej 2-krotności zadanemu promieniowi znajdujące się w dowolnym kraju;
  - jeżeli w/w wyszukiwanie nie zwróci co najmniej 1 lotniska, krotność promienia jest zwiększana w postępie geometrycznym 4, 8, 16, 32 po kolei dla wyszukiwania w tym samym kraju oraz dla wyszukiwania w dowolnym kraju, aż zostanie znalezione co najmniej 1 lotnisko.
- być zdefiniowana w schemacie oraz posiadać nazwę w postaci `aviation.find_nearest_airport`:

```sql
/*
	Draft of the PL/pgSQL function 
*/

DROP FUNCTION IF EXISTS aviation.find_nearest_airport(point, integer);

CREATE OR REPLACE FUNCTION aviation.find_nearest_airport(location point, radius integer)
	RETURNS TABLE (
		airport text,
		distance double precision
	)
	LANGUAGE 'plpgsql'
	COST 100
	STABLE
	STRICT
	PARALLEL SAFE
AS $$
DECLARE
	/*
    	Variables and constants declaration
	*/
	r RECORD;
BEGIN

	FOR r IN (SELECT * FROM aviation.airport)
	LOOP
		RAISE INFO 'Calculating...';
		airport := r.iata_airport_code;
		distance := NULL;
		RETURN NEXT;
	END LOOP;	

	RETURN;
END;
$$;

COMMENT ON FUNCTION aviation.find_nearest_airport(point, integer) IS 'Argument radius should be given in km.';
```

- wymagamy, że najbliższe lotniska są wyznaczane następująco:

```sql
-- Airports within a 100 km radius near Tarnów.
SELECT *
FROM aviation.find_nearest_airport('Tarnów', 100);
```

### 🇬🇧 Task description (EN)

Create a PL/pgSQL function that finds all airports `iata_airport_code` within a given radius `radius` of a given city `city_name`, following the guidelines below:

- the function returns a set of airports together with their distances from the given city, calculated with `aviation.haversine(point, point)`;
- the result is returned as rows (`iata_airport_code`, `distance`);
- the result is determined in the following order:
  - first, airports at a distance <= the given radius and in the same country as the given city are searched for;
  - if that search does not return at least 1 airport, airports at a distance <= the given radius in any country are searched for;
  - if that search does not return at least 1 airport, airports within 2 times the given radius in the same country as the given city are searched for;
  - if that search does not return at least 1 airport, airports within 2 times the given radius in any country are searched for;
  - if that search does not return at least 1 airport, the radius multiplier grows geometrically – 4, 8, 16, 32 – each time searching first in the same country and then in any country, until at least 1 airport is found.
- the function is defined in the schema with the name `aviation.find_nearest_airport` (see the lecturer's draft above);
- the nearest airports are found with `SELECT * FROM aviation.find_nearest_airport('Tarnów', 100);`

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | `aviation.find_nearest_airport(text, integer)` in PL/pgSQL + test calls |
