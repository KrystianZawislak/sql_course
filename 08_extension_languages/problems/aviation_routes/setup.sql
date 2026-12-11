/* 	
	Model: Aviation
	Version: 2.0.0
	Author: Tomasz Potempa / Department of Computer Science
	Company: University of Applied Sciences in Tarnów
*/

CREATE SCHEMA IF NOT EXISTS aviation;

DROP TABLE IF EXISTS aviation.connection;
DROP TABLE IF EXISTS aviation.airport;
DROP TABLE IF EXISTS aviation.airline;
DROP TABLE IF EXISTS aviation.city;
DROP TABLE IF EXISTS aviation.country;

CREATE TABLE aviation.country (
	country_code character(3) PRIMARY KEY,
	country_name character varying(50) UNIQUE NOT NULL,
	population integer CHECK (population > 0)
);

CREATE TABLE aviation.city (
	city_id integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	city_name character varying(100) NOT NULL,
	location point NOT NULL,
	country_code character(3) NOT NULL
        REFERENCES aviation.country
		MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
        DEFERRABLE INITIALLY DEFERRED
);
COMMENT ON TABLE aviation.city IS 'The table stores additional information enabling the search for airports near the city.';

CREATE TABLE aviation.airport (
	iata_airport_code character(3) PRIMARY KEY,
	icao_airport_code character(4) UNIQUE,
	airport_name character varying(100) NOT NULL,
	location point NOT NULL,
	country_code character(3) NOT NULL
        REFERENCES aviation.country
		MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
        DEFERRABLE INITIALLY DEFERRED
);

CREATE TABLE aviation.airline (
	icao_airline_code character(3) PRIMARY KEY,
	name character varying(100) NOT NULL UNIQUE,
	country_code character(3) NOT NULL
        REFERENCES aviation.country
		MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
        DEFERRABLE INITIALLY DEFERRED
);

CREATE TABLE aviation.connection (
	iata_airport_code_from character(4) NOT NULL
        REFERENCES aviation.airport
		MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
        DEFERRABLE INITIALLY DEFERRED,
	iata_airport_code_to character(4) NOT NULL
        REFERENCES aviation.airport
		MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
        DEFERRABLE INITIALLY DEFERRED,
	icao_airline_code character(3) NOT NULL
        REFERENCES aviation.airline
		MATCH SIMPLE
        ON UPDATE CASCADE
        ON DELETE NO ACTION
        DEFERRABLE INITIALLY DEFERRED,
    CONSTRAINT connection_pkey PRIMARY KEY (iata_airport_code_from, iata_airport_code_to, icao_airline_code)
);
COMMENT ON TABLE aviation.connection IS 'The table stores connections between airports.';

/*
	Coordinates based on https://www.latlong.net/
	Airports and airlines data based on https://openflights.org/
*/

INSERT INTO aviation.country VALUES
	('ARE', 'United Arab Emirates', 11027129),
	('AUS', 'Australia', 27122411),
	('AUT', 'Austria', 9198124),
	('BEL', 'Belgium', 11861621),
	('BGR', 'Bulgaria', 6696049),
	('BIH', 'Bosnia and Herzegovina', 3129771),
	('BRA', 'Brazil', 213153566),
	('CHE', 'Switzerland', 9002763),
	('CAN', 'Canada', 40286245),
	('CHL', 'Chile', 19899743),
	('COL', 'Colombia', 52695952),
	('CZE', 'Czech Republic', 10880000),
	('DEU', 'Germany', 84708010),
	('DNK', 'Denmark', 5989985),
	('ECU', 'Ecuador', 16938986),
	('ESP', 'Spain', 48946035),
	('FIN', 'Finland', 5635560),
	('FRA', 'France', 68534000),
	('GBR', 'Great Britain', 68265209),
	('GRC', 'Greece', 9892022),
	('HRV', 'Croatia', 3836488),
	('NOR', 'Norway', 5550203),
	('HUN', 'Hungary', 9584627),
	('ISL', 'Iceland', 399189),
	('IRL', 'Ireland', 5224884),
	('ITA', 'Italy', 58968499),
	('LIE', 'Liechtenstein', NULL),
	('JPN', 'Japan', 123790000),
	('MKD', 'Macedonia', 1809843),
	('MEX', 'Mexico', 129940228),
	('NLD', 'Netherlands', 18028211),
	('NZL', 'New Zealand', 5267822),
	('POL', 'Poland', 37543000),
	('PRT', 'Portugal', 10639726),
	('SWE', 'Sweden', 10609460),
	('SVK', 'Slovakia', 5422194),
	('SLV', 'Slovenia', 2126324),
	('USA', 'United States', 335893238)
RETURNING *;

INSERT INTO aviation.city VALUES
	(DEFAULT, 'Tarnów', point(50.012100, 20.985842), 'POL'),
	(DEFAULT, 'Kraków', point(50.049683, 19.944544), 'POL'),
	(DEFAULT, 'Katowice', point(50.264893, 19.023781), 'POL'),
	(DEFAULT, 'Rzeszów', point(50.041187, 21.999121), 'POL'),
	(DEFAULT, 'Milano', point(45.464664, 9.188540), 'ITA'),
	(DEFAULT, 'Wien', point(48.208176, 16.373819), 'AUT'),
	(DEFAULT, 'Bratislava', point(48.148598, 17.107748), 'SVK'),
	(DEFAULT, 'London', point(51.507351, -0.127758), 'GBR'),
	(DEFAULT, 'Paris', point(48.856614, 2.352222), 'FRA'),
	(DEFAULT, 'Berlin', point(52.520007, 13.404954), 'DEU'),
	(DEFAULT, 'Madrid', point(40.416775, -3.703790), 'ESP'),
	(DEFAULT, 'Rome', point(41.902784, 12.496366), 'ITA'),
	(DEFAULT, 'Vienna', point(48.208174, 16.373819), 'AUT'),
	(DEFAULT, 'Amsterdam', point(52.367573, 4.904139), 'NLD'),
	(DEFAULT, 'Prague', point(50.075538, 14.437800), 'CZE'),
	(DEFAULT, 'Brussels', point(50.850340, 4.351710), 'BEL'),
	(DEFAULT, 'Warsaw', point(52.229676, 21.012229), 'POL'),
	(DEFAULT, 'Budapest', point(47.497912, 19.040235), 'HUN'),
	(DEFAULT, 'Lisbon', point(38.722252, -9.139337), 'PRT'),
	(DEFAULT, 'Stockholm', point(59.329323, 18.068581), 'SWE'),
	(DEFAULT, 'Dublin', point(53.349805, -6.260310), 'IRL'),
	(DEFAULT, 'Copenhagen', point(55.676097, 12.568337), 'DNK'),
	(DEFAULT, 'Athens', point(37.983810, 23.727539), 'GRC'),
	(DEFAULT, 'Helsinki', point(60.169856, 24.938379), 'FIN'),
	(DEFAULT, 'Oslo', point(59.913869, 10.752245), 'NOR'),
	(DEFAULT, 'Zurich', point(47.376887, 8.541694), 'CHE'),
	(DEFAULT, 'Zagreb', point(45.815011, 15.981919), 'HRV'),
	(DEFAULT, 'Sarajevo', point(43.856259, 18.413076), 'BIH'),
	(DEFAULT, 'Skopje', point(41.997346, 21.427996), 'MKD'),
	(DEFAULT, 'Sofia', point(42.697708, 23.321868), 'BGR'),
	(DEFAULT, 'Tokyo', point(35.689487, 139.691711), 'JPN'),
	(DEFAULT, 'Auckland', point(-36.848461, 174.763336), 'NZL'),
	(DEFAULT, 'Ottawa', point(45.421530, -75.697193), 'CAN'),
	(DEFAULT, 'Rio de Janeiro', point(-22.906847, -43.172897), 'BRA'),
	(DEFAULT, 'Zakopane', point(49.299181, 19.9495621), 'POL'),
	(DEFAULT, 'Santiago', point(-33.448890, -70.669265), 'CHL')
RETURNING *;

INSERT INTO aviation.airline VALUES
	('RYR', 'Ryanair', 'IRL'),
	('EJU', 'EasyJet', 'AUT'),
	('WZZ', 'Wizz Air', 'HUN'),
	('LOT', 'Polskie Linie Lotnicze', 'POL'),	
	('DLH', 'Lufthansa', 'DEU')	
RETURNING *;

INSERT INTO aviation.airport VALUES
	('KRK', 'EPKK', 'Kraków John Paul II International Airport', point(50.071338, 19.799900), 'POL'),
	('KTW', 'EPKT', 'Katowice International Airport', point(50.474300, 19.080000), 'POL'),
	('RZE', 'EPRZ', 'Rzeszów-Jasionka Airport', point(50.110000, 22.018999), 'POL'),
	('MXP', 'LIMC', 'Malpensa International Airport', point(45.630600, 8.728110), 'ITA'),
	('BGY', 'LIME', 'Il Caravaggio International Airport', point(45.673901, 9.704170), 'ITA'),
	('VIE', 'LOWW', 'Vienna International Airport', point(48.110298, 16.569700), 'AUT'),
	('BTS', 'LZIB', 'M. R. Štefánik Airport', point(48.170200, 17.212699), 'SLV'),
	('TAT', 'LZTT', 'Poprad-Tatry Airport', point(49.073600, 20.241100), 'SLV')
RETURNING *;

INSERT INTO aviation.connection VALUES
	('KRK', 'KTW', 'LOT'),
	('KTW', 'KRK', 'LOT'),
	('KRK', 'RZE', 'LOT'),
	('RZE', 'KRK', 'LOT'),
	('KRK', 'VIE', 'LOT'),
	('VIE', 'KRK', 'LOT'),
	('KRK', 'MXP', 'RYR'),
	('MXP', 'KRK', 'RYR'),
	('KRK', 'BTS', 'WZZ'),
	('BTS', 'KRK', 'WZZ'),
	('RZE', 'MXP', 'RYR'),
	('MXP', 'RZE', 'RYR'),
	('VIE', 'BGY', 'EJU'),
	('BGY', 'VIE', 'EJU'),
	('BTS', 'BGY', 'WZZ'),
	('BGY', 'BTS', 'WZZ'),
	('RZE', 'BTS', 'RYR'),
	('BTS', 'RZE', 'RYR'),
	('BTS', 'BGY', 'DLH'),
	('BGY', 'BTS', 'DLH')
RETURNING *;

/* Description of dataset */

SELECT 'Number of AIRLINES' AS description, COUNT(*) AS total
FROM aviation.airline
UNION
SELECT 'Number of AIRPORTS' AS description, COUNT(*) AS total
FROM aviation.airport
UNION
SELECT 'Number of CITIES' AS description, COUNT(*) AS total
FROM aviation.city
UNION
SELECT 'Number of CONNECTIONS' AS description, COUNT(*) AS total
FROM aviation.connection
UNION
SELECT 'Number of COUNTRIES' AS description, COUNT(*) AS total
FROM aviation.country
ORDER BY 1;