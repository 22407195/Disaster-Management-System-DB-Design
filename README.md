# Disaster-Management-System-DB-Design
this repo is a DB design for Disaster Management System for my DB class in the university worked in a group of 5 with in supabase


## Database part (DDL and DML)

Database: PostgreSQL (Supabase)

This section covers table creation (DDL), data insertion, update and delete operations.

### Files
- 01_create_tables.sql : DDL for the 8 tables
- 02_insert_data.sql : INSERT statements for all tables
- 03_update_delete.sql : DELETE and UPDATE examples
- 05_corrections_and_alter.sql : later corrections and schema change (population_affected moved from Location to Disaster_Location)
- screenshots_ddl_dml/ : screenshots of CREATE, INSERT, SELECT, UPDATE and DELETE steps

### Run order
01 -> 02 -> 03 -> 05

### Tables
Disaster, Location, Disaster_Location, Shelter, Response_Team, Victim, Resource, Resource_Allocation

### Notes
- Screenshots 01-08 show the initial schema (Location still has population_affected).
- Screenshots named final_* show the current data after the corrections.
