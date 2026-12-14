
-- CAPTIV INTERNSHIP
-- 01_schema_master.sql
-- Master Tables

-- 1. REGIONS
CREATE TABLE regions (
    region_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    region_name VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    CHECK (status IN ('ACTIVE', 'INACTIVE'))
);

-- 2. COUNTRIES
CREATE TABLE countries (
    country_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    country_name VARCHAR(100) NOT NULL UNIQUE,
    country_code CHAR(2) NOT NULL UNIQUE,
    region_id INT NOT NULL,
    FOREIGN KEY (region_id)
        REFERENCES regions(region_id)
);

-- 3. SECTORS
CREATE TABLE sectors (
    sector_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sector_name VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    CHECK (status IN ('ACTIVE', 'INACTIVE'))
);

-- 4. ENGINES
CREATE TABLE engines (
    engine_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    engine_name VARCHAR(100) NOT NULL UNIQUE,
    sector_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    FOREIGN KEY (sector_id)
        REFERENCES sectors(sector_id),
    CHECK (status IN ('ACTIVE', 'INACTIVE'))
);

-- 5. CLIENTS
CREATE TABLE clients (
    client_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_name VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(150) UNIQUE,
    country_id INT NOT NULL,
    sector_id INT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE',
    FOREIGN KEY (country_id)
        REFERENCES countries(country_id),
    FOREIGN KEY (sector_id)
        REFERENCES sectors(sector_id),
    CHECK (status IN ('ACTIVE', 'INACTIVE'))
);
