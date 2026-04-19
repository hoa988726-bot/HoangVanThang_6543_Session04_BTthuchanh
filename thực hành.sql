CREATE DATABASE ss4;
USE ss4;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    student_birth DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Instructorc (
    instructorc_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description TEXT,
    total INT NOT NULL CHECK (total > 0),
    instructorc_id INT,
    FOREIGN KEY (instructorc_id) REFERENCES Instructorc(instructorc_id)
);

CREATE TABLE Enrollment (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (student_name, student_birth, email) 
VALUES
('Nguyen Thi Binh', '2000-04-13', 'ntb1@gmail.com'),
('Tran Quoc Tuan', '2001-07-23', 'tqt@gmail.com'),
('Nguyen Thi Le', '2002-06-18', 'ntl@gmail.com'),
('Pham Thi D', '2002-11-05', 'd@gmail.com'),
('Hoang Van E', '2000-06-30', 'e@gmail.com');

INSERT INTO Instructorc (full_name, email) 
VALUES
('Nguyen Van An', 'an@uni.com'),
('Tran Thi Bich', 'bich@uni.com'),
('Le Hoang Nam', 'nam@uni.com'),
('Pham Thi Hoa', 'hoa@uni.com'),
('Do Minh Tuan', 'tuan@uni.com');

INSERT INTO Course (course_name, description, total, instructorc_id)
VALUES
('Lập trình C cơ bản', 'Học lập trình C từ đầu', 30, 1),
('Cơ sở dữ liệu', 'Giới thiệu SQL và thiết kế CSDL', 25, 2),
('Lập trình Java', 'OOP với Java', 40, 1),
('Phát triển Web', 'HTML, CSS, JavaScript', 35, 3),
('Trí tuệ nhân tạo', 'Giới thiệu AI cơ bản', 45, 2);

INSERT INTO Enrollment (student_id, course_id, enroll_date) 
VALUES
(1, 1, '2026-01-10'),
(1, 2, '2026-01-11'),
(2, 1, '2026-01-12'),
(3, 3, '2026-01-13'),
(4, 2, '2026-01-14');

INSERT INTO Result (student_id, course_id, midterm_score, final_score) 
VALUES
(1, 1, 7.5, 8.0),
(1, 2, 6.0, 7.0),
(2, 1, 8.0, 8.5),
(3, 3, 9.0, 9.5),
(4, 2, 5.5, 6.0);

UPDATE Student
SET email = 'ntb12@gmail.com'
WHERE student_id = 1;
UPDATE Course
SET description = 'Khoa hoc SQL nang cao'
WHERE course_id = 1;
UPDATE Result
SET final_score = 8;

DELETE FROM Enrollment
WHERE student_id = 1 AND course_id = 1;
DELETE FROM Result
WHERE student_id = 2 AND course_id = 3;

SELECT student_id, student_name, student_birth, email
FROM Student;
SELECT * FROM Instructorc;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;

