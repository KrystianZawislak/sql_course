# Extension Languages (PL/pgSQL) · T3/A — SQL function changing a lecturer's salary

> Course: SQL
> Date: 2026-11-30

[← Extension Languages (PL/pgSQL)](../../README.md)

## Task

### 🇵🇱 Treść zadania (PL)

Utwórz funkcję SQL zmieniającą płacę zasadniczą prowadzącego przy założeniu, że jednorazowa zmiana nie może przekroczyć połowy aktualnego wynagrodzenia. Wynagrodzenie prowadzącego jest zapisane w polu **placa_zasadnicza** tabeli **kadry.prowadzacy**. Argumentami funkcji powinny być id_pracownika oraz kwotę podwyżki/obniżki płacy zasadniczej.

### 🇬🇧 Task description (EN)

Create an SQL function that changes a lecturer's base salary, assuming that a single change cannot exceed half of the current salary. The lecturer's salary is stored in the **placa_zasadnicza** field of the **kadry.prowadzacy** table. The function's arguments should be the employee ID and the amount of the raise/cut of the base salary.

## Files

| File           | Description |
| -------------- | ----------- |
| `solution.sql` | SQL function `kadry.change_salary(employee_id, amount)` — updates only when |amount| <= half of the salary |
