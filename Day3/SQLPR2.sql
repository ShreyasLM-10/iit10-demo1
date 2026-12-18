create database mern;

use mern;

CREATE TABLE departments (
    dept_id INT(3),
    dept_name VARCHAR(30) NOT NULL,
    building VARCHAR(20) DEFAULT 'Main Block',

    CONSTRAINT pk_departments PRIMARY KEY (dept_id),
    CONSTRAINT uq_dept_name UNIQUE (dept_name)
);

show  tables;

CREATE TABLE students (
    student_id INT(5),
    full_name VARCHAR(50) NOT NULL,
    email VARCHAR(60),
    cgpa DECIMAL(3,2),
    admission_date DATE NOT NULL,
    dept_id INT(3),

    CONSTRAINT pk_students PRIMARY KEY (student_id),
    CONSTRAINT uq_student_email UNIQUE (email),
    CONSTRAINT chk_student_cgpa
        CHECK (cgpa BETWEEN 0.00 AND 10.00),
    CONSTRAINT fk_student_dept
        FOREIGN KEY (dept_id)
        REFERENCES departments(dept_id)
);

CREATE TABLE courses (
    course_code VARCHAR(10),
    course_title VARCHAR(50) NOT NULL,
    credits INT(1),
    dept_id INT(3),

    CONSTRAINT pk_courses PRIMARY KEY (course_code),
    CONSTRAINT chk_course_credits
        CHECK (credits IN (1, 2, 3, 4)),
    CONSTRAINT fk_course_dept
        FOREIGN KEY (dept_id)
        REFERENCES departments(dept_id)
);

CREATE TABLE enrollments (
    enroll_id INT(6),
    student_id INT(5),
    course_code VARCHAR(10),
    marks DECIMAL(5,2),
    grade VARCHAR(2),

    CONSTRAINT pk_enrollments PRIMARY KEY (enroll_id),
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_code)
        REFERENCES courses(course_code),
    CONSTRAINT chk_enroll_marks
        CHECK (marks BETWEEN 0 AND 100)
);

ALTER TABLE students
ADD phone_no VARCHAR(15);

ALTER TABLE courses
MODIFY course_title VARCHAR(80);


INSERT INTO departments VALUES
(10, 'Computer Science', 'IT Block'),
(20, 'Electronics', 'E&TC Wing'),
(30, 'Mechanical', DEFAULT);

INSERT INTO students
(student_id, full_name, email, cgpa, admission_date, dept_id, phone_no)
VALUES
(101, 'Aarav Sharma', 'aarav@uni.edu', 8.85, '2024-08-10', 10, '9876543210'),

(102, 'Sneha Patil', 'sneha@uni.edu', 9.20, '2024-08-12', 10, '9876543211'),

(103, 'Rohan Verma', 'rohan@uni.edu', 7.40, '2024-08-15', 20, NULL),

(104, 'Ananya Joshi', 'ananya@uni.edu', 9.45, '2024-08-20', 20, '9876543213'),

(105, 'Siddharth Kale', 'sid@uni.edu', 8.10, '2024-09-01', 10, '9876543214'),

(106, 'Meera Deshmukh', 'meera@uni.edu', 7.90, '2024-09-05', 20, '9876543215');

INSERT INTO courses VALUES
('CS101', 'Database Management Systems', 4, 10),
('CS102', 'Operating Systems', 4, 10),
('EC201', 'Digital Signal Processing', 3, 20),
('EC202', 'Embedded Systems', 3, 20);


INSERT INTO enrollments VALUES
(1001, 101, 'CS101', 88.00, 'A'),
(1002, 101, 'CS102', 91.50, 'O'),
(1003, 102, 'CS101', 94.00, 'O'),
(1004, 103, 'EC201', 72.00, 'B'),
(1005, 104, 'EC201', 85.00, NULL),
(1006, 105, 'CS101', 64.00, NULL);

COMMIT;

SELECT * FROM departments;

SELECT * FROM students;

SELECT * FROM courses;

SELECT * FROM enrollments;


SELECT s.student_id,
       s.full_name,
       d.dept_name,
       c.course_title,
       e.marks
FROM students s
INNER JOIN departments d
ON s.dept_id = d.dept_id
INNER JOIN enrollments e
ON s.student_id = e.student_id
INNER JOIN courses c
ON e.course_code = c.course_code;

SELECT s.full_name,
       c.course_title,
       e.marks
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
JOIN courses c
ON e.course_code = c.course_code
WHERE e.marks >= 80;

SELECT s.full_name,
       e.course_code,
       e.marks
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
ORDER BY e.marks DESC;

SELECT d.dept_name,
       COUNT(s.student_id) AS total_students
FROM departments d
JOIN students s
ON d.dept_id = s.dept_id
GROUP BY d.dept_name;