-- PHẦN I: THIẾT KẾ & TẠO BẢNG (DDL)
DROP DATABASE IF EXISTS OnlineLearningDB;
CREATE DATABASE OnlineLearningDB;
USE OnlineLearningDB;

-- 1. Bảng Giảng viên (Teacher/Instructor)
CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FullName NVARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- 2. Bảng Sinh viên (Student)
CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    FullName NVARCHAR(100) NOT NULL,
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- 3. Bảng Khóa học (Course)
-- Mối quan hệ: Một giảng viên dạy nhiều khóa học (1-N)
CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    CourseName NVARCHAR(200) NOT NULL,
    Description TEXT,
    Duration INT, -- Số buổi học
    InstructorID INT,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID) ON DELETE SET NULL
);

-- 4. Bảng Đăng ký học (Enrollment)
-- Mối quan hệ: N-N giữa Student và Course. Không cho phép đăng ký trùng.
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollDate DATE DEFAULT (CURRENT_DATE),
    UNIQUE KEY unique_enroll (StudentID, CourseID), -- Chốt chặn: Không đăng ký trùng
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID) ON DELETE CASCADE,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID) ON DELETE CASCADE
);

-- 5. Bảng Kết quả học tập (Result/Score)
-- Ràng buộc: Điểm từ 0-10. Mỗi SV chỉ có 1 kết quả/khóa.
CREATE TABLE Result (
    ResultID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    MidtermScore DECIMAL(4,2) CHECK (MidtermScore BETWEEN 0 AND 10),
    FinalScore DECIMAL(4,2) CHECK (FinalScore BETWEEN 0 AND 10),
    UNIQUE KEY unique_result (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID) ON DELETE CASCADE,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID) ON DELETE CASCADE
);

-- PHẦN II: NHẬP DỮ LIỆU BAN ĐẦU (DML)

-- Thêm 5 giảng viên
INSERT INTO Instructor (FullName, Email) VALUES 
(N'Thầy Sơn', 'son.ptit@edu.vn'),
(N'Cô Hoa', 'hoa.lecturer@edu.vn'),
(N'Thầy Tuấn', 'tuan.cs@edu.vn'),
(N'Cô Lan', 'lan.math@edu.vn'),
(N'Thầy Bình', 'binh.it@edu.vn');

-- Thêm 5 sinh viên (Có cả Nghiệp luôn nhé!)
INSERT INTO Student (FullName, DateOfBirth, Email) VALUES 
(N'Huỳnh Nhơn Nguyên Nghiệp', '2007-01-01', 'nghiep.student@gmail.com'),
(N'Nguyễn Văn A', '2006-05-15', 'vana@gmail.com'),
(N'Trần Thị B', '2006-11-20', 'thib@gmail.com'),
(N'Lê Văn C', '2005-03-10', 'vanc@gmail.com'),
(N'Phạm Thị D', '2006-08-25', 'thid@gmail.com');

-- Thêm 5 khóa học
INSERT INTO Course (CourseName, Description, Duration, InstructorID) VALUES 
(N'Cơ sở dữ liệu', N'Học về SQL và thiết kế DB', 15, 1),
(N'Lập trình C++', N'Ngôn ngữ lập trình hệ thống', 20, 3),
(N'Cấu trúc dữ liệu', N'Giải thuật và tổ chức dữ liệu', 18, 5),
(N'Mạng máy tính', N'Giao thức và kiến trúc mạng', 12, 1),
(N'Toán rời rạc', N'Logic và tập hợp', 15, 4);

-- Đăng ký học
INSERT INTO Enrollment (StudentID, CourseID, EnrollDate) VALUES 
(1, 1, '2026-04-01'),
(1, 2, '2026-04-01'),
(2, 1, '2026-04-02'),
(3, 3, '2026-04-03'),
(4, 5, '2026-04-04');

-- Kết quả học tập
INSERT INTO Result (StudentID, CourseID, MidtermScore, FinalScore) VALUES 
(1, 1, 8.5, 9.0),
(1, 2, 7.0, 8.5),
(2, 1, 6.5, 7.5),
(3, 3, 9.0, 9.5),
(4, 5, 5.0, 6.0);

-- PHẦN III: CẬP NHẬT DỮ LIỆU

-- 1. Cập nhật email cho sinh viên Nghiệp
UPDATE Student SET Email = 'nghiep.it.ptit@edu.vn' WHERE StudentID = 1;

-- 2. Cập nhật mô tả cho khóa học SQL
UPDATE Course SET Description = N'Học chuyên sâu về MySQL và tối ưu truy vấn' WHERE CourseID = 1;

-- 3. Cập nhật điểm cuối kỳ cho sinh viên Nguyễn Văn A (ID=2) ở môn CSDL (ID=1)
UPDATE Result SET FinalScore = 8.0 WHERE StudentID = 2 AND CourseID = 1;

-- PHẦN IV: XÓA DỮ LIỆU

-- Tắt Safe Update để thực hiện xóa (nếu cần)
SET SQL_SAFE_UPDATES = 0;

-- Xóa một lượt đăng ký của sinh viên ID=4 ở khóa học ID=5
DELETE FROM Enrollment WHERE StudentID = 4 AND CourseID = 5;

-- Xóa kết quả học tập tương ứng
DELETE FROM Result WHERE StudentID = 4 AND CourseID = 5;

SET SQL_SAFE_UPDATES = 1;
-- PHẦN V: TRUY VẤN DỮ LIỆU

SELECT * FROM Student;
SELECT * FROM Instructor;
SELECT * FROM Course;
SELECT * FROM Enrollment;
SELECT * FROM Result;