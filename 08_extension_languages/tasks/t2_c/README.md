# Extension Languages (PL/pgSQL) · T2/C — Scholarship of one student

> Course: SQL
> Date: 2026-11-30

[← Extension Languages (PL/pgSQL)](../../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz w języku PL/pgSQL funkcję obliczającą stypendium naukowe studenta określonego kierunku wg następujących zasad:

- średnia ocen <= 4.00 → stypendium = 0;
- 4.00 < średnia ocen < 4.50 → stypendium = 5 PLN za każdą 0.01 ponad wartość 4.0;
- 4.50 <= średnia ocen < 5.00 → stypendium = 250 PLN + 10 PLN za każdą 0.01 ponad wartość 4.50;
- średnia ocen == 5.00 → stypendium = 1000 PLN.

Funkcja powinna przyjmować dwa argumenty wejściowe tj. nr_albumu VARCHAR(6) oraz nazwa_kierunku VARCHAR(40) oraz winna zwracać rezultat w postaci wartości MONEY.

### 🇬🇧 Task description (EN)

Create a PL/pgSQL function that calculates the merit scholarship of a student of a given field of study according to the rules:

- grade average <= 4.00 → scholarship = 0;
- 4.00 < grade average < 4.50 → scholarship = 5 PLN for every 0.01 above 4.0;
- 4.50 <= grade average < 5.00 → scholarship = 250 PLN + 10 PLN for every 0.01 above 4.50;
- grade average == 5.00 → scholarship = 1000 PLN.

The function should take two input arguments, nr_albumu VARCHAR(6) (student ID) and nazwa_kierunku VARCHAR(40) (field of study name), and return the result as a MONEY value.

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | Function `dziekanat.scholarship(nr_albumu, nazwa_kierunku)` returning MONEY |
