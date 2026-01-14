USE GeneTrack_DB;

START TRANSACTION;

-- -----------------------------------------------------
-- 1) Core users & accounts
-- -----------------------------------------------------
INSERT INTO `User` (session_data, access_level) VALUES
('session-alice', 'Admin'),
('session-bob',   'Researcher'),
('session-guest', 'Guest');

-- Registered users must match User.user_id (1..3)
INSERT INTO `Registered_User`
(user_id, email, password_hash, first_name, last_name, registration_date, last_login, is_active) VALUES
(1, 'alice@example.com', 'hash_alice', 'Alice', 'Johnson', '2024-01-10', '2025-10-05 09:00:00', 1),
(2, 'bob@example.com',   'hash_bob',   'Bob',   'Smith',   '2024-03-15', '2025-10-04 18:30:00', 1),
(3, 'guest@example.com', 'hash_guest', 'Guest', 'User',    '2025-01-01', NULL,                     0);

INSERT INTO `Account` (user_id, is_validated, created_at) VALUES
(1, 1, '2024-01-10 10:00:00'),
(2, 1, '2024-03-15 11:00:00'),
(3, 0, '2025-01-01 08:00:00');

-- Roles, permissions, and user-role assignments
INSERT INTO `Role` (role_name, role_type) VALUES
('Administrator', 'System'),
('Researcher',    'User'),
('Guest',         'Public');

INSERT INTO `Permission` (role_id, permission_name, permision_description) VALUES
(1, 'MANAGE_USERS',    'Create, update, delete users'),
(1, 'VIEW_ALL_DATA',   'Access to all records'),
(2, 'EDIT_RESEARCH',   'Create and edit research logs and notes'),
(2, 'ATTACH_DOCUMENT', 'Upload and link documents'),
(3, 'VIEW_PUBLIC',     'View public data only');

INSERT INTO `UserRole` (user_id, role_id, assigned_date, expires_date) VALUES
(1, 1, '2024-01-10', NULL),
(2, 2, '2024-03-15', NULL),
(3, 3, '2025-01-01', NULL);

-- -----------------------------------------------------
-- 2) Locations (used widely)
-- -----------------------------------------------------
INSERT INTO `Location` (city, state_province, country, latitude, longitude) VALUES
('New York',  'NY', 'USA',    40.712776, -74.005974), -- id 1
('London',    NULL, 'UK',     51.507351,  -0.127758), -- id 2
('Toronto',   'ON', 'Canada', 43.651070, -79.347015), -- id 3
('Oslo',      NULL, 'Norway', 59.913868,  10.752245), -- id 4
('Warsaw',    NULL, 'Poland', 52.229676,  21.012229); -- id 5

-- -----------------------------------------------------
-- 3) People
-- -----------------------------------------------------
INSERT INTO `Person` (first_name, last_name, birth_date, death_date, gender) VALUES
('John',  'Doe', '1980-05-12', NULL,        'Male'),   -- id 1
('Mary',  'Doe', '1982-08-24', NULL,        'Female'), -- id 2
('Emily', 'Doe', '2010-02-14', NULL,        'Female'), -- id 3
('Erik',  'Larsen', '1955-11-02', NULL,     'Male');   -- id 4 (for military/migration examples)

-- Contact info for persons
INSERT INTO `Contact_Info` (person_id, contact_type, is_primary, is_current, privacy_level) VALUES
(1, 'Email: john.doe@example.com',   1, 1, 'Private'),
(1, 'Phone: +1-212-555-1234',        0, 1, 'Private'),
(2, 'Email: mary.doe@example.com',   1, 1, 'Private'),
(3, 'Email: emily.doe@example.com',  1, 1, 'Private'),
(4, 'Email: erik.larsen@example.no', 1, 1, 'Private');

-- -----------------------------------------------------
-- 4) Citations, documents, and their link table
-- -----------------------------------------------------
INSERT INTO `Source_Citation` (source_title, source_type, publication_date, reliability_rating) VALUES
('US Census 2010',            'Census',          '2010-04-01', 'High'),   -- id 1
('NY Birth Index 1980',       'Official Record', '1980-05-12', 'High'),   -- id 2
('Marriage License 2008',     'Vital Record',    '2008-06-15', 'Medium'); -- id 3

INSERT INTO `Document_Archive`
(source_citation_id, file_name, file_type, file_size, storage_location, upload_date, access_level) VALUES
(1, 'census_2010_household_A12.pdf', 'pdf',   524288, 's3://docs/census/2010/A12.pdf', '2024-05-01', 'Private'), -- id 1
(2, 'john_doe_birth_record.jpg',     'jpg',   256000, 's3://docs/birth/john_1980.jpg',  '2024-05-02', 'Private'), -- id 2
(3, 'doe_marriage_license.png',      'png',   312000, 's3://docs/marriage/2008.png',    '2024-05-03', 'Private'); -- id 3

INSERT INTO `Documented_Person` (document_id, person_id) VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(3, 1),
(3, 2);

-- -----------------------------------------------------
-- 5) Census, historical records, life events
-- -----------------------------------------------------
INSERT INTO `Census_Record`
(person_id, location_id, source_citation_id, census_year, household_member, age_listed, occupation_listed, birthplace_listed, family_number) VALUES
(1, 1, 1, 2010, 'Head',   30, 'Engineer', 'USA', 'A12'),
(2, 1, 1, 2010, 'Spouse', 28, 'Teacher',  'USA', 'A12'),
(3, 1, 1, 2010, 'Child',   0,  NULL,      'USA', 'A12');

INSERT INTO `Historical_Record`
(person_id, source_citation_id, record_type, record_date, record_content, readability_score) VALUES
(1, 2, 'Birth Notice',  '1980-05-12', 'Birth entry for John Doe in NY index.', 90),
(1, 3, 'Marriage',      '2008-06-15', 'Marriage of John Doe and Mary Doe.',    85),
(2, 3, 'Marriage',      '2008-06-15', 'Marriage of Mary (maiden) and John.',   82);

INSERT INTO `Life_Event`
(person_id, location_id, event_type, event_date, event_description, verification_status) VALUES
(1, 1, 'Birth',   '1980-05-12', 'Born in New York, USA', 'Verified'),
(2, 1, 'Birth',   '1982-08-24', 'Born in New York, USA', 'Verified'),
(3, 1, 'Birth',   '2010-02-14', 'Born in New York, USA', 'Verified'),
(1, 2, 'Marriage','2008-06-15', 'Married Mary in London (destination ceremony).', 'Verified');

-- -----------------------------------------------------
-- 6) DNA & Ethnicity (note the Ethnicity_Region FK to Location)
--     We bind region_id to existing Location IDs (2,4,5).
-- -----------------------------------------------------
INSERT INTO `DNA_Analysis` (person_id, test_company, test_type, test_date) VALUES
(1, '23andMe',     'Autosomal', '2024-01-01'),
(2, 'AncestryDNA', 'mtDNA',     '2024-02-01');

-- Ethnicity_Region.region_id must equal a Location.location_id
INSERT INTO `Ethnicity_Region` (region_id, region_name) VALUES
(2, 'Western Europe'),
(4, 'Scandinavia'),
(5, 'Eastern Europe');

INSERT INTO `Ethnicity` (DNA_id, ethnicity_region, percentage) VALUES
(1, 2, 70.00),  -- John: Western Europe
(1, 4, 30.00),  -- John: Scandinavia
(2, 5, 80.00);  -- Mary: Eastern Europe

-- -----------------------------------------------------
-- 7) Education, occupations, military, migration
-- -----------------------------------------------------
INSERT INTO `Education_History`
(person_id, location_id, institution_name, degree_type, start_date, end_date, graduation_status) VALUES
(1, 1, 'NYU',                    'BS Computer Engineering', '1998-09-01', '2002-05-15', 'Graduated'),
(2, 1, 'Columbia University',    'BA Education',            '2000-09-01', '2004-05-15', 'Graduated');

INSERT INTO `Occupation_History`
(person_id, location_id, job_title, employer_name, employment_type, start_date, end_date) VALUES
(1, 1, 'Software Engineer', 'Acme Tech',  'Full-time', '2003-06-01', '2012-08-31'),
(1, 2, 'Senior Engineer',   'Globex UK',  'Full-time', '2012-09-01', '2016-12-31'),
(2, 1, 'Teacher',           'PS 101',     'Full-time', '2005-09-01', NULL);

INSERT INTO `Military_Service`
(person_id, service_branch, enlistment_date, discharge_date, service_number, rank_achieved, unit_assignment) VALUES
(4, 'Army', '1974-01-15', '1980-01-14', 'NO-123456', 'Sergeant', 'Infantry 3rd Btn');

-- Migration chain for Erik (self-referencing previous_migration_id)
-- First hop
INSERT INTO `Migration_Path`
(person_id, from_location_id, to_location_id, previous_migration_id, migration_date, migration_reason) VALUES
(4, 4, 2, NULL, '1981-03-01', 'Work opportunity in UK');   -- id 1

-- Second hop referencing id 1
INSERT INTO `Migration_Path`
(person_id, from_location_id, to_location_id, previous_migration_id, migration_date, migration_reason) VALUES
(4, 2, 1, 1,    '1985-07-15', 'Transfer to US office');

-- -----------------------------------------------------
-- 8) Family trees & memberships
-- -----------------------------------------------------
INSERT INTO `Family_Tree` (tree_name, owner_id, creation_date, privacy_level) VALUES
('Doe Family Tree', 1, '2024-05-01', 'Private'),
('Larsen Lineage',  2, '2024-06-10', 'Private');

INSERT INTO `TreeMembership` (person_id, tree_id, added_by, added_date) VALUES
(1, 1, 1, '2024-05-02'),
(2, 1, 1, '2024-05-02'),
(3, 1, 1, '2024-05-02'),
(4, 2, 2, '2024-06-11');

-- -----------------------------------------------------
-- 9) Media, research, relationships, stories
-- -----------------------------------------------------
INSERT INTO `Photo_Collection`
(contributor_id, location_id, file_name, caption, photo_date, upload_date, is_featured) VALUES
(2, 1, 'doe_family_2010.jpg', 'The Doe Family in NYC', '2010-04-01', '2024-05-01', 1),
(2, 2, 'wedding_2008.png',    'John & Mary wedding',   '2008-06-15', '2024-05-03', 0);

INSERT INTO `Research_Log`
(researcher_id, research_date, time_spent_minutes, research_objective, findings_summary) VALUES
(2, '2025-09-15', 120, 'Trace Doe origins', 'Identified 3 new relatives via UK records.'),
(2, '2025-09-20',  75, 'Link marriage docs', 'Matched marriage license to census household.');

INSERT INTO `Research_Note`
(researcher_id, research_topic, note_content, research_status, creation_timestamp) VALUES
(2, 'Doe Migration', 'Possible UK → USA path via London 2012 move.', 'Ongoing',    '2025-09-21 10:30:00'),
(2, 'Marriage Proof','Cited license and photos; consistency high.',   'Verified',   '2025-09-22 14:45:00');

INSERT INTO `Relationship`
(person1_id, person2_id, relationship_type, start_date, end_date, created_by, verification_status) VALUES
(1, 2, 'Spouse', '2008-06-15', NULL, 1, 1),
(1, 3, 'Parent', '2010-02-14', NULL, 1, 1),
(2, 3, 'Parent', '2010-02-14', NULL, 1, 1);

INSERT INTO `Story_Archive`
(storyteller_id, story_title, story_content, recording_date, verification_status, language) VALUES
(1, 'The Move to London', 'John recounts a UK assignment before returning to NYC.', '2014-03-10', 'Verified', 'English'),
(4, 'From Oslo to New York', 'Erik describes career moves across Europe to the US.', '1990-08-05', 'Unverified', 'Norwegian');

-- -----------------------------------------------------
-- 10) Medical (privacy examples)
-- -----------------------------------------------------
INSERT INTO `Medical_History`
(person_id, condition_name, diagnosis_date, severity_level, hereditary_indicator, privacy_level) VALUES
(1, 'Hypertension', '2020-06-01', 'Moderate', 1, 'Private'),
(2, 'Seasonal Allergy', '2015-04-10', 'Mild', 0, 'Public');

COMMIT;
