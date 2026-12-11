# Extension Languages (PL/pgSQL) · T2/D — Scholarships of a whole field of study

> Course: SQL
> Date: 2026-11-30

[← Extension Languages (PL/pgSQL)](../../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz w języku PL/pgSQL funkcję obliczającą stypendia naukowe studentów określonego kierunku wg następujących zasad:

- średnia ocen <= 4.00 → stypendium = 0;
- 4.00 < średnia ocen < 4.50 → stypendium = 5 PLN za każdą 0.01 ponad wartość 4.0;
- 4.50 <= średnia ocen < 5.00 → stypendium = 250 PLN + 10 PLN za każdą 0.01 ponad wartość 4.50;
- średnia ocen == 5.00 → stypendium = 1000 PLN.

Funkcja powinna przyjmować jeden argument wejściowy tj. nazwa_kierunku VARCHAR(40). Wynik obliczeń powinnien być z funkcji zwracany a jednocześnie trwale zapisywany w tabeli **dziekanat.stypendia** składającej się z atrybutów Nr albumu, Nazwa kierunku, Średnia, Stypendium, Rok akademicki, Data przyznania.

### 🇬🇧 Task description (EN)

Create a PL/pgSQL function that calculates the merit scholarships of the students of a given field of study according to the same rules as in T2/C.

The function should take one input argument, nazwa_kierunku VARCHAR(40) (field of study name). The result should be returned from the function and at the same time permanently saved in the **dziekanat.stypendia** (scholarships) table with the attributes: Student ID, Field of study, Average, Scholarship, Academic year, Award date.

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | Table `dziekanat.stypendia` + function `dziekanat.field_scholarships(nazwa_kierunku)` (uses `dziekanat.scholarship` from T2/C) |
