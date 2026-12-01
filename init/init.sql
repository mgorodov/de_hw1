CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE IF NOT EXISTS analytics.population (
    country_code   varchar(3) NOT NULL CHECK (country_code ~ '^[A-Z]{3}$'),
    country_name   text       NOT NULL CHECK (btrim(country_name) <> ''),
    year           smallint   NOT NULL CHECK (year BETWEEN 1000 AND 9999),
    population     bigint     NOT NULL CHECK (population >= 0),
    PRIMARY KEY (country_code, year)
);
