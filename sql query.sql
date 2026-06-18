USE online_examination_system;

-- Retrieve all student records
SELECT * FROM students;

-- Find students with student_id greater than 20.
SELECT *
FROM students
WHERE student_id > 20;

-- Display all exams ordered by exam date
SELECT exam_name, exam_date
FROM exams
ORDER BY exam_date;

-- Find exams containing "Java"
SELECT *
FROM exams
WHERE exam_name LIKE '%Java%';

-- Find exams scheduled between July 10 and July 20.
SELECT exam_name, exam_date
FROM exams
WHERE exam_date BETWEEN '2026-07-10' AND '2026-07-20';


-- Find students belonging to courses 1, 3, and 5
SELECT *
FROM student_course
WHERE course_id IN (1,3,5);

-- Count total students.
SELECT COUNT(*) AS total_students
FROM students;

-- Count total exams
SELECT COUNT(*) AS total_exams
FROM exams;

-- Calculate total marks obtained by all students
SELECT SUM(total_marks) AS total_marks
FROM results;

-- Calculate average student marks
SELECT AVG(total_marks) AS average_marks
FROM results;

-- Find the minimum marks.
SELECT MIN(total_marks) AS minimum_marks
FROM results;

-- Find the maximum marks.
SELECT MAX(total_marks) AS maximum_marks
FROM results;

-- Find students who scored more than 85 marks.
SELECT student_exam_id, total_marks
FROM results
WHERE total_marks > 85;

-- Count the number of students who passed.
SELECT COUNT(*) AS passed_students
FROM results
WHERE result_status = 'PASS';

-- Find the average percentage of students who passed.
SELECT AVG(percentage) AS average_percentage
FROM results
WHERE result_status = 'PASS';

-- intermediate query

-- Display each student and the exam they attended.
SELECT se.student_id,
       e.exam_name
FROM student_exams se
INNER JOIN exams e
ON se.exam_id = e.exam_id;

-- Show all exams and their attempted students
SELECT e.exam_name,
       se.student_id
FROM exams e
LEFT JOIN student_exams se
ON e.exam_id = se.exam_id;

-- Count students per course.
SELECT course_id,
       COUNT(*) AS total_students
FROM student_course
GROUP BY course_id;

-- Find courses having more than 5 students.
SELECT course_id,
       COUNT(*) AS total_students
FROM student_course
GROUP BY course_id
HAVING COUNT(*) > 5;

-- Classify student results
SELECT student_exam_id,
       total_marks,
       CASE
           WHEN total_marks >= 50 THEN 'PASS'
           ELSE 'FAIL'
       END AS grade
FROM results;

-- Find students scoring above average.
SELECT *
FROM results
WHERE total_marks >
(
SELECT AVG(total_marks)
FROM results
);

-- Find the highest scoring student.
SELECT *
FROM results
WHERE total_marks =
(
SELECT MAX(total_marks)
FROM results
);

-- Find exams conducted in July.
SELECT exam_name,
       exam_date
FROM exams
WHERE MONTH(exam_date)=7;

-- Find exams conducted in 2026
SELECT exam_name,
       exam_date
FROM exams
WHERE YEAR(exam_date)=2026;

-- Display student answer statistics.
SELECT student_exam_id,
       COUNT(*) AS answers_given
FROM student_answers
GROUP BY student_exam_id;

-- Convert exam names to uppercase.
SELECT UPPER(exam_name)
FROM exams;

-- Find the length of exam names.
SELECT exam_name,
       LENGTH(exam_name)
FROM exams;

-- Find average marks for passed students.
SELECT result_status,
       AVG(total_marks)
FROM results
GROUP BY result_status;

-- Find students who attended completed exams.
SELECT se.student_id,
       se.exam_status
FROM student_exams se
INNER JOIN results r
ON se.student_exam_id = r.student_exam_id
WHERE se.exam_status='COMPLETED';

-- Find the top 5 highest scores.
SELECT student_exam_id,
       total_marks
FROM results
ORDER BY total_marks DESC
LIMIT 5;



-- advanced query

-- Find the Top 5 Students Based on Marks
SELECT concat_ws(s.first_name ,'  ', s.last_name) as Name,
       total_marks
FROM results
join student_exams as se on se.student_exam_id = results.student_exam_id
join students as s on s.student_id = se.student_id
ORDER BY total_marks DESC
LIMIT 5;

-- Rank Students by Marks

SELECT concat_ws(s.first_name ,'  ', s.last_name) as Name,
       total_marks,
       RANK() OVER(ORDER BY total_marks DESC) AS StudentRank
FROM results
join student_exams as se on se.student_exam_id = results.student_exam_id
join students as s on s.student_id = se.student_id;

-- Assign dense ranks.
SELECT concat_ws(s.first_name ,'  ', s.last_name) as Name,
       total_marks,
       DENSE_RANK() OVER(ORDER BY total_marks DESC) AS StudentRank
FROM results
join student_exams as se on se.student_exam_id = results.student_exam_id
join students as s on s.student_id = se.student_id;

-- Student Serial Number

SELECT
student_exam_id,
total_marks,
ROW_NUMBER() OVER(ORDER BY student_exam_id) AS SerialNo
FROM results;

-- Running Total of Mark

SELECT
student_exam_id,
total_marks,
SUM(total_marks)
OVER(ORDER BY student_exam_id)
AS RunningTotal
FROM results;

-- Students Above Average

SELECT
student_exam_id,
total_marks
FROM results r
WHERE total_marks >
(
SELECT AVG(total_marks)
FROM results
);

-- Highest Score for Each Exam

SELECT
se.exam_id,
r.total_marks
FROM student_exams se
INNER JOIN results r
ON se.student_exam_id=r.student_exam_id
WHERE r.total_marks=
(
SELECT MAX(r2.total_marks)
FROM student_exams se2
INNER JOIN results r2
ON se2.student_exam_id=r2.student_exam_id
WHERE se2.exam_id=se.exam_id
);

-- Student Performance Report

SELECT
s.student_id,
e.exam_name,
r.total_marks,
r.percentage
FROM students s
INNER JOIN student_exams se
ON s.student_id=se.student_id
INNER JOIN exams e
ON se.exam_id=e.exam_id
INNER JOIN results r
ON se.student_exam_id=r.student_exam_id;

-- Course-wise Student Count

SELECT
c.course_name,
COUNT(sc.student_id) AS TotalStudents
FROM courses c
LEFT JOIN student_course sc
ON c.course_id=sc.course_id
GROUP BY c.course_name;

-- Top Performer in Each Course

WITH CourseRank AS
(
SELECT
sc.course_id,
r.student_exam_id,
r.total_marks,
DENSE_RANK()
OVER(
PARTITION BY sc.course_id
ORDER BY r.total_marks DESC
) AS RankNo
FROM student_course sc
INNER JOIN student_exams se
ON sc.student_id=se.student_id
INNER JOIN results r
ON se.student_exam_id=r.student_exam_id
)

SELECT *
FROM CourseRank
WHERE RankNo=1;
