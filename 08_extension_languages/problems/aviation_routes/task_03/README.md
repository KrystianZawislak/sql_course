# Extension Languages (PL/pgSQL) · Problem task — Aviation (functions working on database data) — Task 3: Tests of the functions

> Course: SQL
> Date: 2026-12-04

[← Problem task — Aviation (functions working on database data)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Wykonaj testy utworzonych funkcji:

```sql
/*
	Hints:
	- There might exist different routes between airports.
*/

-- Rzeszów (RZE) - Milano (BGY)

-- Route 1
-- RZE -> BTS: 410.39 km (Rzeszów - Bratislava) + BTS -> BGY: 633.83 km (Bratislava - Milano) = 1044.22 km
SELECT aviation.haversine(point(50.110000, 22.018999), point(48.170200, 17.212699));
SELECT aviation.haversine(point(48.170200, 17.212699), point(45.673901, 9.704170));

-- Route 2
-- RZE -> KRK: 158.36 km (Rzeszów - Kraków) + KRK -> VIE: 320.69 km (Kraków - Vien) + VIE -> BGY: 587.54 km (Vien - Milano) = 1066.59 km
SELECT aviation.haversine(point(50.110000, 22.018999), point(50.071338, 19.799900));
SELECT aviation.haversine(point(50.071338, 19.799900), point(48.110298, 16.569700));
SELECT aviation.haversine(point(48.110298, 16.569700), point(45.673901, 9.7041700));
```

### 🇬🇧 Task description (EN)

Test the created functions (see the lecturer's test queries above: two possible routes from Rzeszów (RZE) to Milano (BGY), each leg calculated with `aviation.haversine`).

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | Lecturer's tests, both functions on RZE → BGY, and a comparison of the two algorithms |
