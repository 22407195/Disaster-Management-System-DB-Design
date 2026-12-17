-- Tables must be created in this order because of foreign keys

CREATE TABLE Disaster (
    disaster_id    INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name           VARCHAR(100) NOT NULL,
    type           VARCHAR(30) NOT NULL
                   CHECK (type IN ('Earthquake','Flood','Fire','Storm','Other')),
    severity_level INT NOT NULL CHECK (severity_level BETWEEN 1 AND 5),
    start_date     DATE NOT NULL,
    end_date       DATE,
    status         VARCHAR(20) NOT NULL DEFAULT 'Active'
                   CHECK (status IN ('Active','Contained','Resolved'))
);

CREATE TABLE Location (
    location_id         INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    city                VARCHAR(60) NOT NULL,
    district            VARCHAR(60) NOT NULL,
    region              VARCHAR(60),
    population_affected INT NOT NULL DEFAULT 0 CHECK (population_affected >= 0),
    risk_zone           VARCHAR(20) NOT NULL CHECK (risk_zone IN ('High','Medium','Low'))
);

CREATE TABLE Resource (
    resource_id   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    resource_name VARCHAR(100) NOT NULL,
    category      VARCHAR(30) NOT NULL
                  CHECK (category IN ('Food','Water','Medical','Equipment','Clothing')),
    unit          VARCHAR(20) NOT NULL,
    total_stock   INT NOT NULL DEFAULT 0 CHECK (total_stock >= 0)
);

CREATE TABLE Disaster_Location (
    disaster_id        INT NOT NULL REFERENCES Disaster(disaster_id),
    location_id        INT NOT NULL REFERENCES Location(location_id),
    impact_description TEXT,
    reported_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (disaster_id, location_id)
);

CREATE TABLE Shelter (
    shelter_id        INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    location_id       INT NOT NULL REFERENCES Location(location_id),
    shelter_name      VARCHAR(100) NOT NULL,
    address           VARCHAR(200) NOT NULL,
    max_capacity      INT NOT NULL CHECK (max_capacity > 0),
    current_occupancy INT NOT NULL DEFAULT 0 CHECK (current_occupancy >= 0),
    status            VARCHAR(20) NOT NULL DEFAULT 'Open'
                      CHECK (status IN ('Open','Full','Closed'))
);

CREATE TABLE Response_Team (
    team_id           INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    disaster_id       INT REFERENCES Disaster(disaster_id),
    team_name         VARCHAR(100) NOT NULL,
    specialization    VARCHAR(50) NOT NULL
                      CHECK (specialization IN ('Search & Rescue','Medical','Logistics','Firefighting')),
    member_count      INT NOT NULL CHECK (member_count > 0),
    contact_phone     VARCHAR(20) NOT NULL UNIQUE,
    deployment_status VARCHAR(20) NOT NULL DEFAULT 'Standby'
                      CHECK (deployment_status IN ('Standby','Deployed','Returning'))
);

CREATE TABLE Victim (
    victim_id      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shelter_id     INT REFERENCES Shelter(shelter_id),
    first_name     VARCHAR(50) NOT NULL,
    last_name      VARCHAR(50) NOT NULL,
    national_id    VARCHAR(20) NOT NULL UNIQUE,
    date_of_birth  DATE,
    gender         VARCHAR(10),
    medical_status VARCHAR(30) NOT NULL DEFAULT 'Safe'
                   CHECK (medical_status IN ('Safe','Injured','Hospitalized','Missing')),
    check_in_date  DATE
);

CREATE TABLE Resource_Allocation (
    allocation_id      INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    resource_id        INT NOT NULL REFERENCES Resource(resource_id),
    shelter_id         INT REFERENCES Shelter(shelter_id),
    team_id            INT REFERENCES Response_Team(team_id),
    quantity_allocated INT NOT NULL CHECK (quantity_allocated > 0),
    allocation_date    DATE NOT NULL DEFAULT CURRENT_DATE,
    CHECK (shelter_id IS NOT NULL OR team_id IS NOT NULL)
);