-- DELETE: Remove a victim record that was entered by mistake
DELETE FROM Victim
WHERE national_id = '10000000022';


-- UPDATE 1: Shelter 7 is now full
UPDATE Shelter
SET current_occupancy = 400,
    status = 'Full'
WHERE shelter_id = 7;



-- UPDATE 2: Victim recovered, status changed from Injured to Safe
UPDATE Victim
SET medical_status = 'Safe'
WHERE national_id = '10000000002';



-- UPDATE 3: Standby team is assigned to the Black Sea Flood
UPDATE Response_Team
SET disaster_id = 3,
    deployment_status = 'Deployed'
WHERE contact_phone = '+90-312-555-0109';