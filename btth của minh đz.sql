create database quanlysinhvien;
use quanlysinhvien;

create table student(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL UNIQUE,
    date_of_birth DATE NOT NULL,
    sex BIT DEFAULT 1,                       -- 1: Nam, 0: Nữ
    phone VARCHAR(11) NOT NULL UNIQUE,
    address VARCHAR(150) NOT NULL,
    point INT NOT NULL DEFAULT 100 CHECK (point >= 0)
);
INSERT INTO Student (full_name, date_of_birth, sex, phone, address, point) VALUES
('Dinh Ngoc Dinh', '2007-12-23', 1, '0912345678', 'Thai Binh', 99),
('Do Ngoc Trung', '2007-02-15', 1, '0987654321', 'Ha Noi', 92),
('Dao Quynh Trang', '2007-11-30', 1, '0901234567', 'Ha Noi', 70),
('Le Yen Nhu', '2006-08-10', 0, '0976543210', 'Thanh Hoa', 99),
('Duong Van Minh', '2001-12-12', 1, '0934567890', 'Thanh Hoa', 40),
('Le Van tokuda', '2003-06-19', 0, '0945678901', 'Ha Nam', 88),
('emi fukada', '2004-09-09', 0, '0956789012', 'Ha Noi', 25),
('Mai Hoang Vit', '2003-11-20', 1, '0967890123', 'Hai Duong', 78),
('Hoang Dieu Linh', '2002-10-10', 1, '0978901234', 'Quang Ninh', 95),
('Dang Quang Quac', '2004-04-04', 1, '0989012345', 'Thai Binh', 60);

SET SQL_SAFE_UPDATES = 0;

UPDATE Student
SET point = 60
WHERE sex = 1;

SET SQL_SAFE_UPDATES = 1;   -- bật lại nếu muốn

DELETE FROM Student
WHERE point < 30;

SELECT student_id, full_name, sex, point
FROM Student;

SELECT full_name, date_of_birth, sex, point
FROM Student
WHERE point >= 80;

SELECT 
    student_id,
    full_name,
    CASE 
        WHEN sex = 1 THEN 'Nam'
        ELSE 'Nữ'
    END AS sex,
    point
FROM Student;


