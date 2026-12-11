-- Extension Languages (PL/pgSQL) · T2/E — PESEL checksum

-- PESEL checksum: weights 1, 3, 7, 9, 1, 3, 7, 9, 1, 3 for digits 1-10,
-- check digit = (10 - sum mod 10) mod 10 and it must equal the 11th digit.
CREATE OR REPLACE FUNCTION dziekanat.check_pesel(nr_albumu VARCHAR(6)) RETURNS BOOLEAN AS $$
DECLARE
    pesel_number VARCHAR(11);
    weights INTEGER[] := ARRAY[1, 3, 7, 9, 1, 3, 7, 9, 1, 3];
    total INTEGER := 0;
    check_digit INTEGER;
BEGIN
    SELECT s.pesel INTO pesel_number FROM dziekanat.studenci s WHERE s.nr_albumu = $1;

    IF pesel_number IS NULL THEN
        RAISE NOTICE 'No PESEL number for student %', $1;
        RETURN NULL;
    END IF;

    IF pesel_number !~ '^[0-9]{11}$' THEN
        RAISE NOTICE 'PESEL % does not consist of 11 digits', pesel_number;
        RETURN FALSE;
    END IF;

    FOR i IN 1..10 LOOP
        total := total + substring(pesel_number, i, 1)::INTEGER * weights[i];
    END LOOP;

    check_digit := (10 - total % 10) % 10;

    IF check_digit = substring(pesel_number, 11, 1)::INTEGER THEN
        RETURN TRUE;
    END IF;

    RAISE NOTICE 'PESEL % is invalid: the check digit should be %', pesel_number, check_digit;
    RETURN FALSE;
END;
$$ LANGUAGE 'plpgsql';

-- Tests: in the UCZELNIA data only the PESEL numbers of students 2, 13 and 14 are valid
SELECT dziekanat.check_pesel('2');    -- TRUE
SELECT dziekanat.check_pesel('1');    -- FALSE (should end with ...4)
SELECT s.nr_albumu, s.pesel, dziekanat.check_pesel(s.nr_albumu) AS is_valid
FROM dziekanat.studenci s;
