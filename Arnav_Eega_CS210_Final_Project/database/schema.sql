DROP VIEW IF EXISTS analysis;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS investments;
DROP TABLE IF EXISTS agencies;

CREATE TABLE agencies (
    agencyCode INTEGER PRIMARY KEY,
    agencyName TEXT NOT NULL
);

CREATE TABLE investments (
    currentUII TEXT PRIMARY KEY,
    agencyCode INTEGER NOT NULL REFERENCES agencies,
    investmentTitle TEXT,
    typeOfInvestment TEXT
);

CREATE TABLE projects (
    currentUII TEXT NOT NULL REFERENCES investments,
    projectId TEXT NOT NULL,
    projectName TEXT,
    status TEXT,
    plannedCost REAL,
    actualCost REAL,
    plannedStartDate TEXT,
    plannedEndDate TEXT,
    investmentType TEXT,
    softwareProject TEXT,
    incrementalDevelopment TEXT,
    updatedTime TEXT,
    PRIMARY KEY (currentUII, projectId)
);

CREATE INDEX idx_investment_agency
ON investments(agencyCode);

CREATE VIEW analysis AS
SELECT
    p.*,
    a.agencyName,
    i.typeOfInvestment,
    julianday(plannedEndDate) - julianday(plannedStartDate) AS duration,
    CAST(strftime('%Y', plannedStartDate) AS INTEGER) AS start_year,
    100.0 * (actualCost - plannedCost) / plannedCost AS overrun
FROM projects p
JOIN investments i USING (currentUII)
JOIN agencies a USING (agencyCode)
WHERE status IN ('complete', 'completed')
    AND plannedCost > 0
    AND actualCost >= 0
    AND julianday(plannedEndDate) >= julianday(plannedStartDate);