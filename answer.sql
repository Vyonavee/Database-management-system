-- Create the database
CREATE DATABASE student_records;
USE student_records;

-- Table: Departments
CREATE TABLE departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- Table: Students
CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male', 'Female') NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    CONSTRAINT fk_student_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE SET NULL
);

-- Table: Lecturers
CREATE TABLE lecturers (
    lecturer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INT,
    CONSTRAINT fk_lecturer_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE SET NULL
);

-- Table: Courses
CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(10) NOT NULL UNIQUE,
    department_id INT,
    lecturer_id INT,
    CONSTRAINT fk_course_department
        FOREIGN KEY (department_id) REFERENCES departments(department_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_course_lecturer
        FOREIGN KEY (lecturer_id) REFERENCES lecturers(lecturer_id)
        ON DELETE SET NULL
);

-- Table: Enrollments (many-to-many relationship)
CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT fk_enrollment_student
        FOREIGN KEY (student_id) REFERENCES students(student_id)
        ON DELETE CASCADE,
    CONSTRAINT fk_enrollment_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
        ON DELETE CASCADE,
    UNIQUE (student_id, course_id) -- prevent duplicate enrollments
);

-- Insert sample departments
INSERT INTO departments (department_name) VALUES
('Computer Science'),
('Business Administration'),
('Education'),
('Engineering');

-- Insert sample lecturers
INSERT INTO lecturers (first_name, last_name, email, department_id) VALUES
('Grace', 'Njeri', 'grace.njeri@uni.ac.ke', 1),
('James', 'Kamau', 'james.kamau@uni.ac.ke', 2),
('Mary', 'Nyambura', 'mary.nyambura@uni.ac.ke', 3),
('Daniel', 'Ochieng', 'daniel.ochieng@uni.ac.ke', 4);

-- Insert sample courses
INSERT INTO courses (course_name, course_code, department_id, lecturer_id) VALUES
('Database Systems', 'CS101', 1, 1),
('Principles of Management', 'BA201', 2, 2),
('Educational Psychology', 'ED301', 3, 3),
('Thermodynamics', 'EN401', 4, 4);

-- Insert sample students
INSERT INTO students (first_name, last_name, dob, gender, email, department_id) VALUES
('Brian', 'Kamau', '2001-05-14', 'Male', 'brian.kamau@student.ac.ke', 1),
('Cynthia', 'Njeri', '2000-11-22', 'Female', 'cynthia.njeri@student.ac.ke', 2),
('Patrick', 'Ochieng', '1999-09-10', 'Male', 'patrick.ochieng@student.ac.ke', 3),
('Lucy', 'Nyambura', '2002-01-30', 'Female', 'lucy.nyambura@student.ac.ke', 4);

-- Insert sample enrollments
INSERT INTO enrollments (student_id, course_id) VALUES
(1, 1), -- Brian -> Database Systems
(2, 2), -- Cynthia -> Management
(3, 3), -- Patrick -> Educational Psychology
(4, 4), -- Lucy -> Thermodynamics
(1, 2), -- Brian also takes Management
(2, 1); -- Cynthia also takes Database Systems
