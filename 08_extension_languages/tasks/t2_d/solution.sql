-- Extension Languages (PL/pgSQL) · T2/D — Scholarships of a whole field of study

-- run ../t2_c/solution.sql first (dziekanat.scholarship calculates the amount according to the rules)

CREATE TABLE IF NOT EXISTS dziekanat.stypendia (
    nr_albumu VARCHAR(6) NOT NULL,
    nazwa_kierunku VARCHAR(40) NOT NULL,
    srednia NUMERIC(3,2) NOT NULL,
    stypendium MONEY NOT NULL,
    rok_akademicki VARCHAR(9) NOT NULL,          -- e.g. 2026/2027
    data_przyznania DATE NOT NULL DEFAULT current_date,
    CONSTRAINT stypendia_pk PRIMARY KEY (nr_albumu, nazwa_kierunku, rok_akademicki)
);

CREATE OR REPLACE FUNCTION dziekanat.field_scholarships(nazwa_kierunku VARCHAR(40)) RETURNS SETOF dziekanat.stypendia AS $$
DECLARE
    r RECORD;
    academic_year VARCHAR(9);
BEGIN
    -- the academic year starts on October 1st
    IF EXTRACT(MONTH FROM current_date) >= 10 THEN
        academic_year := EXTRACT(YEAR FROM current_date) || '/' || (EXTRACT(YEAR FROM current_date) + 1);
    ELSE
        academic_year := (EXTRACT(YEAR FROM current_date) - 1) || '/' || EXTRACT(YEAR FROM current_date);
    END IF;

    FOR r IN (SELECT o.nr_albumu, ROUND(AVG(o.ocena), 2) AS average_grade
              FROM dziekanat.oceny o INNER JOIN dziekanat.kierunki_studiow ks ON o.id_kierunku_studiow = ks.id_kierunku
              WHERE ks.nazwa_kierunku = $1
              GROUP BY o.nr_albumu) LOOP
        -- running it again in the same academic year overwrites the entry (UPSERT)
        INSERT INTO dziekanat.stypendia (nr_albumu, nazwa_kierunku, srednia, stypendium, rok_akademicki, data_przyznania)
        VALUES (r.nr_albumu, $1, r.average_grade, dziekanat.scholarship(r.nr_albumu, $1), academic_year, current_date)
        ON CONFLICT ON CONSTRAINT stypendia_pk DO UPDATE
            SET srednia = EXCLUDED.srednia, stypendium = EXCLUDED.stypendium, data_przyznania = EXCLUDED.data_przyznania;
    END LOOP;

    RETURN QUERY
        SELECT * FROM dziekanat.stypendia s
        WHERE s.nazwa_kierunku = $1 AND s.rok_akademicki = academic_year
        ORDER BY s.stypendium DESC;
END;
$$ LANGUAGE 'plpgsql';

-- Test: Matematyka -> 4 students: 8 (4.50, 250 PLN), 13 (4.23, 115 PLN), 6 (3.92, 0 PLN), 3 (3.57, 0 PLN)
SELECT * FROM dziekanat.field_scholarships('Matematyka');
-- permanently saved:
SELECT * FROM dziekanat.stypendia;
