# 🎓 Student Records Database Management System

## 📌 Objective
This project demonstrates how to **design and implement a relational database** in MySQL.  
The use case chosen is a **Student Records Management System**, which tracks students, courses, and their enrollments.  

---

## 🏗️ Database Design
The database has the following tables:

1. **students**
   - Stores details about students.  
   - Columns: `student_id`, `first_name`, `last_name`, `date_of_birth`, `email`.  

2. **courses**
   - Stores information about available courses.  
   - Columns: `course_id`, `course_name`, `credits`.  

3. **enrollments**
   - A junction table that links students and courses.  
   - Handles the **many-to-many relationship** (a student can take many courses, and a course can have many students).  
   - Columns: `enrollment_id`, `student_id`, `course_id`.  

---

## 🔑 Constraints
- **PRIMARY KEY** ensures uniqueness of each record.  
- **FOREIGN KEY** enforces valid references between students and courses.  
- **NOT NULL** prevents empty/invalid entries.  
- **UNIQUE** makes sure emails are not duplicated.  

---

## 📂 Example Data
Sample students:

| student_id | first_name | last_name  | date_of_birth | email                  |
|------------|------------|------------|---------------|------------------------|
| 1          | Brian      | Kamau      | 2000-05-14    | brian.kamau@example.com|
| 2          | Cynthia    | Njeri      | 1999-08-22    | cynthia.njeri@example.com|
| 3          | Patrick    | Ochieng    | 2001-02-10    | patrick.ochieng@example.com|
| 4          | Lucy       | Nyambura   | 2000-11-30    | lucy.nyambura@example.com|

Sample courses:

| course_id | course_name              | credits |
|-----------|--------------------------|---------|
| 1         | Database Systems         | 3       |
| 2         | Principles of Management | 4       |
| 3         | Educational Psychology   | 3       |
| 4         | Thermodynamics           | 5       |

Sample enrollments:

| student_id | course_id |
|------------|-----------|
| 1          | 1         |
| 2          | 2         |
| 3          | 3         |
| 4          | 4         |
| 1          | 2         |
| 2          | 1         |

---

## 🖥️ SQL Example
To insert an enrollment:
```sql
INSERT INTO enrollments (student_id, course_id) VALUES (1, 1);
This means: Brian Kamau (student 1) is enrolled in Database Systems (course 1).

🚀 How to Use

Run the .sql file in your MySQL environment.

The script will:

Create the database.

Create tables with relationships.

Insert sample data.

Run queries to test and explore the data.