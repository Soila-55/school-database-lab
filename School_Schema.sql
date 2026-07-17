Microsoft Windows [Version 10.0.26200.8875]
(c) Microsoft Corporation. All rights reserved.

C:\Program Files\PostgreSQL\18\pgAdmin 4\runtime>"
C:\Program Files\PostgreSQL\18\pgAdmin 4\runtime\p
sql.exe" "host=localhost port=5432 dbname=Boot(c) Microsoft Corporation. All rights reserved
.

C:\Program Files\PostgreSQL\18\pgAdmin 4\runti
me>"C:\Program Files\PostgreSQL\18\pgAdmin 4\r
untime\psql.exe" "host=localhost port=5432 dbn
ame=Bootcamp user=postgres sslmode=prefer conn
ect_timeout=10" 2>>&1
psql (18.4)
WARNING: Console code page (437) differs from
Windows code page (1252)
         8-bit characters might not work corre
ctly. See psql reference
         page "Notes for Windows users" for de
tails.
Type "help" for help.

Bootcamp=# CREATE DATABASE bootcamp;
ERROR:  database "bootcamp" already exists
Bootcamp=# SELECT current_database();
 current_database
------------------
 Bootcamp
(1 row)


Bootcamp=# CREATE TABLE departments (
Bootcamp(#     department_id SERIAL PRIMARY KE
Y,
Bootcamp(#     department_name VARCHAR(100) UN
IQUE NOT NULL
Bootcamp(# );
CREATE TABLE
Bootcamp=# SELECT * FROM departments;
 department_id | department_name
---------------+-----------------
(0 rows)


Bootcamp=# CREATE TABLE courses (
Bootcamp(#     course_id SERIAL PRIMARY KEY,
Bootcamp(#     department_id INT NOT NULL,
Bootcamp(#     course_title VARCHAR(100) UNIQU
E NOT NULL,
Bootcamp(#
Bootcamp(#     FOREIGN KEY (department_id)
Bootcamp(#     REFERENCES departments(departme
nt_id)
Bootcamp(# );CREATE TABLE courses (
CREATE TABLE
Bootcamp(#     course_id SERIAL PRIMARY KEY,
Bootcamp(#     department_id INT NOT NULL,
Bootcamp(#     course_title VARCHAR(100) UNIQU
E NOT NULL,
Bootcamp(#
Bootcamp(#     FOREIGN KEY (department_id)
Bootcamp(#     REFERENCES departments(departme
nt_id)
Bootcamp(# );
ERROR:  relation "courses" already exists
Bootcamp=# CREATE TABLE students (
Bootcamp(#     student_id SERIAL PRIMARY KEY,
Bootcamp(#     student_name VARCHAR(100) NOT N
ULL,
Bootcamp(#     email VARCHAR(100) UNIQUE
Bootcamp(# );
CREATE TABLE
Bootcamp=# CREATE TABLE enrollments (
Bootcamp(#     enrollment_id SERIAL PRIMARY KE
Y,
Bootcamp(#
Bootcamp(#     student_id INT NOT NULL,
Bootcamp(#
Bootcamp(#     course_id INT NOT NULL,
Bootcamp(#
Bootcamp(#     grade DECIMAL(5,2),
Bootcamp(#
Bootcamp(#     FOREIGN KEY(student_id)
Bootcamp(#         REFERENCES students(student
_id),
Bootcamp(#
Bootcamp(#     FOREIGN KEY(course_id)
Bootcamp(#         REFERENCES courses(course_i
d),
Bootcamp(#
Bootcamp(#     UNIQUE(student_id, course_id)
Bootcamp(# );
CREATE TABLE
Bootcamp=# SELECT table_name
Bootcamp-# FROM information_schema.tables
Bootcamp-# WHERE table_schema='public';
 table_name
-------------
 departments
 courses
 students
 enrollments
(4 rows)


Bootcamp=# INSERT INTO departments (department
_name)
Bootcamp-#
Bootcamp-# VALUES
Bootcamp-#
Bootcamp-# ('Computer Science'),
Bootcamp-#
Bootcamp-# ('Mathematics');
INSERT 0 2
Bootcamp=# INSERT INTO courses
Bootcamp-#
Bootcamp-# (department_id, course_title)
Bootcamp-#
Bootcamp-# VALUES
Bootcamp-#
Bootcamp-# (1,'Database Systems'),
Bootcamp-#
Bootcamp-# (1,'Algorithms'),
Bootcamp-#
Bootcamp-# (2,'Calculus');
INSERT 0 3
Bootcamp=# SELECT * FROM courses;
 course_id | department_id |   course_title
-----------+---------------+------------------
         1 |             1 | Database Systems
         2 |             1 | Algorithms
         3 |             2 | Calculus
(3 rows)


Bootcamp=# INSERT INTO students
Bootcamp-#
Bootcamp-# (student_name,email)
Bootcamp-#
Bootcamp-# VALUES
Bootcamp-#
Bootcamp-# ('Kofi Mensah','kofi@gmail.com'),
Bootcamp-#
Bootcamp-# ('Nia Kamau','nia@gmail.com'),
Bootcamp-#
Bootcamp-# ('Tariq Diallo','tariq@gmail.com');

INSERT 0 3
Bootcamp=# SELECT * FROM students;
 student_id | student_name |      email
------------+--------------+-----------------
          1 | Kofi Mensah  | kofi@gmail.com
          2 | Nia Kamau    | nia@gmail.com
          3 | Tariq Diallo | tariq@gmail.com
(3 rows)


Bootcamp=# INSERT INTO enrollments
Bootcamp-#
Bootcamp-# (student_id,course_id,grade)
Bootcamp-#
Bootcamp-# VALUES
Bootcamp-#
Bootcamp-# (1,1,91),
Bootcamp-#
Bootcamp-# (1,2,84),
Bootcamp-#
Bootcamp-# (1,3,88),
Bootcamp-#
Bootcamp-# (2,1,79),
Bootcamp-#
Bootcamp-# (2,2,92),
Bootcamp-#
Bootcamp-# (2,3,86),
Bootcamp-#
Bootcamp-# (3,1,87),
Bootcamp-#
Bootcamp-# (3,2,81),
Bootcamp-#
Bootcamp-# (3,3,94);
INSERT 0 9
Bootcamp=# SELECT * FROM enrollments;
 enrollment_id | student_id | course_id | grad
e
---------------+------------+-----------+-----
--
             1 |          1 |         1 | 91.0
0
             2 |          1 |         2 | 84.0
0
             3 |          1 |         3 | 88.0
0
             4 |          2 |         1 | 79.0
0
             5 |          2 |         2 | 92.0
0
             6 |          2 |         3 | 86.0
0
             7 |          3 |         1 | 87.0
0
             8 |          3 |         2 | 81.0
0
             9 |          3 |         3 | 94.0
0
(9 rows)


Bootcamp=# SELECT
Bootcamp-#
Bootcamp-# s.student_name,
Bootcamp-#
Bootcamp-# c.course_title,
Bootcamp-#
Bootcamp-# e.grade
Bootcamp-#
Bootcamp-# FROM students s
Bootcamp-#
Bootcamp-# JOIN enrollments e
Bootcamp-#
Bootcamp-# ON s.student_id=e.student_id
Bootcamp-#
Bootcamp-# JOIN courses c
Bootcamp-#
Bootcamp-# ON e.course_id=c.course_id
Bootcamp-#
Bootcamp-# ORDER BY s.student_name;
 student_name |   course_title   | grade
--------------+------------------+-------
 Kofi Mensah  | Database Systems | 91.00
 Kofi Mensah  | Algorithms       | 84.00
 Kofi Mensah  | Calculus         | 88.00
 Nia Kamau    | Database Systems | 79.00
 Nia Kamau    | Algorithms       | 92.00
 Nia Kamau    | Calculus         | 86.00
 Tariq Diallo | Database Systems | 87.00
 Tariq Diallo | Algorithms       | 81.00
 Tariq Diallo | Calculus         | 94.00
(9 rows)


Bootcamp=# SELECT
Bootcamp-#
Bootcamp-# c.course_title,
Bootcamp-#
Bootcamp-# AVG(e.grade) AS average_grade,
Bootcamp-#
Bootcamp-# COUNT(e.student_id) AS enrolled_stu
dents
Bootcamp-#
Bootcamp-# FROM courses c
Bootcamp-#
Bootcamp-# JOIN enrollments e
Bootcamp-#
Bootcamp-# ON c.course_id=e.course_id
Bootcamp-#
Bootcamp-# GROUP BY c.course_title
Bootcamp-#
Bootcamp-# HAVING AVG(e.grade)>=80
Bootcamp-#
Bootcamp-# ORDER BY average_grade DESC;
   course_title   |    average_grade    | enro
lled_students
------------------+---------------------+-----
--------------
 Calculus         | 89.3333333333333333 |
            3
 Database Systems | 85.6666666666666667 |
            3
 Algorithms       | 85.6666666666666667 |
            3
(3 rows)


Bootcamp=# SELECT
Bootcamp-#
Bootcamp-# s.student_name,
Bootcamp-#
Bootcamp-# c.course_title,
Bootcamp-#
Bootcamp-# e.grade,
Bootcamp-#
Bootcamp-# RANK()
Bootcamp-#
Bootcamp-# OVER(
Bootcamp(#
Bootcamp(# PARTITION BY c.course_title
Bootcamp(#
Bootcamp(# ORDER BY e.grade DESC
Bootcamp(#
Bootcamp(# ) AS course_rank
Bootcamp-#
Bootcamp-# FROM enrollments e
Bootcamp-#
Bootcamp-# JOIN students s
Bootcamp-#
Bootcamp-# ON e.student_id=s.student_id
Bootcamp-#
Bootcamp-# JOIN courses c
Bootcamp-#
Bootcamp-# ON e.course_id=c.course_id
Bootcamp-#
Bootcamp-# ORDER BY c.course_title, course_ran
k;
 student_name |   course_title   | grade | cou
rse_rank
--------------+------------------+-------+----
---------
 Nia Kamau    | Algorithms       | 92.00 |
       1
 Kofi Mensah  | Algorithms       | 84.00 |
       2
 Tariq Diallo | Algorithms       | 81.00 |
       3
 Tariq Diallo | Calculus         | 94.00 |
       1
 Kofi Mensah  | Calculus         | 88.00 |
       2
 Nia Kamau    | Calculus         | 86.00 |
       3
 Kofi Mensah  | Database Systems | 91.00 |
       1
 Tariq Diallo | Database Systems | 87.00 |
       2
 Nia Kamau    | Database Systems | 79.00 |
       3
