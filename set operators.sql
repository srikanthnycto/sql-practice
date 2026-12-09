use college;
CREATE TABLE StudA (
    student_id INT,
    student_name VARCHAR(30),
    course VARCHAR(30)
);
INSERT INTO StudA VALUES
(1, 'Ravi', 'Java'),
(2, 'Priya', 'SQL'),
(3, 'Arun', 'Python'),
(4, 'Sneha', 'Java'),
(5, 'Kiran', 'Testing'),
(6, 'Divya', 'SQL');

CREATE TABLE StudB (
    student_id INT,
    student_name VARCHAR(30),
    course VARCHAR(30)
);
INSERT INTO StudB VALUES
(3, 'Arun', 'Python'),
(4, 'Sneha', 'Java'),
(5, 'Kiran', 'Testing'),
(7, 'Manoj', 'Python'),
(8, 'Anu', 'Java'),
(9, 'Rahul', 'SQL');

CREATE TABLE StudC (
    student_id INT,
    student_name VARCHAR(30),
    course VARCHAR(30)
);
INSERT INTO StudC VALUES
(1, 'Ravi', 'Java'),
(3, 'Arun', 'Python'),
(7, 'Manoj', 'Python'),
(10, 'Pooja', 'Testing'),
(11, 'Ramesh', 'SQL'),
(12, 'Swathi', 'Java');

-- 1. Display all student records from Students_A and Students_B without duplicate records.
select * from studa union select * from studb;
-- 2. Display all student records from Students_A and Students_B including duplicate records.
select * from studa union all select * from studb;
-- 3. Display only the common student records available in both Students_A and Students_B.
select * from studa intersect select * from studb;
-- 4. Display students who are present in Students_A but not present in Students_B.
select * from studa except select * from studb;
-- 5. Display students who are present in Students_B but not present in Students_A.
select * from studb except select * from studa;
-- 6. Display all unique student records from Students_A, Students_B and Students_C.
select * from studa union select * from studb union select * from studc;
-- 7. Display students who are common in all three tables.
select * from studa intersect select * from studb intersect select * from studc; 
-- 8. Display students who are present in Students_A and Students_C but not present in Students_B.
select * from studa intersect select * from studc except select * from studb; 
-- 9. Display all records from Students_B and Students_C, including duplicate records.
select * from studb union all select * from studc;
-- 10. Display students who are present in at least one of the three tables, but not present in all three tables.
(select * from studa union select * from studb union select * from studc) 
except
 (select * from studa intersect select * from studb intersect select * from studc);

