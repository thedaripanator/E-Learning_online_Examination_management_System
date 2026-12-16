USE elearning_db;

INSERT INTO Student (student_id, name, email, dept) VALUES
 (101, 'Ananya Rao',       'ananya.rao@sit.ac.in',       'CSE'),
 (102, 'Rohan Mehta',      'rohan.mehta@sit.ac.in',      'CSE'),
 (103, 'Priya Nair',       'priya.nair@sit.ac.in',       'ISE'),
 (104, 'Karthik Gowda',    'karthik.gowda@sit.ac.in',    'ECE'),
 (105, 'Sneha Patil',      'sneha.patil@sit.ac.in',      'CSE'),
 (106, 'Arjun Shetty',     'arjun.shetty@sit.ac.in',     'ISE'),
 (107, 'Divya Hegde',      'divya.hegde@sit.ac.in',      'ECE'),
 (108, 'Mohammed Faiz',    'mohammed.faiz@sit.ac.in',    'CSE'),
 (109, 'Lakshmi Iyer',     'lakshmi.iyer@sit.ac.in',     'ISE'),
 (110, 'Varun Kulkarni',   'varun.kulkarni@sit.ac.in',   'CSE'),
 (111, 'Meera Joshi',      'meera.joshi@sit.ac.in',      'ECE'),
 (112, 'Nikhil Reddy',     'nikhil.reddy@sit.ac.in',     'CSE');


 INSERT INTO Course (course_id, title, instructor_name, duration_weeks) VALUES
 (1, 'Database Management Systems', 'Dr. Suresh Kumar',   8),

 (2, 'Python Programming',                  'Prof. Anitha Rao',   6),
 (3, 'Data Structures',                     'Dr. Ramesh Babu',   10),
 (4, 'Web Technologies',                    'Prof. Kavitha Shenoy', 8),
 (5, 'Machine Learning Basics',             'Dr. Nandini Prasad', 12);


 INSERT INTO Enrollment (student_id, course_id, enroll_date, status) VALUES
 (101, 1, '2026-07-05', 'Completed'),
 (102, 1, '2026-07-06', 'Completed'),
 (103, 1, '2026-07-06', 'Completed'),
 (105, 1, '2026-07-08', 'Completed'),
 (108, 1, '2026-09-15', 'Enrolled'),
 (109, 1, '2026-07-10', 'Dropped'),
 (101, 2, '2026-07-12', 'Completed'),
 (104, 2, '2026-07-12', 'Completed'),
 (106, 2, '2026-07-13', 'Completed'),
 (110, 2, '2026-07-14', 'Completed'),
 (107, 2, '2026-09-20', 'Enrolled'),
 (102, 3, '2026-07-20', 'Completed'),
 (103, 3, '2026-07-20', 'Completed'),
 (105, 3, '2026-07-21', 'Completed'),
 (106, 3, '2026-07-22', 'Completed'),
 (109, 3, '2026-07-22', 'Completed'),
 (104, 4, '2026-08-01', 'Completed'),
 (107, 4, '2026-08-02', 'Completed'),
 (108, 4, '2026-08-02', 'Completed'),
 (110, 4, '2026-08-03', 'Dropped'),
 (101, 5, '2026-09-01', 'Enrolled'),
 (105, 5, '2026-09-01', 'Enrolled'),
 (109, 5, '2026-08-10', 'Completed'),
 (110, 5, '2026-08-10', 'Completed');


 INSERT INTO ExamResult (student_id, course_id, marks) VALUES
 (101, 1, 88), (102, 1, 72), (103, 1, 88), (105, 1, 55),
 (101, 2, 81), (104, 2, 48), (106, 2, 67), (110, 2, 59),
 (102, 3, 45), (103, 3, 58), (105, 3, 62), (106, 3, 50), (109, 3, 41),
 (104, 4, 76), (107, 4, 69), (108, 4, 83),
 (109, 5, 90), (110, 5, 35);
