# Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 1.B: Haversine distance in plain SQL

> Course: SQL
> Date: 2026-11-27

[← Problem task — Aviation (Haversine distance)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

(Wytyczne ogólne jak w [zadaniu 1.A](../task_01_a/README.md).)

Funkcję zdefiniuj z wykorzystaniem wyłącznie języka zapytań SQL, wypełniając n/w wytyczne:

- wymagamy schemat oraz nazwę funkcji w postaci aviation.haversine_sql:

```sql
/*
    Draft of the SQL function
*/
DROP FUNCTION IF EXISTS aviation.haversine_sql(point, point);

CREATE OR REPLACE FUNCTION aviation.haversine_sql(p point, q point)
    RETURNS double precision
    LANGUAGE 'sql'
    COST 1
    IMMUTABLE PARALLEL SAFE
AS $BODY$
    SELECT CAST(NULL AS double precision);
$BODY$;

COMMENT ON FUNCTION aviation.haversine_sql(point, point) IS 'Coordinates of each point are given in the format (latitude, longitude).';
```

- wymagamy, że odległość między lokalizacją p oraz q jest obliczana następująco:

```sql
/*
    latitude : szerokość geograficzna
    longitude : długość geograficzna
*/
SELECT aviation.haversine_sql(point(latitude_p, longitude_p), point(latitude_q, longitude_q));
```

### 🇬🇧 Task description (EN)

(General guidelines as in [task 1.A](../task_01_a/README.md).)

Define the function using only the SQL query language, following the guidelines:

- the schema and function name must be `aviation.haversine_sql` (see the lecturer's draft above);
- the distance between locations p and q is calculated as `SELECT aviation.haversine_sql(point(latitude_p, longitude_p), point(latitude_q, longitude_q));`

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | `aviation.haversine_sql(point, point)` in plain SQL + a test call |
