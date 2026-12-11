-- Extension Languages (PL/pgSQL) · T3/A — SQL function changing a lecturer's salary

CREATE OR REPLACE FUNCTION kadry.change_salary(employee_id INTEGER, amount NUMERIC) RETURNS NUMERIC AS $$
    -- changes the salary only when |amount| <= half of the current salary; returns the new salary,
    -- or NULL when the change is too big (or there is no such employee)
    UPDATE kadry.prowadzacy
    SET placa_zasadnicza = placa_zasadnicza + amount
    WHERE id_prowadzacego = employee_id
      AND abs(amount) <= placa_zasadnicza / 2
    RETURNING placa_zasadnicza;
$$ LANGUAGE SQL;

-- Tests on the lecturer Alina Alinecka
SELECT id_prowadzacego, placa_zasadnicza FROM kadry.prowadzacy WHERE nazwisko = 'Alinecka';
SELECT kadry.change_salary((SELECT id_prowadzacego FROM kadry.prowadzacy WHERE nazwisko = 'Alinecka'), 500);     -- raise: goes through
SELECT kadry.change_salary((SELECT id_prowadzacego FROM kadry.prowadzacy WHERE nazwisko = 'Alinecka'), -100000); -- cut of more than half: NULL, salary unchanged
