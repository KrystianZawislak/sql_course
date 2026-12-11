# Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 1.A: Haversine distance in PL/pgSQL

> Course: SQL
> Date: 2026-11-27

[← Problem task — Aviation (Haversine distance)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz funkcję obliczającą odległość pomiędzy dwoma lokalizacjami na globie, wypełniając n/w wytyczne:

- przyjmujemy reprezentację promienia globu wyrażoną w km ze skalą 3 tj. 6371.008 km;
- wymagamy, że funkcja będzie mieć określone własności np. COST, {IMMUTABLE, STABLE, VOLATILE} etc.;
- wymagamy, że lokalizacja na globie będzie reprezentowana z użyciem typu geometrycznego point(x, y);
- wymagamy, że funkcja przyjmuje dwa argumenty wskazujące lokalizacje;
- wymagamy, że wynik będzie wyrażony w km i zwracany/prezentowany ze skalą 2 np. 231.23.
- wymagamy, że odległość będzie obliczana z wykorzystaniem formuły/metryki Haversine

« Wskazówka »

```sql
/*
    Conversion between different location representations:
    - DD = Decimal Degrees
    - RADIANS = Radians
*/
WITH globe AS
    (SELECT city_name,
            location
     FROM aviation.city)
SELECT city_name AS city,
       location,
       location[0] AS latitude_decimal_degree,
       location[1] AS longitude_decimal_degree,
       radians(location[0]) AS latitude_radians_by_function,
       radians(location[1]) AS longitude_radians_by_function,
       location[0]*pi()/180 AS latitude_radians,
       location[1]*pi()/180 AS longitude_radians
FROM globe;
```

Funkcję zdefiniuj z wykorzystaniem wyłącznie języka PL/PgSQL, wypełniając n/w uzupełniające wytyczne:

- wymagamy schemat oraz nazwę funkcji w postaci aviation.haversine:

```sql
/*
    Draft of the Pl/PgSQL function
*/
DROP FUNCTION IF EXISTS aviation.haversine(point, point);

CREATE OR REPLACE FUNCTION aviation.haversine(p point, q point)
    RETURNS double precision
    LANGUAGE 'plpgsql'
    COST 100
    IMMUTABLE PARALLEL SAFE
AS $BODY$
DECLARE
/*
    Variables and constants declaration
*/
BEGIN
    RETURN NULL;
END;
$BODY$;

COMMENT ON FUNCTION aviation.haversine(point, point) IS 'Coordinates of each point are given in the format (latitude, longitude);'
```

- wymagamy, że odległość między lokalizacją p oraz q jest obliczana następująco:

```sql
/*
    latitude : szerokość geograficzna
    longitude : długość geograficzna
*/
SELECT aviation.haversine(point(latitude_p, longitude_p), point(latitude_q, longitude_q));
```

### 🇬🇧 Task description (EN)

Create a function that calculates the distance between two locations on the globe, following the guidelines below:

- the radius of the globe is given in km with scale 3, i.e. 6371.008 km;
- the function must have defined properties, e.g. COST, {IMMUTABLE, STABLE, VOLATILE} etc.;
- a location on the globe is represented with the geometric type point(x, y);
- the function takes two arguments pointing to the locations;
- the result is expressed in km and returned/presented with scale 2, e.g. 231.23;
- the distance is calculated with the Haversine formula/metric.

(Hint: see the conversion query in the Polish part above — `location[0]` is the latitude, `location[1]` the longitude, `radians()` converts degrees to radians.)

Define the function using only the PL/pgSQL language, following the additional guidelines:

- the schema and function name must be `aviation.haversine` (see the lecturer's draft above);
- the distance between locations p and q is calculated as `SELECT aviation.haversine(point(latitude_p, longitude_p), point(latitude_q, longitude_q));`

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | `aviation.haversine(point, point)` in PL/pgSQL + a test call |
