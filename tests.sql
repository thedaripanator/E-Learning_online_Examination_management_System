-- Constraint tests. Every INSERT below is SUPPOSED to fail.
-- Run with: mysql -u root -p --force elearning_db < tests.sql

-- 1. Duplicate enrollment (composite PK)
INSERT INTO Enrollment VALUES (101, 1, '2026-10-01', 'Enrolled');

-- 2. Marks out of range (CHECK)
INSERT INTO ExamResult (student_id, course_id, marks) VALUES (108, 4, 105);

-- 3. Invalid status (CHECK)
INSERT INTO Enrollment VALUES (111, 2, '2026-10-01', 'Pending');

-- 4. Result without enrollment (composite FK)
INSERT INTO ExamResult (student_id, course_id, marks) VALUES (111, 3, 70);

-- 5. Duplicate e-mail (UNIQUE)
INSERT INTO Student VALUES (113, 'Test User', 'ananya.rao@sit.ac.in', 'CSE');

-- 6. Non-positive duration (CHECK)
INSERT INTO Course VALUES (6, 'Test Course', 'Dr. X', 0);
