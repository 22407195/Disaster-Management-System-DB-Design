-- Changes applied after the initial load (run order: 01, 02, 03, then this file)
UPDATE Disaster
SET name = 'Muğla Drought Crisis'
WHERE disaster_id = 10;

UPDATE Response_Team
SET team_name = 'Muğla Su Tedarik ve Destek Timi'
WHERE team_id = 11;

UPDATE Resource_Allocation
SET team_id = NULL
WHERE allocation_id IN (15, 29);

-- Schema change: population_affected moved from Location to Disaster_Location
ALTER TABLE Disaster_Location
ADD COLUMN population_affected INT;

UPDATE Disaster_Location SET population_affected = 250000 WHERE disaster_id = 1  AND location_id = 1;
UPDATE Disaster_Location SET population_affected = 180000 WHERE disaster_id = 1  AND location_id = 2;
UPDATE Disaster_Location SET population_affected = 95000  WHERE disaster_id = 2  AND location_id = 3;
UPDATE Disaster_Location SET population_affected = 30000  WHERE disaster_id = 3  AND location_id = 4;
UPDATE Disaster_Location SET population_affected = 110000 WHERE disaster_id = 4  AND location_id = 6;
UPDATE Disaster_Location SET population_affected = 67000  WHERE disaster_id = 5  AND location_id = 7;
UPDATE Disaster_Location SET population_affected = 12000  WHERE disaster_id = 6  AND location_id = 4;
UPDATE Disaster_Location SET population_affected = 8500   WHERE disaster_id = 7  AND location_id = 8;
UPDATE Disaster_Location SET population_affected = 15000  WHERE disaster_id = 8  AND location_id = 5;
UPDATE Disaster_Location SET population_affected = 28000  WHERE disaster_id = 9  AND location_id = 9;
UPDATE Disaster_Location SET population_affected = 35000  WHERE disaster_id = 10 AND location_id = 10;

ALTER TABLE Location
DROP COLUMN population_affected;
