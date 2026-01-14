# GeneTrack DB

A comprehensive genealogy tracking database system that combines traditional family history records with modern DNA analysis capabilities. Built with industry-standard database design patterns, this system enables users to trace ancestral lineages, manage genealogical evidence, and integrate genetic testing results.

## Overview

GeneTrack DB addresses the growing need for organized genealogical research management. The system bridges traditional genealogical records (census data, historical documents, oral histories) with contemporary DNA analysis results, providing a unified platform for family history research.

**Core Capabilities:**
- Multi-generational family tree construction and visualization
- Evidence-based genealogical record keeping with source citations
- DNA test result integration and ethnicity breakdown tracking
- Privacy-controlled hereditary health information management
- Collaborative research tools with role-based access control

## Key Features

### Family Tree Management
- Create and manage multiple family trees with ownership controls
- Define complex relationships (parent-child, spouse, siblings, adoptive)
- Track life events including births, deaths, marriages, and migrations
- Record migration paths showing ancestral movements across regions

### Evidence & Documentation
- Comprehensive citation system for genealogical sources
- Document archival with file storage and access control
- Historical record management with readability scoring
- Census record integration with household and location data
- Link evidence to specific individuals for verification

### DNA Integration
- Store results from multiple testing companies (Ancestry, 23andMe, etc.)
- Track ethnicity estimates with regional breakdowns
- Record genetic matches between DNA profiles
- Calculate shared DNA segments (centimorgans)
- Estimate relationships based on genetic data

### Health Information
- Track hereditary conditions with privacy controls
- Document inheritance patterns and diagnosis information
- Multi-level privacy settings for sensitive medical data
- Role-based access restrictions for health records

### Research Tools
- Research session logging with time tracking
- Note-taking system with topic categorization
- Family story and oral history archiving
- Photo collection management with metadata
- Duplicate person detection and merging

### Security & Collaboration
- User account system with validation workflows
- Role-based access control (Admin, Researcher, Librarian, etc.)
- Time-limited role assignments with expiration
- Comprehensive audit logging
- Privacy flag system for conflict detection

## Database Architecture

The normalized schema consists of **31 tables** organized into logical domains:

```
├── User Management          ├── Genealogical Core
│   ├── User                 │   ├── Person
│   ├── Registered_User      │   ├── Relationship
│   ├── Account              │   ├── Family_Tree
│   ├── Role                 │   ├── TreeMembership
│   ├── Permission           │   └── Life_Event
│   └── UserRole             │
│                            ├── Evidence & Records
├── DNA & Health             │   ├── Source_Citation
│   ├── DNA_Analysis         │   ├── Document_Archive
│   ├── Ethnicity            │   ├── Historical_Record
│   ├── Ethnicity_Region     │   ├── Census_Record
│   └── Medical_History      │   └── Documented_Person
│                            │
├── Research Tools           └── Supporting Data
│   ├── Research_Log             ├── Location
│   ├── Research_Note            ├── Migration_Path
│   ├── Story_Archive            ├── Education_History
│   └── Photo_Collection         ├── Military_Service
│                                └── Occupation_History
```

### Design Highlights
- **Normalized to 3NF** with strategic denormalization for performance
- **ISA relationships** for user specialization (User → Registered_User)
- **Recursive relationships** for migration path tracking
- **Many-to-many associations** with junction tables
- **Cascading referential integrity** for data consistency
- **Strategic indexing** on frequently queried columns

## Technology Stack

| Category | Technologies |
|----------|-------------|
| **Database** | MySQL (InnoDB), MySQL Workbench |
| **Backend** | Python 3, Custom ORM Implementation |
| **Libraries** | mysql-connector-python 8.0.27, pytest 6.2.5 |
| **Design Tools** | Draw.io (EER Diagrams), MySQL Workbench (Forward Engineering) |

## SQL Implementation

The database implements advanced SQL features for business logic:

### Triggers
- Automatic timestamp management
- Data validation on insert/update
- Audit trail generation
- Relationship integrity enforcement

### Stored Procedures
- Complex genealogical queries with IN/OUT parameters
- Batch operations for data maintenance
- Research session management
- Duplicate detection workflows

### User-Defined Functions
- Age calculations from birth/death dates
- Relationship degree computations
- Privacy level evaluations
- Data quality scoring

### Scheduled Events
- Automated maintenance tasks
- Session cleanup routines
- Data integrity checks

## ORM Implementation

A custom Python ORM provides programmatic database access:

```python
# Model definition example
class Person(Model):
    __tablename__ = 'Person'

    person_id = Column(Integer, primary_key=True)
    first_name = Column(String(50))
    last_name = Column(String(50))
    birth_date = Column(Date)

# CRUD operations
person = Person(first_name="John", last_name="Doe")
session.add(person)
session.commit()

# Query filtering
results = session.query(Person).filter(Person.last_name == "Doe").all()
```

**ORM Features:**
- Model class definitions mapping to database tables
- Full CRUD operation support
- Query filtering and expression building
- Lazy-loaded relationship handling
- Automated table creation from models
- Comprehensive unit test coverage

## Project Structure

```
GeneTrackDB/
├── milestones/
│   ├── milestone1/          # Requirements & Conceptual Design
│   │   ├── eer_diagram.drawio
│   │   └── files/
│   │
│   ├── milestone2/          # Normalization & Schema Design
│   │   ├── schema.sql
│   │   ├── inserts.sql
│   │   └── eer_normalized.drawio
│   │
│   ├── milestone3/          # Business Requirements Implementation
│   │   ├── triggers.sql
│   │   ├── procedures.sql
│   │   ├── functions.sql
│   │   └── events.sql
│   │
│   ├── milestone4/          # ORM Implementation
│   │   ├── models/
│   │   ├── orm/
│   │   └── tests/
│   │
│   └── milestone5/          # AI Schema Comparison
│       └── ai_generated_schema.sql
│
└── README.md
```

## Getting Started

### Prerequisites
- MySQL 8.0+
- Python 3.8+
- pip (Python package manager)

### Database Setup
```bash
# Create the database
mysql -u root -p -e "CREATE DATABASE genetrackdb;"

# Import schema
mysql -u root -p genetrackdb < milestones/milestone2/schema.sql

# Load sample data
mysql -u root -p genetrackdb < milestones/milestone2/inserts.sql
```

### ORM Setup
```bash
# Install dependencies
pip install mysql-connector-python==8.0.27 pytest==6.2.5

# Run tests
pytest milestones/milestone4/tests/
```

## Entity Relationship Diagram

The database design follows Crow's Foot notation with:
- Strong and weak entity sets
- Identifying and non-identifying relationships
- Cardinality constraints (1:1, 1:N, M:N)
- Participation constraints (total/partial)

*See `milestones/milestone1/` for the complete EER diagram.*

## Development Process

This project was developed iteratively across five milestones:

1. **Requirements & Conceptual Design** — Functional/non-functional requirements, EER diagram
2. **Normalization & Schema Design** — 3NF normalization, forward engineering
3. **Business Requirements** — Triggers, stored procedures, functions, events
4. **ORM Implementation** — Python ORM with models, CRUD, and testing
5. **AI Comparison** — Schema comparison with AI-generated alternatives

## Authors

- **Michael Thompson** — [GitHub](https://github.com/michaelt-04)
- **Joseph H Bae** — [GitHub](https://github.com/Jbae04)

---

*Developed as part of CSC 675/775 Database Systems at San Francisco State University*
