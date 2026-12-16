DROP DATABASE IF EXISTS elearning_db;
 CREATE DATABASE elearning_db;
 USE elearning_db;


 CREATE TABLE Student (
     student_id INT                    PRIMARY KEY,
     name        VARCHAR(60)           NOT NULL,
     email       VARCHAR(80)           NOT NULL UNIQUE,
     dept        VARCHAR(10)           NOT NULL
 );


 CREATE TABLE Course (
     course_id       INT          PRIMARY KEY,
     title           VARCHAR(80) NOT NULL,
     instructor_name VARCHAR(60) NOT NULL,
     duration_weeks INT           NOT NULL,
     CONSTRAINT chk_duration CHECK (duration_weeks > 0)
 );


 CREATE TABLE Enrollment (
     student_id   INT         NOT NULL,
     course_id    INT         NOT NULL,
     enroll_date DATE         NOT NULL,
     status       VARCHAR(10) NOT NULL DEFAULT 'Enrolled',
     PRIMARY KEY (student_id, course_id),
     CONSTRAINT fk_enr_student FOREIGN KEY (student_id)
         REFERENCES Student(student_id) ON DELETE CASCADE,
     CONSTRAINT fk_enr_course FOREIGN KEY (course_id)


          REFERENCES Course(course_id)   ON DELETE CASCADE,
      CONSTRAINT chk_enr_status CHECK (status IN ('Enrolled','Completed','Dropped'))
 );


 CREATE TABLE ExamResult (
     result_id   INT AUTO_INCREMENT PRIMARY KEY,
     student_id INT NOT NULL,
     course_id   INT NOT NULL,
     marks       INT NOT NULL,
     CONSTRAINT chk_marks CHECK (marks BETWEEN 0 AND 100),
     CONSTRAINT uq_result UNIQUE (student_id, course_id),
     CONSTRAINT fk_res_enrollment FOREIGN KEY (student_id, course_id)
         REFERENCES Enrollment(student_id, course_id) ON DELETE CASCADE
 );
