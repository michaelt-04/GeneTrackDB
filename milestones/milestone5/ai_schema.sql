
-- ========================================
-- GeneTrack SQL Schema
-- ========================================

-- ===== Users & Accounts =====
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE UserRoles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE UserRoleAssignments (
    user_id INT,
    role_id INT,
    PRIMARY KEY (user_id, role_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (role_id) REFERENCES UserRoles(role_id)
);

CREATE TABLE AuditLogs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    action TEXT,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- ===== Genealogy Data =====
CREATE TABLE Persons (
    person_id INT AUTO_INCREMENT PRIMARY KEY,
    given_name VARCHAR(255),
    surname VARCHAR(255),
    gender ENUM('male', 'female', 'unknown'),
    birth_date DATE,
    death_date DATE,
    created_by INT,
    FOREIGN KEY (created_by) REFERENCES Users(user_id)
);

CREATE TABLE Relationships (
    relationship_id INT AUTO_INCREMENT PRIMARY KEY,
    person1_id INT,
    person2_id INT,
    relationship_type ENUM('parent', 'spouse', 'child', 'sibling'),
    FOREIGN KEY (person1_id) REFERENCES Persons(person_id),
    FOREIGN KEY (person2_id) REFERENCES Persons(person_id)
);

-- ===== Events & Facts =====
CREATE TABLE LifeEvents (
    event_id INT AUTO_INCREMENT PRIMARY KEY,
    person_id INT,
    event_type ENUM('birth', 'death', 'marriage', 'residence', 'occupation'),
    event_date DATE,
    location VARCHAR(255),
    FOREIGN KEY (person_id) REFERENCES Persons(person_id)
);

CREATE TABLE EventClaims (
    claim_id INT AUTO_INCREMENT PRIMARY KEY,
    event_id INT,
    claim_description TEXT,
    is_verified BOOLEAN DEFAULT FALSE,
    created_by INT,
    FOREIGN KEY (event_id) REFERENCES LifeEvents(event_id),
    FOREIGN KEY (created_by) REFERENCES Users(user_id)
);

-- ===== Evidence & Sources =====
CREATE TABLE Sources (
    source_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255),
    author VARCHAR(255),
    source_type ENUM('document', 'website', 'census', 'certificate', 'book'),
    publication_date DATE,
    source_url TEXT
);

CREATE TABLE Evidence (
    evidence_id INT AUTO_INCREMENT PRIMARY KEY,
    source_id INT,
    claim_id INT,
    evidence_type ENUM('primary', 'secondary', 'DNA', 'user'),
    excerpt TEXT,
    page_reference VARCHAR(100),
    FOREIGN KEY (source_id) REFERENCES Sources(source_id),
    FOREIGN KEY (claim_id) REFERENCES EventClaims(claim_id)
);

-- ===== DNA & Health =====
CREATE TABLE DNAProfiles (
    dna_profile_id INT AUTO_INCREMENT PRIMARY KEY,
    person_id INT,
    tested_by VARCHAR(255),
    test_date DATE,
    ethnicity_estimate TEXT,
    shared_segments TEXT,
    FOREIGN KEY (person_id) REFERENCES Persons(person_id)
);

CREATE TABLE GeneticMatches (
    match_id INT AUTO_INCREMENT PRIMARY KEY,
    dna_profile_1 INT,
    dna_profile_2 INT,
    cM_shared DECIMAL(6,2),
    relationship_estimate VARCHAR(100),
    FOREIGN KEY (dna_profile_1) REFERENCES DNAProfiles(dna_profile_id),
    FOREIGN KEY (dna_profile_2) REFERENCES DNAProfiles(dna_profile_id)
);

CREATE TABLE MedicalVault (
    vault_id INT AUTO_INCREMENT PRIMARY KEY,
    person_id INT,
    condition_name VARCHAR(255),
    inheritance_pattern VARCHAR(100),
    diagnosis_date DATE,
    notes TEXT,
    is_private BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (person_id) REFERENCES Persons(person_id)
);

-- ===== System Logic & Verification =====
CREATE TABLE VerificationRules (
    rule_id INT AUTO_INCREMENT PRIMARY KEY,
    rule_name VARCHAR(255),
    description TEXT,
    applies_to ENUM('claim', 'event', 'relationship'),
    logic_expression TEXT
);

CREATE TABLE ClaimVerifications (
    verification_id INT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT,
    rule_id INT,
    is_passed BOOLEAN,
    checked_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (claim_id) REFERENCES EventClaims(claim_id),
    FOREIGN KEY (rule_id) REFERENCES VerificationRules(rule_id)
);

CREATE TABLE Flags (
    flag_id INT AUTO_INCREMENT PRIMARY KEY,
    claim_id INT,
    flagged_by INT,
    reason TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    resolved BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (claim_id) REFERENCES EventClaims(claim_id),
    FOREIGN KEY (flagged_by) REFERENCES Users(user_id)
);

-- ===== Privacy & Access Control =====
CREATE TABLE AccessControls (
    access_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    person_id INT,
    access_level ENUM('read', 'edit', 'owner'),
    granted_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (person_id) REFERENCES Persons(person_id)
);
