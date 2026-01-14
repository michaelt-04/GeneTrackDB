/* =========================================================
GeneTrack_DB — Business Requirements
========================================================= */

USE GeneTrack_DB;

/* ---------------------------------------------------------
BR1 —

Purpose: Maintain a list of likely duplicate people based on matching name and birthdate.

---------------------------------------------------------*/

DELIMITER $$

DROP PROCEDURE IF EXISTS refresh_person_dupes $$
CREATE PROCEDURE refresh_person_dupes()
BEGIN
    TRUNCATE TABLE Person_Dupes;

    INSERT INTO Person_Dupes (person1_id, person2_id, same_gender, shared_docs, last_refreshed)
    SELECT
        p1.person_id,
        p2.person_id,
        (p1.gender IS NOT NULL AND p2.gender IS NOT NULL AND (p1.gender <=> p2.gender)) AS same_gender,
        EXISTS (
            SELECT 1
            FROM Documented_Person dp1
                     JOIN Documented_Person dp2
                          ON dp1.document_id = dp2.document_id
                              AND dp1.person_id   = p1.person_id
                              AND dp2.person_id   = p2.person_id
        ) AS shared_docs,
        NOW()
    FROM Person p1
             JOIN Person p2
                  ON p1.person_id < p2.person_id
                      AND p1.first_name = p2.first_name
                      AND p1.last_name  = p2.last_name
                      AND (p1.birth_date <=> p2.birth_date);
END $$


DROP PROCEDURE IF EXISTS get_person_dupes $$
CREATE PROCEDURE get_person_dupes(IN p_require_shared_docs TINYINT)
BEGIN
    SELECT person1_id, person2_id, same_gender, shared_docs, last_refreshed
    FROM Person_Dupes
    WHERE (p_require_shared_docs = 0 OR shared_docs = 1)
    ORDER BY shared_docs DESC, same_gender DESC, person1_id, person2_id;
END $$
DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, death_date, gender) VALUES
(1, 'John', 'Smith', '1950-05-15', NULL, 'Male'),
(2, 'John', 'Smith', '1950-05-15', NULL, 'Male'),
(3, 'Jane', 'Doe', '1960-03-20', NULL, 'Female'),
(4, 'John', 'Smith', '1950-05-15', NULL, NULL);

INSERT IGNORE INTO Source_Citation (citation_id, source_title, reliability_rating) VALUES
(1, 'Birth Certificate Collection', 'High');

INSERT IGNORE INTO Document_Archive (document_id, source_citation_id, file_name, access_level) VALUES
(1, 1, 'birth_cert_001.pdf', 'Public');

INSERT IGNORE INTO Documented_Person (document_id, person_id) VALUES
(1, 1),
(1, 2);

-- Query that works: Refresh and retrieve duplicates
CALL refresh_person_dupes();
CALL get_person_dupes(0);

-- Query that works: Get only duplicates with shared documents
CALL get_person_dupes(1);*/



/* ---------------------------------------------------------
BR2 —

Purpose: Ensure every new Registered_User gets one default Account record created.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS after_registered_user_insert $$
CREATE TRIGGER after_registered_user_insert
    AFTER INSERT ON Registered_User
    FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM Account WHERE user_id = NEW.user_id) THEN
        INSERT INTO Account(user_id, is_validated) VALUES (NEW.user_id, 0);
    END IF;
END $$
DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO User (user_id, access_level) VALUES
(10, 'Standard'),
(11, 'Standard');

-- Query that works: Insert registered user (should auto-create account)
INSERT IGNORE INTO Registered_User (user_id, email, password_hash, first_name, last_name, registration_date, last_login, is_active)
VALUES (10, 'newuser@genetrack.com', 'hash010', 'Alice', 'Johnson', '2024-11-01', '2025-11-10', 1);

-- Verify account was created
SELECT * FROM Account WHERE user_id = 10;

-- Query that works: Another user with account auto-creation
INSERT IGNORE INTO Registered_User (user_id, email, password_hash, first_name, last_name, registration_date, last_login, is_active)
VALUES (11, 'another@genetrack.com', 'hash011', 'Bob', 'Williams', '2024-11-05', '2025-11-12', 1);

SELECT * FROM Account WHERE user_id = 11;*/



/* ---------------------------------------------------------
BR3 —

Purpose: Block active users from having a NULL email during inserts or updates.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS before_email_insert $$
CREATE TRIGGER before_email_insert
    BEFORE INSERT ON Registered_User
    FOR EACH ROW
BEGIN
    IF NEW.is_active = 1 AND NEW.email IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Active users must have a non-NULL email.';
    END IF;
END $$


DROP TRIGGER IF EXISTS before_email_update $$
CREATE TRIGGER before_email_update
    BEFORE UPDATE ON Registered_User
    FOR EACH ROW
BEGIN
    IF NEW.is_active = 1 AND NEW.email IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Active users must have a non-NULL email.';
    END IF;
END $$
DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO User (user_id, access_level) VALUES (12, 'Standard');

-- Query that works: Inactive user without email (allowed)
INSERT IGNORE INTO Registered_User (user_id, email, password_hash, first_name, last_name, registration_date, last_login, is_active)
VALUES (12, NULL, 'hash012', 'Inactive', 'Account', '2024-02-01', '2024-08-01', 0);
*/
-- Query that fails: Active user without email (triggers error)
-- INSERT INTO Registered_User (user_id, email, password_hash, first_name, last_name, registration_date, last_login, is_active)
-- VALUES (13, NULL, 'hash013', 'Should', 'Fail', '2024-01-01', '2024-01-01', 1);

-- Query that fails: Updating active user to remove email
-- UPDATE Registered_User SET email = NULL WHERE user_id = 10;


/* ---------------------------------------------------------
BR4 —

Purpose: Allow only one Contact_Info row to be marked 'primary' per person and contact type.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS before_contact_info_insert $$
CREATE TRIGGER before_contact_info_insert
    BEFORE INSERT ON Contact_Info
    FOR EACH ROW
BEGIN
    IF NEW.is_primary = 1 THEN
        IF EXISTS (
            SELECT 1
            FROM Contact_Info ci
            WHERE ci.person_id = NEW.person_id
              AND ((ci.contact_type <=> NEW.contact_type) OR (ci.contact_type IS NULL AND NEW.contact_type IS NULL))
              AND ci.is_primary = 1
        ) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Only one primary contact per person & type is allowed.';
        END IF;
    END IF;
END $$

DROP TRIGGER IF EXISTS before_contact_info_update $$
CREATE TRIGGER before_contact_info_update
    BEFORE UPDATE ON Contact_Info
    FOR EACH ROW
BEGIN
    IF NEW.is_primary = 1 THEN
        IF EXISTS (
            SELECT 1
            FROM Contact_Info ci
            WHERE ci.person_id = NEW.person_id
              AND ((ci.contact_type <=> NEW.contact_type) OR (ci.contact_type IS NULL AND NEW.contact_type IS NULL))
              AND ci.is_primary = 1
              AND ci.contact_id <> NEW.contact_id
        ) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Only one primary contact per person & type is allowed.';
        END IF;
    END IF;
END $$
DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, gender) VALUES
(1, 'John', 'Smith', '1950-05-15', 'Male'),
(2, 'John', 'Smith', '1950-05-15', 'Male');

INSERT IGNORE INTO Contact_Info (contact_id, person_id, contact_type, is_primary, is_current, privacy_level) VALUES
(1, 1, 'Email', 1, 1, 'Public'),
(2, 1, 'Phone', 1, 1, 'Private');

-- Query that works: Add another email for person 1 (non-primary)
INSERT IGNORE INTO Contact_Info (contact_id, person_id, contact_type, is_primary, is_current, privacy_level)
VALUES (3, 1, 'Email', 0, 1, 'Public');

-- Query that works: Add primary email for a different person
INSERT IGNORE INTO Contact_Info (contact_id, person_id, contact_type, is_primary, is_current, privacy_level)
VALUES (4, 2, 'Email', 1, 1, 'Public');
*/
-- Query that fails: Trying to add second primary email for person 1
-- INSERT INTO Contact_Info (contact_id, person_id, contact_type, is_primary, is_current, privacy_level)
-- VALUES (99, 1, 'Email', 1, 1, 'Public');

-- Query that fails: Updating existing non-primary to primary when primary already exists
-- UPDATE Contact_Info SET is_primary = 1 WHERE contact_id = 3;



/* ---------------------------------------------------------
BR5 —

Purpose: Prevent Life_Event dates from being outside a person's known birth and death dates.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS before_life_event_insert $$
CREATE TRIGGER before_life_event_insert
    BEFORE INSERT ON Life_Event
    FOR EACH ROW
BEGIN
    DECLARE birth_date_1 DATE; DECLARE death_date_1 DATE;
    SELECT birth_date, death_date INTO birth_date_1, death_date_1
    FROM Person WHERE person_id = NEW.person_id;


    IF birth_date_1 IS NOT NULL AND NEW.event_date IS NOT NULL AND NEW.event_date < birth_date_1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Life_Event date cannot be before birth_date.';
    END IF;


    IF death_date_1 IS NOT NULL AND NEW.event_date IS NOT NULL AND NEW.event_date > death_date_1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Life_Event date cannot be after death_date.';
    END IF;
END $$


DROP TRIGGER IF EXISTS before_life_event_update $$
CREATE TRIGGER before_life_event_update
    BEFORE UPDATE ON Life_Event
    FOR EACH ROW
BEGIN
    DECLARE birth_date_1 DATE; DECLARE death_date_1 DATE;
    SELECT birth_date, death_date INTO birth_date_1, death_date_1
    FROM Person WHERE person_id = NEW.person_id;


    IF birth_date_1 IS NOT NULL AND NEW.event_date IS NOT NULL AND NEW.event_date < birth_date_1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Life_Event date cannot be before birth_date.';
    END IF;


    IF death_date_1 IS NOT NULL AND NEW.event_date IS NOT NULL AND NEW.event_date > death_date_1 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Life_Event date cannot be after death_date.';
    END IF;
END $$
DELIMITER ;


-- Sample Queries:
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, death_date, gender) VALUES
(20, 'George', 'Washington', '1732-02-22', '1799-12-14', 'Male');

INSERT IGNORE INTO Location (location_id, city, state_province, country) VALUES
(10, 'Mount Vernon', 'Virginia', 'USA');

-- Add high-reliability evidence (needed for verified events in BR8)
INSERT IGNORE INTO Source_Citation (citation_id, source_title, reliability_rating) VALUES
(10, 'Official Death Certificate', 'High');

INSERT IGNORE INTO Document_Archive (document_id, source_citation_id, file_name, access_level) VALUES
(10, 10, 'washington_death_cert.pdf', 'Public');

INSERT IGNORE INTO Documented_Person (document_id, person_id) VALUES
(10, 20);

-- Query that works: Life event within birth-death range
INSERT IGNORE INTO Life_Event (event_id, person_id, location_id, event_type, event_date, verification_status)
VALUES (1, 20, 10, 'Marriage', '1759-01-06', 'Unverified');
*/
-- Query that fails: Life event before birth date
-- INSERT INTO Life_Event (event_id, person_id, location_id, event_type, event_date, verification_status)
-- VALUES (99, 20, 10, 'Education', '1730-01-01', 'Unverified');

-- Query that fails: Life event after death date
-- INSERT INTO Life_Event (event_id, person_id, location_id, event_type, event_date, verification_status)
-- VALUES (98, 20, 10, 'Travel', '1800-01-01', 'Unverified');


/* ---------------------------------------------------------
BR6 —

Purpose: Block a person from having more than one active 'Spouse' or 'Partner' relationship at a time.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS before_relationship_partner_insert $$
CREATE TRIGGER before_relationship_partner_insert
    BEFORE INSERT ON Relationship
    FOR EACH ROW
BEGIN
    DECLARE active_count INT DEFAULT 0;

    IF NEW.relationship_type IN ('Spouse', 'Partner') AND NEW.end_date IS NULL THEN
        SELECT COUNT(*) INTO active_count
        FROM Relationship
        WHERE (person1_id = NEW.person1_id OR person2_id = NEW.person1_id OR
               person1_id = NEW.person2_id OR person2_id = NEW.person2_id)
          AND relationship_type IN ('Spouse', 'Partner')
          AND end_date IS NULL;


        IF active_count > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'One person is already in an active Spouse or Partner relationship.';
        END IF;
    END IF;
END $$


DROP TRIGGER IF EXISTS before_relationship_partner_update $$
CREATE TRIGGER before_relationship_partner_update
    BEFORE UPDATE ON Relationship
    FOR EACH ROW
BEGIN
    DECLARE active_count INT DEFAULT 0;


    IF NEW.relationship_type IN ('Spouse', 'Partner') AND NEW.end_date IS NULL THEN
        SELECT COUNT(*) INTO active_count
        FROM Relationship
        WHERE (person1_id = NEW.person1_id OR person2_id = NEW.person1_id OR
               person1_id = NEW.person2_id OR person2_id = NEW.person2_id)
          AND relationship_type IN ('Spouse', 'Partner')
          AND end_date IS NULL
          AND relationship_id <> NEW.relationship_id;


        IF active_count > 0 THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'One person is already in an active Spouse or Partner relationship.';
        END IF;
    END IF;
END $$

DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, gender) VALUES
(20, 'George', 'Washington', '1732-02-22', 'Male'),
(21, 'Martha', 'Washington', '1731-06-02', 'Female'),
(22, 'Sally', 'Fairfax', '1730-01-01', 'Female');

-- Query that works: Create spouse relationship
INSERT IGNORE INTO Relationship (relationship_id, person1_id, person2_id, relationship_type, start_date, end_date, verification_status)
VALUES (1, 20, 21, 'Spouse', '1759-01-06', NULL, 0);

-- Query that works: End the relationship, then create a new one
UPDATE Relationship SET end_date = '1799-12-14' WHERE relationship_id = 1;

INSERT IGNORE INTO Relationship (relationship_id, person1_id, person2_id, relationship_type, start_date, end_date, verification_status)
VALUES (2, 20, 22, 'Spouse', '1800-01-01', NULL, 0);
*/
-- Query that fails: Try to add another active spouse while one exists
-- INSERT INTO Relationship (relationship_id, person1_id, person2_id, relationship_type, start_date, end_date, verification_status)
-- VALUES (99, 20, 21, 'Spouse', '1760-01-01', NULL, 0);



/* ---------------------------------------------------------
BR7 —

Purpose: Require Location records to have at least a city, state, or country.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS before_location_insert $$
CREATE TRIGGER before_location_insert
    BEFORE INSERT ON Location
    FOR EACH ROW
BEGIN
    IF NEW.city IS NULL AND NEW.state_province IS NULL AND NEW.country IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Location must have at least a city, state_province, or country.';
    END IF;
END $$
DELIMITER ;

-- Sample Queries:
-- Query that works: Location with city only
/*INSERT IGNORE INTO Location (location_id, city, state_province, country)
VALUES (11, 'Boston', NULL, NULL);

-- Query that works: Location with country only
INSERT IGNORE INTO Location (location_id, city, state_province, country)
VALUES (12, NULL, NULL, 'France');
*/
-- Query that fails: Location with no city, state, or country
-- INSERT INTO Location (location_id, city, state_province, country, latitude, longitude)
-- VALUES (99, NULL, NULL, NULL, 38.7073, -77.0868);

/* ---------------------------------------------------------
BR8 -

Purpose: Require 'Verified' life events and relationships to be backed by a 'High' reliability source.

---------------------------------------------------------*/
DELIMITER $$

DROP FUNCTION IF EXISTS has_high_evidence $$
CREATE FUNCTION has_high_evidence(p_person_id INT, p_min_level VARCHAR(20))
    RETURNS TINYINT
    DETERMINISTIC
BEGIN
    RETURN EXISTS (
        SELECT 1
        FROM (
                 SELECT sc.reliability_rating
                 FROM Census_Record cr
                          JOIN Source_Citation sc ON sc.citation_id = cr.source_citation_id
                 WHERE cr.person_id = p_person_id AND sc.reliability_rating = p_min_level


                 UNION ALL
                 SELECT sc.reliability_rating
                 FROM Historical_Record hr
                          JOIN Source_Citation sc ON sc.citation_id = hr.source_citation_id
                 WHERE hr.person_id = p_person_id AND sc.reliability_rating = p_min_level


                 UNION ALL
                 SELECT sc.reliability_rating
                 FROM Documented_Person dp
                          JOIN Document_Archive da ON da.document_id = dp.document_id
                          JOIN Source_Citation sc ON sc.citation_id = da.source_citation_id
                 WHERE dp.person_id = p_person_id AND sc.reliability_rating = p_min_level
             ) s
        );
END $$


DROP TRIGGER IF EXISTS before_life_event_verified_insert $$
CREATE TRIGGER before_life_event_verified_insert
    BEFORE INSERT ON Life_Event
    FOR EACH ROW
BEGIN
    IF NEW.verification_status = 'Verified' AND has_high_evidence(NEW.person_id, 'High') = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Verified Life_Event requires high-reliability evidence.';
    END IF;
END $$


DROP TRIGGER IF EXISTS before_life_event_verified_update $$
CREATE TRIGGER before_life_event_verified_update
    BEFORE UPDATE ON Life_Event
    FOR EACH ROW
BEGIN
    IF NEW.verification_status = 'Verified' AND has_high_evidence(NEW.person_id, 'High') = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Verified Life_Event requires high-reliability evidence.';
    END IF;
END $$


DROP TRIGGER IF EXISTS before_relationship_insert $$
CREATE TRIGGER before_relationship_insert
    BEFORE INSERT ON Relationship
    FOR EACH ROW
BEGIN
    IF NEW.verification_status = 1
        AND has_high_evidence(NEW.person1_id, 'High') = 0
        AND has_high_evidence(NEW.person2_id, 'High') = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT='Verified Relationship requires high-reliability evidence for at least one party.';
    END IF;
END $$


DROP TRIGGER IF EXISTS before_relationship_update $$
CREATE TRIGGER before_relationship_update
    BEFORE UPDATE ON Relationship
    FOR EACH ROW
BEGIN
    IF NEW.verification_status = 1
        AND has_high_evidence(NEW.person1_id, 'High') = 0
        AND has_high_evidence(NEW.person2_id, 'High') = 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT='Verified Relationship requires high-reliability evidence for at least one party.';
    END IF;
END $$
DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, death_date, gender) VALUES
(20, 'George', 'Washington', '1732-02-22', '1799-12-14', 'Male'),
(3, 'Jane', 'Doe', '1960-03-20', NULL, 'Female');

INSERT IGNORE INTO Location (location_id, city, state_province, country) VALUES
(10, 'Mount Vernon', 'Virginia', 'USA');

INSERT IGNORE INTO Source_Citation (citation_id, source_title, reliability_rating) VALUES
(10, 'Official Death Certificate', 'High'),
(11, 'Family Bible - Unconfirmed', 'Low');

INSERT IGNORE INTO Document_Archive (document_id, source_citation_id, file_name, access_level) VALUES
(10, 10, 'washington_death_cert.pdf', 'Public');

INSERT IGNORE INTO Documented_Person (document_id, person_id) VALUES
(10, 20);

-- Query that works: Verified life event with high-reliability evidence
INSERT IGNORE INTO Life_Event (event_id, person_id, location_id, event_type, event_date, verification_status)
VALUES (2, 20, 10, 'Death', '1799-12-14', 'Verified');
*/
-- Query that fails: Verified life event without high-reliability evidence
-- INSERT INTO Life_Event (event_id, person_id, location_id, event_type, event_date, verification_status)
-- VALUES (98, 3, 10, 'Birth', '1960-03-20', 'Verified');

-- Query that works: Unverified event (no evidence requirement)
/*INSERT IGNORE INTO Life_Event (event_id, person_id, location_id, event_type, event_date, verification_status)
VALUES (3, 3, 10, 'Birth', '1960-03-20', 'Unverified');
*/


/* ---------------------------------------------------------
BR9 -

Purpose: Flag public documents that might expose private medical information for review.

---------------------------------------------------------*/

DELIMITER $$

DROP PROCEDURE IF EXISTS refresh_privacy_flags $$
CREATE PROCEDURE refresh_privacy_flags()
BEGIN
    TRUNCATE TABLE Privacy_Flags;


    INSERT INTO Privacy_Flags (document_id, person_id, doc_access_level, med_privacy_level, severity, detected_at)
    SELECT
        da.document_id,
        mh.person_id,
        da.access_level,
        IFNULL(mh.privacy_level,'Unknown'),
        IF(ci.is_primary = 1, 3, 2),
        NOW()
    FROM Document_Archive da
             JOIN Documented_Person dp ON dp.document_id = da.document_id
             JOIN Medical_History  mh ON mh.person_id   = dp.person_id
             LEFT JOIN Contact_Info ci ON ci.person_id  = dp.person_id AND ci.is_primary = 1
    WHERE da.access_level = 'Public'
      AND IFNULL(mh.privacy_level,'Private') <> 'Public';
END $$
DELIMITER ;

-- Sample Queries:
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, gender) VALUES
(3, 'Jane', 'Doe', '1960-03-20', 'Female'),
(25, 'Private', 'Patient', '1980-01-01', 'Female');

INSERT IGNORE INTO Source_Citation (citation_id, source_title, reliability_rating) VALUES
(1, 'Birth Certificate Collection', 'High');

INSERT IGNORE INTO Medical_History (medical_id, person_id, condition_name, diagnosis_date, privacy_level) VALUES
(10, 3, 'Diabetes', '2020-05-15', 'Private'),
(11, 25, 'Asthma', '2019-03-10', 'Private');

INSERT IGNORE INTO Contact_Info (contact_id, person_id, contact_type, is_primary, is_current, privacy_level) VALUES
(10, 3, 'Email', 1, 1, 'Public');

INSERT IGNORE INTO Document_Archive (document_id, source_citation_id, file_name, access_level) VALUES
(14, 1, 'medical_records.pdf', 'Public'),
(15, 1, 'private_medical.pdf', 'Private');

INSERT IGNORE INTO Documented_Person (document_id, person_id) VALUES
(14, 3),
(15, 25);

-- Query that works: Refresh privacy flags
CALL refresh_privacy_flags();

-- Query that works: View privacy violations
SELECT * FROM Privacy_Flags;
  */



/* ---------------------------------------------------------
BR10 —

Purpose: Ensure a person's death_date is not before their birth_date.

---------------------------------------------------------*/
DELIMITER $$

DROP TRIGGER IF EXISTS before_person_insert $$
CREATE TRIGGER before_person_insert
    BEFORE INSERT ON Person
    FOR EACH ROW
BEGIN
    IF NEW.birth_date IS NOT NULL
        AND NEW.death_date IS NOT NULL
        AND NEW.death_date < NEW.birth_date THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Death date cannot be before birth date.';
    END IF;
END $$


DROP TRIGGER IF EXISTS before_person_update $$
CREATE TRIGGER before_person_update
    BEFORE UPDATE ON Person
    FOR EACH ROW
BEGIN
    -- Validate updated death_date against both NEW and OLD birth_date (in case only death_date changes)
    IF NEW.death_date IS NOT NULL THEN
        IF (NEW.birth_date IS NOT NULL AND NEW.death_date < NEW.birth_date)
            OR (OLD.birth_date IS NOT NULL AND NEW.death_date < OLD.birth_date) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Death date cannot be before birth date.';
        END IF;
    END IF;
END $$

DELIMITER ;

-- Sample Queries:
-- Query that works: Valid birth and death dates
/*INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, death_date, gender)
VALUES (30, 'Benjamin', 'Franklin', '1706-01-17', '1790-04-17', 'Male');

-- Query that works: Birth date only (no death date)
INSERT IGNORE INTO Person (person_id, first_name, last_name, birth_date, death_date, gender)
VALUES (31, 'Living', 'Person', '1990-05-20', NULL, 'Female');
*/
-- Query that fails: Death date before birth date
-- INSERT INTO Person (person_id, first_name, last_name, birth_date, death_date, gender)
-- VALUES (99, 'Invalid', 'Person', '1800-01-01', '1799-12-31', 'Male');

-- Query that fails: Update death date to be before birth date
-- UPDATE Person SET death_date = '1705-01-01' WHERE person_id = 30;