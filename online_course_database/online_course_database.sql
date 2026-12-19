CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    birth_date DATE
);

CREATE TABLE teachers (
    teacher_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name  VARCHAR(50) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE courses (
    course_id   INT PRIMARY KEY,
    course_name VARCHAR(120) NOT NULL,
    description TEXT,
    price       DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    teacher_id  INT NOT NULL,
    CONSTRAINT fk_courses_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE enrollments (
    enrollment_id   INT PRIMARY KEY,
    student_id      INT NOT NULL,
    course_id       INT NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_enrollments_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollments_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT uq_student_course
        UNIQUE (student_id, course_id)
);

INSERT INTO students (student_id, first_name, last_name, email, birth_date) VALUES
(1, 'Armen',  'Petrosyan', 'armen.petrosyan@example.com',  '2001-04-12'),
(2, 'Nare',   'Sargsyan',  'nare.sargsyan@example.com',   '2002-09-23'),
(3, 'David',  'Hovhannisyan', 'david.h@example.com',      '2000-01-15'),
(4, 'Mariam', 'Grigoryan', 'mariam.g@example.com',        '2003-07-08'),
(5, 'Lusine', 'Mkrtchyan', 'lusine.m@example.com',        '2001-11-30');

INSERT INTO teachers (teacher_id, first_name, last_name, email) VALUES
(1, 'Tigran', 'Karapetyan', 't.karapetyan@example.com'),
(2, 'Ani',    'Vardanyan',  'a.vardanyan@example.com'),
(3, 'Hayk',   'Hakobyan',   'h.hakobyan@example.com');

INSERT INTO courses (course_id, course_name, description, price, teacher_id) VALUES
(1, 'SQL Fundamentals',     'Relational modeling, joins, and aggregations', 45.00, 1),
(2, 'Python for Data',      'Data cleaning, pandas, and workflows',         79.00, 2),
(3, 'Web Development Basics', 'HTML, CSS, and interactive JavaScript',        55.00, 3),
(4, 'Database Internals',     'Indexing, transactions, and query plans',      95.00, 1);

INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date) VALUES
(1, 1, 1, '2026-09-01'),
(2, 1, 2, '2026-09-03'),
(3, 2, 1, '2026-09-02'),
(4, 2, 3, '2026-09-05'),
(5, 3, 2, '2026-09-04'),
(6, 3, 4, '2026-09-06'),
(7, 4, 1, '2026-09-07'),
(8, 5, 3, '2026-09-08');

SELECT student_id, first_name, last_name, email, birth_date
FROM students;

SELECT c.course_id,
       c.course_name,
       c.price,
       t.first_name AS teacher_first_name,
       t.last_name  AS teacher_last_name
FROM courses c
JOIN teachers t ON c.teacher_id = t.teacher_id;

SELECT s.student_id,
       s.first_name,
       s.last_name,
       s.email,
       e.enrollment_date
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
WHERE e.course_id = 1;

SELECT c.course_id,
       c.course_name,
       c.price,
       e.enrollment_date
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
WHERE e.student_id = 1;

SELECT c.course_id,
       c.course_name,
       COUNT(e.student_id) AS enrolled_students
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY c.course_id;

SELECT course_id, course_name, description, price
FROM courses
WHERE price > 50;

SELECT student_id, first_name, last_name, email, birth_date
FROM students
ORDER BY last_name ASC, first_name ASC;

CREATE VIEW course_students AS
SELECT c.course_name,
       s.first_name AS student_first_name,
       s.last_name  AS student_last_name,
       e.enrollment_date
FROM enrollments e
JOIN courses c  ON e.course_id = c.course_id
JOIN students s ON e.student_id = s.student_id;
