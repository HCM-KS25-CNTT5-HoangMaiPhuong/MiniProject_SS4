CREATE DATABASE OnlineLearning;
USE OnlineLearning;

-- Bảng Student
CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- Bảng Teacher
CREATE TABLE Teacher (
    TeacherID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- Bảng Course
CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName VARCHAR(100) NOT NULL,
    Description VARCHAR(255),
    Sessions INT CHECK (Sessions > 0),
    TeacherID INT,
    FOREIGN KEY (TeacherID) REFERENCES Teacher(TeacherID)
);

-- Bảng Enrollment
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE (StudentID, CourseID)  -- Không cho phép sinh viên đăng ký trùng khóa học
);

-- Bảng Score
CREATE TABLE Score (
    ScoreID INT PRIMARY KEY AUTO_INCREMENT,
    EnrollmentID INT NOT NULL,
    Midterm DECIMAL(4,2) CHECK (Midterm >= 0 AND Midterm <= 10),
    Final DECIMAL(4,2) CHECK (Final >= 0 AND Final <= 10),
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollment(EnrollmentID)
);


INSERT INTO TEACHER (FullName , Email) VALUES 
(N'Nguyễn Văn A', 'anv@university.edu.vn'),
(N'Trần Thị B', 'btt@university.edu.vn'),
(N'Lê Hoàng C', 'clh@university.edu.vn'),
(N'Phạm Minh Đ', 'dpm@university.edu.vn'),
(N'Võ Thị E', 'evt@university.edu.vn');

INSERT INTO COURSE (CourseName, Description, Sessions , TeacherID) VALUES 
(N'Cơ sở dữ liệu', N'Học về SQL và thiết kế ERD', 15, 1),
(N'Lập trình Java', N'Lập trình hướng đối tượng cơ bản', 20, 2),
(N'Cấu trúc dữ liệu', N'Giải thuật và tổ chức dữ liệu', 18, 3),
(N'Phát triển Web', N'HTML, CSS và JavaScript', 15, 4),
(N'Mạng máy tính', N'Giao thức mạng và hạ tầng', 12, 5);

INSERT INTO STUDENT (FullName, DateOfBirth , Email) VALUES 
(N'Lê Trung H', '2005-05-15', 'hlt@student.vn'),
(N'Phan Thanh T', '2005-08-20', 'tpt@student.vn'),
(N'Nguyễn Mai A', '2006-01-10', 'anm@student.vn'),
(N'Trần Minh Q', '2005-12-05', 'qtm@student.vn'),
(N'Hoàng Ngọc L', '2006-03-30', 'lhn@student.vn');

INSERT INTO ENROLLMENT (StudentID , CourseID , EnrollmentDate) VALUES 
(1, 2, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 3, '2026-04-03'),
(4, 4, '2026-04-05'),
(5, 5, '2026-04-05');


INSERT INTO Score (EnrollmentID, Midterm, Final) VALUES 
(1, 7.65, 7.00),
(2, 5.75, 6.75),
(3, 8.25, 7.25),
(4, 7.55, 5.50),
(5, 10.00, 9.00);


UPDATE Student 
SET Email = 'hieu.le.cntt5@student.vn' 
WHERE StudentID = 1;


UPDATE Course 
SET Description = N'Học về giải thuật, độ phức tạp thuật toán và cách tối ưu tổ chức dữ liệu' 
WHERE CourseID = 3;


UPDATE Score 
SET Final = 8.25 
WHERE EnrollmentID = 2;


SELECT * FROM Student WHERE StudentID = 1;
SELECT * FROM Course  WHERE CourseID = 3;
-- Kiểm tra bảng điểm đã được cập nhật
SELECT * FROM Score WHERE EnrollmentID = 2;
DELETE FROM Score WHERE
EnrollmentID = 2;

DELETE FROM Enrollment WHERE EnrollmentID = 2;


SELECT * FROM Student;
SELECT * FROM Enrollment;
SELECT * FROM Score;