# Milestone 1: Database Requirements & Conceptual Design (25 points)

The goal of this milestone is to create a detailed technical document that outlines the initial design and structure of your database system. In this milestone, we will focus on understanding the client's or user's needs. These needs will be turned into use cases that engineers can work with, which will then help define the database requirements. Keep in mind that this document will be read by both technical and non-technical team members, such as CEOs, CTOs, Project Managers, Founders, Engineers, and Testers.

In this milestone, extensive research is expected. It is essential for students to thoroughly research their chosen database topic to create good use cases that will define the services your database system will provide to the end user. See also the examples provided in class for guidance.

## Milestone 1: Table of Contents

1. [Cover Page](#head1)
2. [Table of Contents](#head2)
3. [Project Description](#head3)
4. [Functional Database Requirements](#head4)
5. [Non-Functional Database Requirements](#head5)
6. [Conceptual Design: Enhanced Entity-Relationship Diagram (EER)](#head6)
7. [Entity Set Description](#head7)
8. [Grading Rubrics](#head8)
9. [Submission Guidelines](#head9)

---

## <a id="head1"></a> Cover Page

Your document's cover page should include the title of your project (e.g., Library Management System), your name, student ID, GitHub username, and a version history table like the example shown below.

| Milestone | Date Submitted |
|----------|----------------|
| M1       | MM/DD/YYYY     |

---

## <a id="head2"></a> Table of Contents

A technical document like this one is read by both technical and non-technical people, such as CEOs, founders, and engineers. Some readers may want to quickly access specific sections of this milestone and skip others. Including a table of contents with clickable links and page numbers will help them navigate the document more easily.

Below you can find a snapshot example:

```
               Table of Contents
             
1. Cover page                                 page 1 
2. Table of Contents                          page 2 
3. Project Description                        page 3
4. Functional Requirements                    pages 4-8
5. Non-Functional Requirements                pages 8-12
```
---

## <a id="head3"></a> Project Description (1 point)

In this section, you will create a comprehensive description of your database system project idea. Keep in mind that this is a high-level overview, as the full scope of your database system is not yet defined. Use the following guidelines to write your product description in paragraph form.

+ Describe the motivations for creating this database system and the problems you aim to solve (high level only).  
+ Provide a high-level, non-technical description of your database system.  
+ Describe the unique features (high level only) you plan to implement in your database system based on your research. Include features that exist in other similar database systems that you will improve in your system.  
+ Name at least two existing software tools or products currently on the market that would benefit from using your database system. Explain in detail why they would benefit.

---

## <a id="head4"></a> Functional Database Requirements (1 point)

Functional requirements focus on the services provided to meet the needs of the database users.

These are the hard constraints students must meet in this section:

+ Students MUST provide at least 20 entities.  
+ Every entity must contain at least 3 functional requirements.  
+ All the functional requirements must be grouped by the entity that performs the action.  
+ Students must cover in their functional requirements the following entity relationships:
  + Many-to-Many  
  + One-to-One  
  + Many-to-One  
  + One-to-Many  
  + ISA  
  + Aggregation  
  + Recursive

The following are examples of functional database requirements for a library database management system.

    1. User 
        1.1 A user shall create at most one account
        1.2 A user shall have a unique tracking id
        1.3 A user, without an account, shall have no specific role assigned in this system.
    
    2. Registered User
        2.1 A registered user is also a user
        2.2 A registered user has one account
        2.3 A registered user shall be able to check out multiple books at a time
        2.4 A registered user shall have at least one role in the system
        2.5 A registered user shall have a unique user id
        2.6 A registered user shall have at most one unique email 
        2.7 A registered user shall have a first name
        2.8 A registered user shall have a last name
        2.9 A registered user shall have a full name.
        2.10 A registered user shall have a phone number
        2.11 A registered user shall have only one address
        2.12 A registered user shall have an age

    3. Account 
        3.1 An account shall be owned by only and only one user.
        3.2 An account shall have an account id
        3.3 An account shall have a creation date 
        3.4 An account shall have a state to define whether the account has been validated or not
  
    4. Book 
        4.1 A book shall have a unique ISBN 
        4.2 A book shall have a title
        4.3 A book shall have an author
    
    5. Role
        5.1 A role shall be linked to many users.  
        5.2 A role shall have a unique id.
        5.3 A role shall have a type (admin, librarian manager, librarian or customer)

    6. Address
        6.1 An address shall be shared my many users 
        6.2 An address shall have a unique address id  
        6.3 An address shall have a street 
        6.4 An address shall have an apartment or house number 
        6.5 An address shall have an assigned zip code
        6.6 An address shall belong to a city 
        6.7 An address shall belong to a state 
        6.8 An address shall belong to a country

---

## <a id="head5"></a> Non-functional Database Requirements (1 point)

Non-functional database requirements focus on the constraints and properties of the database system. These requirements are grouped by categories (for more details, refer to your class notes and slides).

Students MUST provide at least three non-functional requirements for each of the following categories:

+ Performance  
+ Security  
+ Scalability  
+ Capability  
+ Environmental  
+ Coding Standard  
+ Storage  
+ Privacy  

The following are some examples of non-functional requirements for the categories of Performance, Storage, and Security:

     1. Performance 
         1.1 The database system shall support concurrent transactions. 
         
     2. Storage 
         2.1 The database system shall assign 10 MB of memory per table.
         2.2 The database system should support persistent storage
         
     3. Security
         3.1 Only encrypted passwords shall be supported by the database system 
         3.2 All the values inserted into the database shall be consistent with their attribute's datatype and domain. 
         3.2 The database shall be automatically backed up everyday at 11:59 pm. 

---

# <a id="head6"></a> Conceptual Design: Enhanced Entity-Relationship Diagram (EER) (20 points)

Create an Enhanced Entity-Relationship Diagram (EER) that represents the conceptual, high-level design of your relational database system.  
Your diagram must include entities, relationships, attributes, and, where appropriate, enhanced features such as specialization/generalization (ISA), weak entities, strong entities, and all the components covered in class.

This EER must be created using a software tool that supports diagram creation. For this section, you ***MUST*** use [draw.io](https://www.draw.io).  
***Note: Hand-drawn diagrams are not allowed.***

> **Note:** As discussed in class, there are several notations used for conceptual modeling. The two most popular are Chen’s notation and Crow’s Foot notation. While Chen’s notation is still common in academic texts, it is rarely used in the software industry. In this class, we will use **Crow’s Foot notation**, as it has become the standard for modern relational database design.

### Recommended Sequence of Work

To organize your modeling process and ensure a well-structured design, follow this two-step approach:

1. **Start with a Basic ERD**  
   Focus on identifying entities, relationships, and attributes using basic ER modeling concepts. This step helps clarify the core structure of your data before adding complexity.

2. **Refine into an Enhanced EER**  
   Extend your ERD by incorporating enhanced features such as ISA hierarchies, weak entities, and any special constraints. This final EER will represent the complete conceptual model of your database.

> **You are only required to submit the final EER**, but following this sequence is highly recommended to improve design clarity and avoid rework later.

Once your EER is complete, save it as `eer.drawio` and upload it to this directory.  
Additionally, your diagram must be exported (e.g., PDF, PNG, JPG) and embedded in the technical document for Milestone 1.  
Screenshots are acceptable if they are readable and high quality.

> **If we cannot read your EER diagram, eer.drawio file is not submitted, or your EER includes fewer than 20 entities, you will receive no credit for this section. No exceptions!**

Here’s an example of how to create an EER based on the functional requirements provided in Section IV of Milestone 1:

<img src="../res/eer.png" alt="EER"/>


---

## <a id="head7"></a> Entity Set Description (2 points)

This section **MUST** be completed after you complete your ERD because most of the associative entity sets will be 
identified only when the ERD is being implemented. 

When describing your entity sets keep in mind the following policies: 

 - Clearly state whether they are strong or weak 
 - Each entity set must have all the key attributes and at least three non-key attributes. 
 + The attributes must be defined by their domain and type. Below are examples of entity descriptions. 
 + Associative entities must have meaningful names (e.g., avoid names like 'has') include attributes that provide meaningful information to the user, not just keys.

Here’s an example of how to describe several entity sets based on the functional requirements 
provided in Section IV of Milestone 1:

    1. User (Strong)
      • track_id: strong key, numeric
   
    2. RegisteredUser (Weak)
      • user_id: numeric, primary key
      • email: alphanumeric, unique key
      • address: numeric, foreign key (references Address entity set)
      • name: alphanumeric
      • lastname: alphanumeric
      • fullname: alphanumeric, auto-generated
      • phone_number: alphanumeric, composite and multi-value
      • dob: date, composite
      • age: numeric, derived
 
    3. Address (Strong)
      • address_id: numeric, primary key
      • street: alphanumeric
      • number: numeric 
      • zipcode: numeric 
      • city: alphanumeric
      • state: alphanumeric 
      • country: alphanumeric 
      
    4. Account (Weak)
      • account_id: numeric, primary key 
      • user_id: numeric, primary key and foreign key (references RegisteredUser entity set)
      • created_at: date-time, composite
      • is_validated: BOOLEAN

    5. Book (Strong)
      • ISBN: alphanumeric, primary key
      • title: alphanumeric
      • author: alphanumeric, composite

    6. Role (Strong)
      • role_id: numeric, primary key
      • type: alphanumeric (Admin, Librarian Manager, Librarian or Customer)

    7. UserRole (Associative)
      • userole_id: numeric, primary key
      • user_id: numeric, composite primary key and foreign key (references RegisteredUser entity set)
      • role_id: numeric, composite primary key and foreign key (references Role entity set)
      • expires: date, composite 
      
    8. BookCheckout (Associative)
      • checkout_id: numeric, primary key
      • book_id: alphanumeric, composite primary key and foreign key (references the Book entity set)
      • user_id: numeric, composite primary key and foreign key (references the RegisteredUser entity set)
      • return_date: date, composite
      • amount_fined: numeric

***Note: Give meaningful names to your entities and attributes. For example, 'rid' is not an appropriate attribute name for the role ID.***

--- 

## List of Contributions

**Important:** This section must be completed only by students working in groups.

+ Each student who contributed to this milestone must describe their individual contributions in a file `contributions.md` file. This includes any work on schema design, ORM testing, AI prompts, documentation, or coding.

+ Be specific. Vague descriptions (e.g., “worked on the code” or “helped with testing”) will not be accepted. Your statements will be verified against your commit history and GitHub activity.

+ Failure to provide a clear and accurate list of contributions will result in a non-satisfactory grade for this milestone.

+ If you experienced any challenges or conflicts with a team member, you are welcome to speak with me during office hours to discuss the situation confidentially.

--- 

# <a id="head8"></a> Grading Rubrics

The following grading rubrics will be used by the TA and the instructor to evaluate the work submitted for this milestone:

### 1. ***Completion of Sections***

+ All sections must be fully completed. Incomplete work or failure to follow the submission guidelines will result in a non-passing grade for this milestone. No exceptions.

### 2. ***AI Detection***

+ Work flagged by AI detection tools will receive a temporary grade of zero until reviewed.  
+ If there is compelling evidence that the work was generated by tools like ChatGPT, academic honesty policies will be followed.

### 3. ***Final Grades***

+ Grades will not be changed unless the TA or instructor made a grading error. See the course syllabus for grade appeal policies.

### 4. ***Late Submissions***

+ Late work is not accepted. No exceptions.

---

## Detailed Section Grading

TAs will use the following rubrics to evaluate each section of the milestone.

### Cover Page and Table of Contents

+ Must be fully completed.  
+ If incomplete, you will receive a reminder to correct it in the next milestone (no point deduction for this milestone).

---

### Project Description (1 point)

+ (-1 point) No work or incomplete submission  
+ (-0.5 points) Missing clear motivation or context based on your research  
+ (-0.5 points) Missing unique features (high level only)

---

### Functional Database Requirements (1 point)

+ (-1 point) No work or incomplete submission  
+ (-0.5 points) Fewer than 20 entities, or entities with fewer than 3 functional requirements  
+ (-0.5 points) Missing or inconsistent use of required cardinalities (e.g., many, one, at least one)

---

### Non-Functional Database Requirements (1 point)

+ (-1 point) No work or incomplete submission  
+ (-0.5 points) Requirements not grouped by category, or missing required categories  
+ (-0.5 points) Any category includes fewer than 3 non-functional requirements

---

### Conceptual Design: ERD & EER (20 points)

> **Important:** The EER must be based on your functional and non-functional requirements. If those sections are incomplete, this section will automatically receive an unsatisfactory grade regardless of effort.

- (-20 points) for any of the following:
  - No submission or incomplete work  
  - Submission is not an EER (e.g., schema diagram instead), or the diagram contains components that were not covered in class. 
  - EER is based on a different topic than previous sections  
  - AI-generated diagrams (easily identifiable; do not risk it)  
  - Missing the `eer.drawio` file  

- (-2 points) Missing any of the following relationships:
  - Many-to-Many  
  - One-to-Many or Many-to-One  
  - One-to-One  
  - ISA (generalization and specialization)  
  - Aggregation  
  - Recursive  

- (-2 points) Frequent errors in entity classification (e.g., weak entity labeled as strong) or missing relationship connectors (e.g., two entities joined directly without a relation node)  

- (-1 point) Missing entities (fewer than 20)  

- (-1 point) Frequent errors in key attribute placement or missing key indicators (PK, FK, UQ)

> **Note:** The term “frequent” is left to the discretion of the grader. A recurring mistake will result in a deduction.

---

### Entity Set Description (2 points)

+ (-2 points) No work or incomplete submission  
+ (-0.5 point) Entity type (strong/weak) not defined  
+ (-0.5 point) Attribute domains or types not clearly stated  
+ (-0.5 point) Fewer than three attributes for multiple entities, or poorly named associative entities  
+ (-0.5 point) Key attributes (PK, FK, UQ) are not clearly defined

---



### Extra Credit Opportunity (up to 3 points)

+ (+3 points) For exceptional work in the EER design  
+ Bonus points are awarded at the discretion of the instructor and TAs

---

> **Grading rubrics are applied consistently to ensure fairness for all students. Every submission is evaluated using the same criteria. This approach ensures objectivity and transparency in the grading process.**

   
## <a id="head9"></a> Submission Guidelines

Please follow these submission guidelines carefully to ensure full credit for this milestone:

- **PDF Submission**  
  Submit a file named `m1.pdf` to this directory. This document must include:
  - All required milestone sections, clearly organized
  - Your EER diagram embedded as an image (exported from draw.io)
  - Any relevant screenshots (if applicable)

- **EER File Submission**  
  Upload your original EER diagram source file named `eer.drawio`.  
  This file must open correctly in draw.io and will be used to verify authorship.

- **Group Contributions**  
  If you worked in a group, include a `contributions.md` file where each member explains their individual contributions in detail.

> **Note:** Submissions that are incomplete, do not meet formatting requirements, or are missing required files will not be graded. Late work will not be accepted under any circumstances.