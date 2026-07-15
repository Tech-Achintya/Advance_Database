select current_database();
create schema college;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE NOT NULL,
    hod_name VARCHAR(100)
);

INSERT INTO departments (department_name, hod_name)
VALUES
('Computer Science', 'Dr. Sharma'),
('Electronics', 'Dr. Gupta'),
('Mechanical', 'Dr. Verma');

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    admission_year INT,
    department_id INT,
    CONSTRAINT fk_student_department
        FOREIGN KEY(department_id)
        REFERENCES departments(department_id)
);

INSERT INTO students
(first_name,last_name,email,admission_year,department_id)
VALUES
('Rahul','Singh','rahul@gmail.com',2023,1),
('Priya','Sharma','priya@gmail.com',2022,1),
('Amit','Verma','amit@gmail.com',2023,2),
('Sneha','Gupta','sneha@gmail.com',2024,3);

CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT,
    department_id INT,
    CONSTRAINT fk_course_department
        FOREIGN KEY(department_id)
        REFERENCES departments(department_id)
);

INSERT INTO courses
(course_name,credits,department_id)
VALUES
('Database Systems',4,1),
('Operating Systems',4,1),
('Digital Electronics',3,2),
('Thermodynamics',4,3);

CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(2),

    CONSTRAINT fk_student
        FOREIGN KEY(student_id)
        REFERENCES students(student_id),

    CONSTRAINT fk_course
        FOREIGN KEY(course_id)
        REFERENCES courses(course_id),

    CONSTRAINT unique_enrollment
        UNIQUE(student_id, course_id)
);

INSERT INTO enrollments
(student_id,course_id,semester,grade)
VALUES
(1,1,'Semester 1','A'),
(1,2,'Semester 1','B'),
(2,1,'Semester 2','A'),
(3,3,'Semester 1','B'),
(4,4,'Semester 1','A');

--showing tables
select * from departments;
select * from students;
select * from enrollments;
select * from courses;


-- see the current user
SELECT current_user;

--createing users
create role faculty LOGIN password 'faculty123';

create role student LOGIN password 'student123';

create role admin LOGIN password 'admin123';

select rolname from pg_roles;

-- Dropping a role
drop role studentlogin;

--giving permissions

grant select 
on table students
to faculty;

--GRANT USAGE ON SCHEMA college TO faculty;
grant select on 
enrollments to faculty;

grant update (grade)
on enrollments
to faculty; 

-- revoking 
REVOKE UPDATE (grade)
ON enrollments
FROM faculty;

