-- Extension Languages (PL/pgSQL) · T2/C — Scholarship of one student

CREATE OR REPLACE FUNCTION dziekanat.scholarship(nr_albumu VARCHAR(6), nazwa_kierunku VARCHAR(40)) RETURNS MONEY AS $$
DECLARE
    average_grade NUMERIC(3,2);
    amount NUMERIC(8,2);
BEGIN
    -- $1 and $2 instead of the parameter names, because the names match table columns
    SELECT ROUND(AVG(o.ocena), 2) INTO average_grade
    FROM dziekanat.oceny o INNER JOIN dziekanat.kierunki_studiow ks ON o.id_kierunku_studiow = ks.id_kierunku
    WHERE o.nr_albumu = $1 AND ks.nazwa_kierunku = $2;

    IF average_grade IS NULL THEN
        RAISE NOTICE 'No grades for student % in field of study %', $1, $2;
        RETURN NULL;
    END IF;

    IF average_grade <= 4.00 THEN
        amount := 0;
    ELSIF average_grade < 4.50 THEN
        amount := (average_grade - 4.00) * 100 * 5;          -- 5 PLN for every 0.01 above 4.00
    ELSIF average_grade < 5.00 THEN
        amount := 250 + (average_grade - 4.50) * 100 * 10;   -- 250 PLN + 10 PLN for every 0.01 above 4.50
    ELSE
        amount := 1000;
    END IF;

    RAISE NOTICE 'Student %, field of study %: average %, scholarship % PLN', $1, $2, average_grade, amount;
    RETURN amount::MONEY;
END;
$$ LANGUAGE 'plpgsql';

-- Tests (averages calculated from the UCZELNIA data):
SELECT dziekanat.scholarship('1', 'Informatyka');   -- average 4.29 -> 145 PLN
SELECT dziekanat.scholarship('8', 'Matematyka');    -- average 4.50 -> 250 PLN
SELECT dziekanat.scholarship('19', 'Ekonomia');     -- average 4.53 -> 280 PLN
SELECT dziekanat.scholarship('7', 'Informatyka');   -- average 3.80 -> 0 PLN
SELECT dziekanat.scholarship('1', 'Chemia');        -- no grades -> NULL
