# Milestone 2: Database Normalization and Schema (20 points)

In this milestone, students will use the technical information from Milestone 1 to model, normalize, and create the database schema for their project.

## Milestone 2: Table of Contents

1. [Database Normalization](#head1)
2. [Database Schema](#head2)
3. [Grading Rubrics](#head3)
4. [Submission Guidelines](#head4)

---

## <a id="head1"></a> Database Normalization (15 points)

Normalization is a crucial process for reducing data redundancy and improving database integrity. However, it can sometimes impact performance, so balance is key. In this section, you will apply normalization to your EER and entity descriptions from Milestone 1. You must normalize your tables to at least 1NF, 2NF, and 3NF, if needed.

Students must analyze and refine their EER into well-structured, normalized relations that reduce redundancy and preserve data integrity.

### Steps

1. **Use your EER and Entity Descriptions from Milestone 1**  
   Begin by identifying the entity sets you defined earlier.

2. **Normalize to 1NF (First Normal Form)**  
   - Ensure each column contains only atomic (indivisible) values. No repeating groups. A primary key must exist for each table.  
   - **Example**: If you have a non-key column "Address" with multiple values in one row, it violates 1NF. Split them into separate rows or use a related table.

3. **Normalize to 2NF (Second Normal Form)**  
   - Ensure every non-key attribute is fully dependent on the entire composite key (no partial dependencies).  
   - **Example**: If you have a composite key of `StudentID` and `CourseID`, and a non-key attribute like "StudentName" depends only on `StudentID`, it violates 2NF. Move "StudentName" to its own table.

4. **Normalize to 3NF (Third Normal Form)**  
   - Ensure there are no transitive dependencies (no non-key attribute should depend on another non-key attribute).  
   - **Example**: If "InstructorEmail" depends on "InstructorName", and "InstructorName" depends on `CourseID`, this is a transitive dependency. Create a separate table for the instructor.

### Extra Credit Opportunity: BCNF and Fourth Normal Form (4NF)

Students interested in going further may apply **BCNF** or **4NF** to relevant parts of their schema.  
**4NF** should only be applied to tables where multivalued dependencies exist.

**Note**: This task is **optional** and will not affect your core milestone grade. It is intended to challenge students who want to go beyond the requirements.

---

## <a id="head2"></a> Database Schema (5 points)

In this section, you will apply either **Forward Engineering** or **Reverse Engineering** to create your database schema. Your schema should reflect the normalization steps completed above.

### 1. (3 points) Choose one of the following engineering processes

**Forward Engineering (MySQL Workbench)**  
- Use MySQL Workbench to implement your normalized schema.  
- Use your EER diagram as a reference to build tables, then export the SQL script.  
- **Example**: For a `Students` table, define attributes like `StudentID`, `StudentName`, `DOB` in MySQL Workbench, and generate the corresponding SQL.

**Reverse Engineering (Datagrip or MySQL Workbench)**  
- Start by creating the schema and tables directly in a database (e.g., using SQL).  
- Then use a tool like Datagrip to reverse engineer an EER diagram from that existing schema.  
- **Example**: If you have already implemented your schema for `Courses`, `Instructors`, and `Enrollments`, import that database into Datagrip to generate the EER.

**Important**: If your diagram is unreadable, incomplete, or visually unclear, **no credit will be given**.

Below is an example of a schema diagram created using MySQL Workbench:

<img src="../res/schema.png" alt="Database Schema Diagram"/>

---

### Generate SQL Schema

- Based on the process above, generate a SQL file named `schema.sql` with all your schema code: `CREATE DATABASE`, `CREATE TABLE`, etc.

---

### 2. (2 points) Populating Your Database


Before proceeding, ensure your database schema runs without errors.

**Important:** For this step, you are allowed to use AI tools (e.g., ChatGPT):

- Provide your database schema `schema.sql` to ChatGPT.
- Ask it to generate a file named `inserts.sql` with sample data to populate your tables.
- Run the `inserts.sql` script against your database to confirm it works as expected.
- **Important:** Your `inserts.sql` script must begin with the following line:  
  
  ```sql
  USE [your database name here];
  -- All your inserts next.
  ```


---

## List of Contributions

**Important:** This section must be completed only by students working in groups.

+ Each student who contributed to this milestone must describe their individual contributions in a file `contributions.md` file. This includes any work on schema design, ORM testing, AI prompts, documentation, or coding.

+ Be specific. Vague descriptions (e.g., “worked on the code” or “helped with testing”) will not be accepted. Your statements will be verified against your commit history and GitHub activity.

+ Failure to provide a clear and accurate list of contributions will result in a non-satisfactory grade for this milestone.

+ If you experienced any challenges or conflicts with a team member, you are welcome to speak with me during office hours to discuss the situation confidentially.

---

# <a id="head3"></a> Grading Rubrics

> **Grading rubrics are applied consistently to ensure fairness for all students. Every student's work is evaluated according to the same criteria outlined in the rubrics. This approach helps maintain objectivity and transparency in the grading process.**

The following grading rubrics will be used by the TA and instructor to evaluate the work submitted for this milestone:

### 1. **Completion of Sections**

- All sections of this milestone must be fully completed.  
- Incomplete work or assignments that do not follow the submission guidelines will receive a non-passing grade. No exceptions.

### 2. **AI Detection**

- Work flagged by our AI detection tools will receive a temporary grade of zero until the issue is reviewed.  
- The **only exception** is the `inserts.sql` script, which may be generated using AI tools.  
- If there is compelling evidence that other parts of the milestone were created using AI tools such as ChatGPT, the matter will be handled according to university policies on academic dishonesty.


### 3. **Final Grades**

- Grades will not be changed unless a grading error occurred.  
- Refer to the syllabus for the official grade appeal process.

### 4. **Late Submissions**

- Late work will not be accepted, except for students with documented accommodations through the DPRC.

---

### Detailed Section Grading

TAs will use the following point deductions to grade each section:

#### Database Normalization (15 points)

Normalization is a critical part of this milestone and will be graded strictly.

- (-15 points) No work or incomplete submission  
- (-3 points) 1NF not applied correctly  
- (-3 points) 2NF not applied correctly  
- (-3 points) 3NF not applied correctly  
- (-3 points) Normalization skipped for tables that required it  
- (-3 points) Unnecessary normalization applied to tables that were already normalized

#### EER and Database Schema (5 points)

- (-3 points) Diagram representing the database schema is missing or incomplete  
- (-1 point) `schema.sql` is missing, incomplete, or produces errors when executed  
- (-1 point) `inserts.sql` is missing, incomplete, or produces errors when executed

#### Extra Credit Opportunity

- (+2 points) For correctly applying BCNF and/or 4NF normalization to relevant tables in the schema

---

# <a id="head4"></a> Submission Guidelines

Please follow these submission guidelines carefully to receive full credit for this milestone:

- **PDF Submission**  
  Upload a file named `m2.pdf` to this directory.  
  This file must contain your full Milestone 2 deliverables, including any revised content from Milestone 1.  
  Only PDF files will be accepted. Submissions in other formats will not be graded.

- **Files Directory**  
Create a `files` directory and upload the following individual files:
  - `schema.sql` (needs to be normalized already)
  - `inserts.sql`
  - `eer_normalized.drawio`
  - `eer_normalized.png` (or a readable screenshot version)

  The `eer_normalized.png` (or screenshot) must be embedded in your `m2.pdf` document as part of a clearly labeled section.

- **Group Contributions**  
  If you worked in a group, include a `contributions.md` file where each member explains their individual contributions in detail.

> **These submission guidelines are essential to ensure fair and consistent grading for everyone. Failure to follow these instructions may result in a significant deduction of points.**

---

Good luck, everyone!
