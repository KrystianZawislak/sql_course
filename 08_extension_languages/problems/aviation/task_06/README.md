# Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 6: The two most distant locations

> Course: SQL
> Date: 2026-11-30

[← Problem task — Aviation (Haversine distance)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz funkcję SQL wyszukującą dwa najbardziej odległe od siebie lokalizacje spośród zbioru. Argumentem funkcji powinien być zbiór lokalizacji w formie tabeli składajającej się z dwóch kolumn tj. location_id, location:

- **location_id** tj. unikatowy identyfikator lokalizacji powinien być typu integer oraz powinien umożliwiać określenie powiązanego z lokalizacją miasta albo lotniska;
- **location** tj. lokalizacja powinna być przekazywana w formacie DD (Decimal Degree) jako typ geometryczny point(latitude, longitude).

### 🇬🇧 Task description (EN)

Create an SQL function that finds the two locations most distant from each other in a set. The function's argument should be the set of locations as a table with two columns, location_id and location:

- **location_id**, a unique location identifier of type integer that makes it possible to find the city or airport the location belongs to;
- **location**, the location passed in DD (Decimal Degree) format as the geometric type point(latitude, longitude).

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | Type `aviation.location_item` + SQL function `aviation.most_distant(aviation.location_item[])` |
