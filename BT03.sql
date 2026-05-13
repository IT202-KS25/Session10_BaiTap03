CREATE DATABASE Hospital_DB;
USE Hospital_DB;

CREATE TABLE Patients (
  Patient_ID INT PRIMARY KEY,
  Full_Name  VARCHAR(100)
);

-- Bảng Khoa
CREATE TABLE Departments (
  Dept_ID   INT PRIMARY KEY,
  Dept_Name VARCHAR(100)
);

-- Bảng Hóa đơn (cầu nối)
CREATE TABLE Invoices (
  Invoice_ID INT PRIMARY KEY,
  Patient_ID INT,
  Dept_ID    INT,
  Amount     DECIMAL(10,2)
);

-- Dữ liệu mẫu
INSERT INTO Patients VALUES
  (1, 'Minh Thu'), 
  (2, 'Hồng Vân'), 
  (3, 'Cao Cường');

INSERT INTO Departments VALUES
  (1, 'Nội'), (2, 'Ngoại');

INSERT INTO Invoices VALUES
  (101, 1, 1, 500.00),  
  (102, 2, 1, 300.00),  
  (103, 3, 2, 1000.00); 
  
CREATE OR REPLACE VIEW Department_Revenue_View AS
	SELECT
	  d.Dept_Name AS Department,
	  COUNT(i.Patient_ID) AS Total_Patients,
	  SUM(i.Amount) AS Total_Revenue
	FROM Departments d
	JOIN Invoices i ON i.Dept_ID = d.Dept_ID
	GROUP BY d.Dept_ID, d.Dept_Name;
    
    
SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 9999999
WHERE Department = 'Nội'; -- --> Lỗi
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    