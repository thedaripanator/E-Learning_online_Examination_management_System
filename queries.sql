USE elearning_db;

-- Q1. Students in course 1
SELECT s.student_id, s.name, s.dept, e.status
 FROM Student s
 JOIN Enrollment e ON e.student_id = s.student_id
 WHERE e.course_id = 1
 ORDER BY s.name;

-- Q2. Students per course
SELECT c.course_id, c.title, COUNT(e.student_id) AS students_enrolled
 FROM Course c
 LEFT JOIN Enrollment e ON e.course_id = c.course_id
 GROUP BY c.course_id, c.title
 ORDER BY c.course_id;

-- Q3. Average marks per course
SELECT c.title, ROUND(AVG(r.marks), 2) AS avg_marks
 FROM ExamResult r
 JOIN Course c ON c.course_id = r.course_id
 GROUP BY c.course_id, c.title
 ORDER BY c.course_id;

-- Q4. Courses averaging above 60
SELECT c.title, ROUND(AVG(r.marks), 2) AS avg_marks
 FROM ExamResult r
 JOIN Course c ON c.course_id = r.course_id
 GROUP BY c.course_id, c.title
 HAVING AVG(r.marks) > 60
 ORDER BY avg_marks DESC;

-- Q5. Student + course + marks
SELECT s.name AS student, c.title AS course, r.marks
 FROM ExamResult r
 JOIN Student s ON s.student_id = r.student_id
 JOIN Course c ON c.course_id = r.course_id
 ORDER BY s.name, c.title;

-- Q6. Students not enrolled
SELECT s.student_id, s.name, s.dept
 FROM Student s
 LEFT JOIN Enrollment e ON e.student_id = s.student_id
 WHERE e.student_id IS NULL;

-- Q7. Topper of each course
SELECT c.title, s.name AS topper, r.marks
 FROM ExamResult r
 JOIN Student s ON s.student_id = r.student_id
 JOIN Course c ON c.course_id = r.course_id
 WHERE r.marks = (SELECT MAX(r2.marks)
                  FROM ExamResult r2
                  WHERE r2.course_id = r.course_id)
 ORDER BY c.course_id, s.name;

-- Q8. Above course average
SELECT s.name AS student, c.title AS course, r.marks
 FROM ExamResult r
 JOIN Student s ON s.student_id = r.student_id
 JOIN Course c ON c.course_id = r.course_id
 WHERE r.marks > (SELECT AVG(r2.marks)
                  FROM ExamResult r2
                  WHERE r2.course_id = r.course_id)
 ORDER BY c.course_id, r.marks DESC;

-- Q9. Completed courses
SELECT s.name AS student, c.title AS course, e.enroll_date
 FROM Enrollment e
 JOIN Student s ON s.student_id = e.student_id
 JOIN Course c ON c.course_id = e.course_id
 WHERE e.status = 'Completed'
 ORDER BY s.name, c.title;

-- Q10. Create view
CREATE OR REPLACE VIEW vw_student_performance AS
 SELECT s.student_id,
        s.name   AS student_name,
        c.title AS course_title,
        e.status,
        r.marks,
        CASE WHEN r.marks >= 75 THEN 'Distinction'
             WHEN r.marks >= 60 THEN 'First Class'
             WHEN r.marks >= 40 THEN 'Pass'
             ELSE 'Fail' END AS grade
 FROM ExamResult r
 JOIN Enrollment e ON e.student_id = r.student_id AND e.course_id = r.course_id
 JOIN Student s    ON s.student_id = r.student_id
 JOIN Course c     ON c.course_id = r.course_id;

-- Q10. Query the view
SELECT student_name, course_title, marks, grade
 FROM vw_student_performance
 WHERE grade = 'Distinction'
 ORDER BY marks DESC, student_name;

-- Bonus. Rank within course
SELECT c.title AS course, s.name AS student, r.marks,
        DENSE_RANK() OVER (PARTITION BY r.course_id
                           ORDER BY r.marks DESC) AS course_rank
 FROM ExamResult r
 JOIN Student s ON s.student_id = r.student_id
 JOIN Course c ON c.course_id = r.course_id
 ORDER BY c.course_id, course_rank, s.name;
