# Extension Languages (PL/pgSQL) · Problem task — Aviation — Task 3: Performance of the PL/pgSQL vs SQL function

> Course: SQL
> Date: 2026-11-27

[← Problem task — Aviation (Haversine distance)](../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Wykonaj porównanie wydajności utworzonych powyżej funkcji PL/PgSQL oraz SQL wykonując, w ramach pojedynczego zapytania, obliczenia odległości pomiędzy wszystkimi miastami tzw. iloczyn kartezjański.

### 🇬🇧 Task description (EN)

Compare the performance of the PL/pgSQL and SQL functions created above by calculating, within a single query, the distances between all cities, i.e. the Cartesian product.

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | Cartesian-product queries with `EXPLAIN ANALYZE` for both functions (also ×1000 via `generate_series`) and the measured times |
