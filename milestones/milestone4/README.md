# Milestone 4: ORM Tool Implementation (25 points)

In this milestone, you'll build an **Object-Relational Mapping (ORM)** tool from scratch in Python (or your preferred language). ORMs are critical in modern backend development, providing a clean and powerful way to interact with databases through objects instead of raw SQL.

> All examples are in Python but can be translated to other languages. We will have a demo ORM lecture in class when this milestone is assigned

---

## Why ORMs Matter

ORMs are a standard in backend development for several reasons:

1. **SQL Abstraction** – Focus on logic, not low-level syntax.
2. **Maintainability** – Schema changes are easier to manage.
3. **Readability** – Code is cleaner and object-oriented.
4. **Portability** – Swap databases (e.g., MySQL → PostgreSQL) with minimal changes.
5. **Security** – ORMs reduce risk of SQL injection by managing inputs safely.

Understanding how ORMs work under the hood is a valuable industry skill. You’ll not only be better at using ORMs but also at debugging, optimizing, and extending them.

---

## Objectives

1. Map database tables to model classes.
2. Implement basic CRUD operations.
3. Build a query interface to allow flexible filtering.
4. Handle relationships (e.g., One-to-Many, Many-to-Many).
5. Build a reusable and extendable database interaction layer.

---

## Project Setup

### 1. IDE Setup

- Use your preferred IDE (we recommend PyCharm).
- Clone the milestone repository.
- Ensure your project structure looks like this:

```bash
/orm_project
├── /models
│   └── models.py
├── /orm
│   ├── __init__.py
│   ├── base.py
│   ├── columns.py
│   ├── datatypes.py
│   ├── dbconnectors.py
│   ├── migrations.py
├── __init__.py
├── requirements.txt
├── tests.py

```

### 2. **Install Required Dependencies**

- Install all the required dependencies using:

```bash 

pip install -r requirements.txt

```

### 3. **Implementation**

- Complete all `TODO` methods in the following files:
  - `base.py`
  - `columns.py`
  - `datatypes.py`
  - `migrations.py` *(optional, for extra credit)*

We’ll cover ORM concepts in an upcoming lecture to help you get started.

---

### 4. **Models**

- After finishing the core implementation, create your model classes in `models.py`.
- Models should represent the key tables from your previously designed schema.
- These models abstract away SQL and allow developers to interact with data through high-level methods.
- Delete the two example models after implementing your own.
- All models must inherit from the base class in `base.py`.

---

### 5. **Testing**

- Use the `tests.py` file to validate the logic and functionality of your models.
- The file includes sample tests—replace them with tests relevant to your own models and database.

Your test cases should cover the following:

- **Read**: Retrieve existing data from your database using your models.  
  
  Example:
  ```python
    user = User.get(id=1)
    print(user)
  ``` 
- **Create:** Insert new entities into your database using your models.
  
  Example:
  ```python
   new_user = User(name='Jose', role='SW Engineer')
   new_user.save()

  ```
- **Update:** Modify attributes of an existing record and save the changes.
  
  Example:
  ```python
   new_user.role = 'SFSU Instructor'
   new_user.save()

  ```
- **Read All:** Return and display all records from one or two of your most important tables.
 
  Example:
  ```python
   users = User.getall()
   print(users)

  ```
- **Model-Based Table Creation:** Use your model definition to create the corresponding table in the database if it does not already exist.

  
  Example: If the Review table is not in the database, but the Review model exists:
  ```python
   Review.create()

  ```
  
- **Filtering Data:** Retrieve existing data from your database using filtering by any of the existing attributes or expressions (or many of them) 
  
  Example: 
  ```python
   reviews = Review.filter_by(rating=5, matches=["awesome", "easy to use"])
  ```

- **Lazy Relationships:** Test your lazy relationships implemented in your models 
  
  Example: 
  ```python
   product = Product.get(id=1)
   reviews = product.reviews # retrieves all the reviews for this specific product
   print(reviews)
  ```

**Important:** Ensure your models are thoroughly tested and perform without errors. Meaningful print statements or assertions are encouraged.

---

### 6. **Migrations (Optional, +2 Extra Credit)**

- Migrations allow your ORM to version-control schema changes (e.g., adding or altering tables).
- If you choose to implement `migrations.py`, make sure:
  - Migrations are created when the schema changes.
  - You test this functionality in `tests.py`.

---



## List of Contributions

**Important:** This section must be completed only by students working in groups.

+ Each student who contributed to this milestone must describe their individual contributions in a file `contributions.md` file. This includes any work on schema design, ORM testing, AI prompts, documentation, or coding.

+ Be specific. Vague descriptions (e.g., “worked on the code” or “helped with testing”) will not be accepted. Your statements will be verified against your commit history and GitHub activity.

+ Failure to provide a clear and accurate list of contributions will result in a non-satisfactory grade for this milestone.

+ If you experienced any challenges or conflicts with a team member, you are welcome to speak with me during office hours to discuss the situation confidentially.

---

## Grading Rubric

| File           | Deductions                                                                               |
|----------------|------------------------------------------------------------------------------------------|
| No submission  | -20 points for no submission                                                             |
| `columns.py`   | -0.5 points per incomplete method (up to -2 points)                                      |
| `datatypes.py` | -0.5 points per incomplete method (up to -2 points)                                      |
| `base.py`      | -0.5 points per incomplete method (up to -5 points)                                      |
| `models.py`    | -1 point per model, at the discretion of the TA, if a very important model was missed    |
| `tests.py`     | -1 point per untested or incorrectly tested model feature. Please include all the tests. |
| Extra Credit   | +2 points for complete and tested implementation of migrations                           |

> Grading is consistent and based on this rubric to ensure fairness and transparency for all students.

---

## Submission Guidelines

- **Upload all required files with all your work implemented to this milestone directory.**
- **Group Contributions:** If you worked in a group, include a `contributions.md` file where each member explains their individual contributions in detail.

> Following these instructions is critical. Misplaced or incomplete submissions may receive major point deductions.

---

Good luck! everyone!
