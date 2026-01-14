-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema GeneTrack_DB
-- -----------------------------------------------------
DROP DATABASE IF EXISTS GeneTrack_DB;
CREATE DATABASE GeneTrack_DB;
USE GeneTrack_DB;
-- -----------------------------------------------------
-- Table `User`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `User` ;

CREATE TABLE IF NOT EXISTS `User` (
  `user_id` INT NOT NULL AUTO_INCREMENT,
  `session_data` TEXT NULL DEFAULT NULL,
  `access_level` VARCHAR(20) NULL DEFAULT 'Guest',
  PRIMARY KEY (`user_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 13
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Registered_User`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Registered_User` ;

CREATE TABLE IF NOT EXISTS `Registered_User` (
  `user_id` INT NOT NULL,
  `email` VARCHAR(255) NULL DEFAULT NULL,
  `password_hash` VARCHAR(255) NULL DEFAULT NULL,
  `first_name` VARCHAR(100) NULL DEFAULT NULL,
  `last_name` VARCHAR(100) NULL DEFAULT NULL,
  `registration_date` DATETIME NULL DEFAULT NULL,
  `last_login` DATETIME NULL DEFAULT NULL,
  `is_active` TINYINT(1) NULL DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  CONSTRAINT `registered_user_user_fk`
    FOREIGN KEY (`user_id`)
    REFERENCES `User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Account`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Account` ;

CREATE TABLE IF NOT EXISTS `Account` (
  `account_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `is_validated` TINYINT(1) NULL DEFAULT '0',
  `created_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`account_id`),
  INDEX `user_id` (`user_id` ASC) VISIBLE,
  CONSTRAINT `user_account_fk`
    FOREIGN KEY (`user_id`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
AUTO_INCREMENT = 4
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Location`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Location` ;

CREATE TABLE IF NOT EXISTS `Location` (
  `location_id` INT NOT NULL AUTO_INCREMENT,
  `city` VARCHAR(50) NULL DEFAULT NULL,
  `state_province` VARCHAR(50) NULL DEFAULT NULL,
  `country` VARCHAR(50) NULL DEFAULT NULL,
  `latitude` DECIMAL(10,8) NULL DEFAULT NULL,
  `longitude` DECIMAL(10,8) NULL DEFAULT NULL,
  PRIMARY KEY (`location_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Person`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Person` ;

CREATE TABLE IF NOT EXISTS `Person` (
  `person_id` INT NOT NULL AUTO_INCREMENT,
  `first_name` VARCHAR(100) NULL DEFAULT NULL,
  `last_name` VARCHAR(100) NULL DEFAULT NULL,
  `birth_date` DATE NULL DEFAULT NULL,
  `death_date` DATE NULL DEFAULT NULL,
  `gender` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`person_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 5
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Source_Citation`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Source_Citation` ;

CREATE TABLE IF NOT EXISTS `Source_Citation` (
  `citation_id` INT NOT NULL AUTO_INCREMENT,
  `source_title` VARCHAR(255) NULL DEFAULT NULL,
  `source_type` VARCHAR(50) NULL DEFAULT NULL,
  `publication_date` DATE NULL DEFAULT NULL,
  `reliability_rating` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`citation_id`))
ENGINE = InnoDB
AUTO_INCREMENT = 2
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Census_Record`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Census_Record` ;

CREATE TABLE IF NOT EXISTS `Census_Record` (
  `census_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `location_id` INT NULL DEFAULT NULL,
  `source_citation_id` INT NULL DEFAULT NULL,
  `census_year` INT NULL DEFAULT NULL,
  `household_member` VARCHAR(100) NULL DEFAULT NULL,
  `age_listed` INT NULL DEFAULT NULL,
  `occupation_listed` VARCHAR(100) NULL DEFAULT NULL,
  `birthplace_listed` VARCHAR(100) NULL DEFAULT NULL,
  `family_number` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`census_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  INDEX `location_id` (`location_id` ASC) VISIBLE,
  INDEX `source_citation_id` (`source_citation_id` ASC) VISIBLE,
  CONSTRAINT `location_CR_fk`
    FOREIGN KEY (`location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person_CR_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE,
  CONSTRAINT `source_citation_CR_fk`
    FOREIGN KEY (`source_citation_id`)
    REFERENCES `Source_Citation` (`citation_id`)
    ON DELETE SET NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Contact_Info`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Contact_Info` ;

CREATE TABLE IF NOT EXISTS `Contact_Info` (
  `contact_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `contact_type` VARCHAR(50) NULL DEFAULT NULL,
  `is_primary` TINYINT(1) NULL DEFAULT '0',
  `is_current` TINYINT(1) NULL DEFAULT '1',
  `privacy_level` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`contact_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  CONSTRAINT `person_contact_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `DNA_Analysis`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `DNA_Analysis` ;

CREATE TABLE IF NOT EXISTS `DNA_Analysis` (
  `DNA_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `test_company` VARCHAR(100) NULL DEFAULT NULL,
  `test_type` VARCHAR(50) NULL DEFAULT NULL,
  `test_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`DNA_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  CONSTRAINT `person_DNA_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Document_Archive`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Document_Archive` ;

CREATE TABLE IF NOT EXISTS `Document_Archive` (
  `document_id` INT NOT NULL AUTO_INCREMENT,
  `source_citation_id` INT NULL DEFAULT NULL,
  `file_name` VARCHAR(255) NULL DEFAULT NULL,
  `file_type` VARCHAR(50) NULL DEFAULT NULL,
  `file_size` BIGINT NULL DEFAULT NULL,
  `storage_location` VARCHAR(255) NULL DEFAULT NULL,
  `upload_date` DATE NULL DEFAULT NULL,
  `access_level` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`document_id`),
  INDEX `source_citation_id` (`source_citation_id` ASC) VISIBLE,
  CONSTRAINT `source_citation_document_fk`
    FOREIGN KEY (`source_citation_id`)
    REFERENCES `Source_Citation` (`citation_id`)
    ON DELETE SET NULL)
ENGINE = InnoDB
AUTO_INCREMENT = 2
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Documented_Person`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Documented_Person` ;

CREATE TABLE IF NOT EXISTS `Documented_Person` (
  `document_person_id` INT NOT NULL AUTO_INCREMENT,
  `document_id` INT NOT NULL,
  `person_id` INT NOT NULL,
  PRIMARY KEY (`document_person_id`),
  UNIQUE INDEX `unique_document_person` (`document_id` ASC, `person_id` ASC) VISIBLE,
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  CONSTRAINT `document_person_fk`
    FOREIGN KEY (`document_id`)
    REFERENCES `Document_Archive` (`document_id`)
    ON DELETE CASCADE,
  CONSTRAINT `person_document_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
AUTO_INCREMENT = 3
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Duplicate_Person_Candidates`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Duplicate_Person_Candidates` ;

CREATE TABLE IF NOT EXISTS `Duplicate_Person_Candidates` (
  `person1_id` INT NOT NULL,
  `person2_id` INT NOT NULL,
  `same_gender` TINYINT(1) NOT NULL DEFAULT '0',
  `shared_docs` TINYINT(1) NOT NULL DEFAULT '0',
  `last_refreshed` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`person1_id`, `person2_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Education_History`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Education_History` ;

CREATE TABLE IF NOT EXISTS `Education_History` (
  `education_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `location_id` INT NULL DEFAULT NULL,
  `institution_name` VARCHAR(100) NULL DEFAULT NULL,
  `degree_type` VARCHAR(50) NULL DEFAULT NULL,
  `start_date` DATE NULL DEFAULT NULL,
  `end_date` DATE NULL DEFAULT NULL,
  `graduation_status` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`education_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  INDEX `location_id` (`location_id` ASC) VISIBLE,
  CONSTRAINT `location_education_fk`
    FOREIGN KEY (`location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person_education_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Ethnicity_Region`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Ethnicity_Region` ;

CREATE TABLE IF NOT EXISTS `Ethnicity_Region` (
  `region_id` INT NOT NULL AUTO_INCREMENT,
  `region_name` VARCHAR(45) NULL DEFAULT NULL,
  PRIMARY KEY (`region_id`),
  UNIQUE INDEX `region_name_UNIQUE` (`region_name` ASC) VISIBLE,
  CONSTRAINT `region_location_id`
    FOREIGN KEY (`region_id`)
    REFERENCES `Location` (`location_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Ethnicity`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Ethnicity` ;

CREATE TABLE IF NOT EXISTS `Ethnicity` (
  `ethnicity_id` INT NOT NULL AUTO_INCREMENT,
  `DNA_id` INT NOT NULL,
  `ethnicity_region` INT NOT NULL,
  `percentage` DECIMAL(5,2) NULL DEFAULT NULL,
  PRIMARY KEY (`ethnicity_id`),
  INDEX `DNA_id` (`DNA_id` ASC) VISIBLE,
  INDEX `ethnicity_region_fk_idx` (`ethnicity_region` ASC) VISIBLE,
  CONSTRAINT `dna_ethnicity_fk`
    FOREIGN KEY (`DNA_id`)
    REFERENCES `DNA_Analysis` (`DNA_id`)
    ON DELETE CASCADE,
  CONSTRAINT `ethnicity_region_fk`
    FOREIGN KEY (`ethnicity_region`)
    REFERENCES `Ethnicity_Region` (`region_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Family_Tree`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Family_Tree` ;

CREATE TABLE IF NOT EXISTS `Family_Tree` (
  `tree_id` INT NOT NULL AUTO_INCREMENT,
  `tree_name` VARCHAR(100) NOT NULL,
  `owner_id` INT NOT NULL,
  `creation_date` DATE NOT NULL,
  `privacy_level` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`tree_id`),
  INDEX `owner_id` (`owner_id` ASC) VISIBLE,
  CONSTRAINT `owner_RU_fk`
    FOREIGN KEY (`owner_id`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Historical_Record`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Historical_Record` ;

CREATE TABLE IF NOT EXISTS `Historical_Record` (
  `record_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `source_citation_id` INT NULL DEFAULT NULL,
  `record_type` VARCHAR(50) NULL DEFAULT NULL,
  `record_date` DATE NULL DEFAULT NULL,
  `record_content` TEXT NULL DEFAULT NULL,
  `readability_score` INT NULL DEFAULT NULL,
  PRIMARY KEY (`record_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  INDEX `source_citation_id` (`source_citation_id` ASC) VISIBLE,
  CONSTRAINT `person_HR_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE,
  CONSTRAINT `source_citation_HR_fk`
    FOREIGN KEY (`source_citation_id`)
    REFERENCES `Source_Citation` (`citation_id`)
    ON DELETE SET NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Life_Event`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Life_Event` ;

CREATE TABLE IF NOT EXISTS `Life_Event` (
  `event_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `location_id` INT NULL DEFAULT NULL,
  `event_type` VARCHAR(50) NULL DEFAULT NULL,
  `event_date` DATE NULL DEFAULT NULL,
  `event_description` TEXT NULL DEFAULT NULL,
  `verification_status` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`event_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  INDEX `location_id` (`location_id` ASC) VISIBLE,
  CONSTRAINT `location_event_fk`
    FOREIGN KEY (`location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person_event_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Medical_History`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Medical_History` ;

CREATE TABLE IF NOT EXISTS `Medical_History` (
  `medical_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `condition_name` VARCHAR(100) NULL DEFAULT NULL,
  `diagnosis_date` DATE NULL DEFAULT NULL,
  `severity_level` VARCHAR(20) NULL DEFAULT NULL,
  `hereditary_indicator` TINYINT(1) NULL DEFAULT NULL,
  `privacy_level` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`medical_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  CONSTRAINT `person_medical_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Migration_Path`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Migration_Path` ;

CREATE TABLE IF NOT EXISTS `Migration_Path` (
  `migration_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `from_location_id` INT NULL DEFAULT NULL,
  `to_location_id` INT NULL DEFAULT NULL,
  `previous_migration_id` INT NULL DEFAULT NULL,
  `migration_date` DATE NULL DEFAULT NULL,
  `migration_reason` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`migration_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  INDEX `from_location_id` (`from_location_id` ASC) VISIBLE,
  INDEX `to_location_id` (`to_location_id` ASC) VISIBLE,
  INDEX `previous_migration_id` (`previous_migration_id` ASC) VISIBLE,
  CONSTRAINT `from_location_fk`
    FOREIGN KEY (`from_location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person_migration_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE,
  CONSTRAINT `previous_migration_fk`
    FOREIGN KEY (`previous_migration_id`)
    REFERENCES `Migration_Path` (`migration_id`)
    ON DELETE SET NULL,
  CONSTRAINT `to_location_fk`
    FOREIGN KEY (`to_location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Military_Service`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Military_Service` ;

CREATE TABLE IF NOT EXISTS `Military_Service` (
  `service_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `service_branch` VARCHAR(50) NULL DEFAULT NULL,
  `enlistment_date` DATE NULL DEFAULT NULL,
  `discharge_date` DATE NULL DEFAULT NULL,
  `service_number` VARCHAR(50) NULL DEFAULT NULL,
  `rank_achieved` VARCHAR(50) NULL DEFAULT NULL,
  `unit_assignment` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`service_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  CONSTRAINT `person_military_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Occupation_History`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Occupation_History` ;

CREATE TABLE IF NOT EXISTS `Occupation_History` (
  `occupation_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `location_id` INT NULL DEFAULT NULL,
  `job_title` VARCHAR(100) NULL DEFAULT NULL,
  `employer_name` VARCHAR(100) NULL DEFAULT NULL,
  `employment_type` VARCHAR(50) NULL DEFAULT NULL,
  `start_date` DATE NULL DEFAULT NULL,
  `end_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`occupation_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  INDEX `location_id` (`location_id` ASC) VISIBLE,
  CONSTRAINT `location_occupation_fk`
    FOREIGN KEY (`location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person_occupation_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Role`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Role` ;

CREATE TABLE IF NOT EXISTS `Role` (
  `role_id` INT NOT NULL AUTO_INCREMENT,
  `role_name` VARCHAR(50) NOT NULL,
  `role_type` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`role_id`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Permission`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Permission` ;

CREATE TABLE IF NOT EXISTS `Permission` (
  `permission_id` INT NOT NULL AUTO_INCREMENT,
  `role_id` INT NOT NULL,
  `permission_name` VARCHAR(45) NOT NULL,
  `permision_description` VARCHAR(100) NULL DEFAULT NULL,
  PRIMARY KEY (`permission_id`),
  INDEX `role_id` (`role_id` ASC) VISIBLE,
  CONSTRAINT `role_permission_fk`
    FOREIGN KEY (`role_id`)
    REFERENCES `Role` (`role_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Person_Dupes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Person_Dupes` ;

CREATE TABLE IF NOT EXISTS `Person_Dupes` (
  `person1_id` INT NOT NULL,
  `person2_id` INT NOT NULL,
  `same_gender` TINYINT(1) NOT NULL DEFAULT '0',
  `shared_docs` TINYINT(1) NOT NULL DEFAULT '0',
  `last_refreshed` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`person1_id`, `person2_id`),
  INDEX `person2_id` (`person2_id` ASC) VISIBLE,
  CONSTRAINT `person_dupes_ibfk_1`
    FOREIGN KEY (`person1_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE,
  CONSTRAINT `person_dupes_ibfk_2`
    FOREIGN KEY (`person2_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Photo_Collection`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Photo_Collection` ;

CREATE TABLE IF NOT EXISTS `Photo_Collection` (
  `photo_id` INT NOT NULL AUTO_INCREMENT,
  `contributor_id` INT NOT NULL,
  `location_id` INT NULL DEFAULT NULL,
  `file_name` VARCHAR(255) NULL DEFAULT NULL,
  `caption` TEXT NULL DEFAULT NULL,
  `photo_date` DATE NULL DEFAULT NULL,
  `upload_date` DATE NULL DEFAULT NULL,
  `is_featured` TINYINT(1) NULL DEFAULT '0',
  PRIMARY KEY (`photo_id`),
  INDEX `contributor_id` (`contributor_id` ASC) VISIBLE,
  INDEX `location_id` (`location_id` ASC) VISIBLE,
  CONSTRAINT `location_photo_fk`
    FOREIGN KEY (`location_id`)
    REFERENCES `Location` (`location_id`)
    ON DELETE SET NULL,
  CONSTRAINT `registered_user_photo_fk`
    FOREIGN KEY (`contributor_id`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Privacy_Flags`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Privacy_Flags` ;

CREATE TABLE IF NOT EXISTS `Privacy_Flags` (
  `document_id` INT NOT NULL,
  `person_id` INT NOT NULL,
  `doc_access_level` VARCHAR(20) NOT NULL,
  `med_privacy_level` VARCHAR(20) NOT NULL,
  `severity` TINYINT NOT NULL,
  `detected_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`document_id`, `person_id`),
  INDEX `person_id` (`person_id` ASC) VISIBLE,
  CONSTRAINT `privacy_flags_ibfk_1`
    FOREIGN KEY (`document_id`)
    REFERENCES `Document_Archive` (`document_id`)
    ON DELETE CASCADE,
  CONSTRAINT `privacy_flags_ibfk_2`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Relationship`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Relationship` ;

CREATE TABLE IF NOT EXISTS `Relationship` (
  `relationship_id` INT NOT NULL AUTO_INCREMENT,
  `person1_id` INT NOT NULL,
  `person2_id` INT NOT NULL,
  `relationship_type` VARCHAR(50) NULL DEFAULT NULL,
  `start_date` DATE NULL DEFAULT NULL,
  `end_date` DATE NULL DEFAULT NULL,
  `created_by` INT NULL DEFAULT NULL,
  `verification_status` TINYINT(1) NULL DEFAULT NULL,
  PRIMARY KEY (`relationship_id`),
  INDEX `person1_id` (`person1_id` ASC) VISIBLE,
  INDEX `person2_id` (`person2_id` ASC) VISIBLE,
  INDEX `created_by` (`created_by` ASC) VISIBLE,
  CONSTRAINT `created_by_fk`
    FOREIGN KEY (`created_by`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person1_fk`
    FOREIGN KEY (`person1_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE,
  CONSTRAINT `person2_fk`
    FOREIGN KEY (`person2_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Research_Log`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Research_Log` ;

CREATE TABLE IF NOT EXISTS `Research_Log` (
  `log_id` INT NOT NULL AUTO_INCREMENT,
  `researcher_id` INT NOT NULL,
  `research_date` DATE NULL DEFAULT NULL,
  `time_spent_minutes` INT NULL DEFAULT NULL,
  `research_objective` TEXT NULL DEFAULT NULL,
  `findings_summary` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`log_id`),
  INDEX `researcher_id` (`researcher_id` ASC) VISIBLE,
  CONSTRAINT `researcher_log_fk`
    FOREIGN KEY (`researcher_id`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Research_Note`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Research_Note` ;

CREATE TABLE IF NOT EXISTS `Research_Note` (
  `note_id` INT NOT NULL AUTO_INCREMENT,
  `researcher_id` INT NOT NULL,
  `research_topic` VARCHAR(255) NULL DEFAULT NULL,
  `note_content` TEXT NULL DEFAULT NULL,
  `research_status` VARCHAR(20) NULL DEFAULT NULL,
  `creation_timestamp` DATETIME NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`note_id`),
  INDEX `researcher_id` (`researcher_id` ASC) VISIBLE,
  CONSTRAINT `researcher_note_fk`
    FOREIGN KEY (`researcher_id`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `Story_Archive`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `Story_Archive` ;

CREATE TABLE IF NOT EXISTS `Story_Archive` (
  `story_id` INT NOT NULL AUTO_INCREMENT,
  `storyteller_id` INT NOT NULL,
  `story_title` VARCHAR(255) NULL DEFAULT NULL,
  `story_content` TEXT NULL DEFAULT NULL,
  `recording_date` DATE NULL DEFAULT NULL,
  `verification_status` VARCHAR(20) NULL DEFAULT NULL,
  `language` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`story_id`),
  INDEX `storyteller_id` (`storyteller_id` ASC) VISIBLE,
  CONSTRAINT `person_story_fk`
    FOREIGN KEY (`storyteller_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `TreeMembership`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `TreeMembership` ;

CREATE TABLE IF NOT EXISTS `TreeMembership` (
  `membership_id` INT NOT NULL AUTO_INCREMENT,
  `person_id` INT NOT NULL,
  `tree_id` INT NOT NULL,
  `added_by` INT NULL DEFAULT NULL,
  `added_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`membership_id`),
  UNIQUE INDEX `unique_person_tree` (`person_id` ASC, `tree_id` ASC) VISIBLE,
  INDEX `tree_id` (`tree_id` ASC) VISIBLE,
  INDEX `added_by` (`added_by` ASC) VISIBLE,
  CONSTRAINT `added_by_fk`
    FOREIGN KEY (`added_by`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE SET NULL,
  CONSTRAINT `person_tree_fk`
    FOREIGN KEY (`person_id`)
    REFERENCES `Person` (`person_id`)
    ON DELETE CASCADE,
  CONSTRAINT `tree_fk`
    FOREIGN KEY (`tree_id`)
    REFERENCES `Family_Tree` (`tree_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `UserRole`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `UserRole` ;

CREATE TABLE IF NOT EXISTS `UserRole` (
  `userrole_id` INT NOT NULL AUTO_INCREMENT,
  `user_id` INT NOT NULL,
  `role_id` INT NOT NULL,
  `assigned_date` DATE NULL DEFAULT NULL,
  `expires_date` DATE NULL DEFAULT NULL,
  PRIMARY KEY (`userrole_id`),
  UNIQUE INDEX `unique_user_role` (`user_id` ASC, `role_id` ASC) VISIBLE,
  INDEX `role_id` (`role_id` ASC) VISIBLE,
  CONSTRAINT `role_user_fk`
    FOREIGN KEY (`role_id`)
    REFERENCES `Role` (`role_id`)
    ON DELETE CASCADE,
  CONSTRAINT `user_role_fk`
    FOREIGN KEY (`user_id`)
    REFERENCES `Registered_User` (`user_id`)
    ON DELETE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
