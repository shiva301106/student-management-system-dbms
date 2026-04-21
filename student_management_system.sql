-- Student Management System SQL

CREATE TABLE STUDENT (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE
);

CREATE TABLE COURSE (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL
);

CREATE TABLE GRADE (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id VARCHAR(10),
    marks INT,
    FOREIGN KEY (student_id) REFERENCES STUDENT(student_id),
    FOREIGN KEY (course_id) REFERENCES COURSE(course_id)
);

INSERT INTO STUDENT (student_id, name, email)
VALUES (101, 'Alice Johnson', 'alice@uni.edu');

INSERT INTO COURSE (course_id, course_name)
VALUES ('CS101', 'Intro to Databases');

INSERT INTO GRADE (grade_id, student_id, course_id, marks)
VALUES (1, 101, 'CS101', 85);

SELECT 
    S.name,
    C.course_name,
    G.marks
FROM 
    STUDENT S
JOIN 
    GRADE G ON S.student_id = G.student_id
JOIN 
    COURSE C ON G.course_id = C.course_id
WHERE 
    S.student_id = 101;

CREATE VIEW Student_Performance_View AS
SELECT 
    S.student_id,
    S.name,
    C.course_name,
    G.marks
FROM 
    STUDENT S
JOIN 
    GRADE G ON S.student_id = G.student_id
JOIN 
    COURSE C ON G.course_id = C.course_id;
