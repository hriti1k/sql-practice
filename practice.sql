PRAGMA foreign_keys = ON;
CREATE TABLE departments(id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE);
CREATE TABLE students(id INTEGER PRIMARY KEY, name TEXT NOT NULL, department_id INTEGER REFERENCES departments(id), marks INTEGER CHECK(marks BETWEEN 0 AND 100));
INSERT INTO departments VALUES(1,'CSE'),(2,'ECE');
INSERT INTO students VALUES(1,'Sample A',1,90),(2,'Sample B',1,80),(3,'Sample C',2,70);
-- Join and aggregate
SELECT d.name, COUNT(s.id) AS student_count, ROUND(AVG(s.marks),2) AS average_marks
FROM departments d LEFT JOIN students s ON d.id=s.department_id GROUP BY d.id,d.name ORDER BY d.name;
-- Above average
SELECT name,marks FROM students WHERE marks>(SELECT AVG(marks) FROM students) ORDER BY marks DESC;
