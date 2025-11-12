 -- Tạo cơ sở dữ liệu
CREATE DATABASE CompanyDB;

-- Chọn cơ sở dữ liệu để sử dụng
USE CompanyDB;

-- Tạo bảng Employees
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
);
INSERT INTO Employees (FirstName, LastName)
VALUES ('Tên', 'Họ');
-- Chèn dữ liệu mẫu
INSERT INTO Employees (FirstName, LastName)
VALUES 
('An', 'Nguyen'),
('Binh', 'Tran'),
('Chi', 'Le'),
('Dung', 'Pham'),
('Hanh', 'Do');
 SELECT * FROM Employees;
-- 1. Chọn cơ sở dữ liệu cần làm việc
USE CompanyDB;

-- 2. Thêm cột HireDate (ngày tuyển dụng)
ALTER TABLE Employees
ADD COLUMN HireDate DATE;

-- 3. Thêm cột Salary (mức lương)
ALTER TABLE Employees
ADD COLUMN Salary INT;
DESCRIBE Employees;
 -- 1. Chọn cơ sở dữ liệu làm việc
USE CompanyDB;

-- 2. Thêm 3 nhân viên mới
INSERT INTO Employees (FirstName, LastName, HireDate, Salary)
VALUES
('Minh', 'Nguyen', '2023-05-10', 15000000),
('Linh', 'Tran', '2024-02-01', 18000000),
('Khang', 'Pham', '2022-11-20', 20000000);
SELECT * FROM Employees;
-- 1. Chọn cơ sở dữ liệu
USE CompanyDB;

-- 2. Cập nhật lương của nhân viên có EmployeeID = 2
UPDATE Employees
SET Salary = 4800
WHERE EmployeeID = 2;

-- 3. Cập nhật ngày tuyển dụng của nhân viên tên David
UPDATE Employees
SET HireDate = '2021-08-01'
WHERE FirstName = 'David';
INSERT INTO Employees (FirstName, LastName, HireDate, Salary)
VALUES ('David', 'Le', '2020-03-15', 6000);
SELECT * FROM Employees;
-- 1. Chọn cơ sở dữ liệu đang làm việc
USE CompanyDB;

-- 2. Xóa nhân viên có EmployeeID = 1
DELETE FROM Employees
WHERE EmployeeID = 1;

-- 3. Xóa tất cả nhân viên có lương nhỏ hơn 5000
DELETE FROM Employees
WHERE Salary < 5000;
SELECT * FROM Employees;
USE CompanyDB;

SELECT * 
FROM Employees;
SELECT * 
FROM Employees
WHERE Salary > 5000;
SELECT * 
FROM Employees
ORDER BY HireDate DESC;
USE CompanyDB;

ALTER TABLE Employees
ADD COLUMN Department VARCHAR(50);
UPDATE Employees SET Department = 'Sales' WHERE EmployeeID = 1;
UPDATE Employees SET Department = 'HR' WHERE EmployeeID = 2;
UPDATE Employees SET Department = 'IT' WHERE EmployeeID = 3;
SELECT Department, COUNT(*) AS SoLuongNhanVien
FROM Employees
GROUP BY Department;
SELECT Department, AVG(Salary) AS LuongTrungBinh
FROM Employees
GROUP BY Department;
SELECT Department, AVG(Salary) AS LuongTrungBinh
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 5000;



