CREATE DATABASE DEMO_SS4;
USE DEMO_SS4;

-- Tạo bảng Phòng Ban trước
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- Tạo bảng Nhân Viên sau (có khóa ngoại tham chiếu đến departments)
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10, 2),
    status VARCHAR(20) DEFAULT 'active',
    department_id INT,
    CONSTRAINT fk_dept FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

-- Thêm dữ liệu vào bảng departments
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT Development', 'Hanoi'),
(20, 'Human Resources', 'Da Nang'),
(30, 'Sales & Marketing', 'HCM City'),
(40, 'R&D', 'Hanoi');

-- Thêm dữ liệu vào bảng employees
INSERT INTO employees (full_name, salary, status, department_id) VALUES
('Nguyen Van A', 15000, 'active', 10),
('Tran Thi B', 25000, 'active', 10),
('Le Van C', 12000, 'inactive', 10),
('Pham Minh D', 30000, 'active', 20),
('Hoang Lan E', 18000, 'active', 30),
('Do Hung F', 45000, 'active', 10),
('Bui Bich G', 22000, 'active', 30),
('Dang Van H', 10000, 'inactive', 20);	

SELECT department_id, salary
FROM employees
WHERE status = 'active'
GROUP BY department_id, salary
HAVING sum(salary) > 15000
ORDER BY salary DESC	
LIMIT 2 OFFSET 2;		


-- AS(Alias)
-- lấy dữ liệu từ bảng emplyees và đặt tên là tiếng việt
select employee_id AS 'Mã nhân viên', full_name AS 'Họ và tên', salary AS 'Lương'
from employees;


-- CASE
select e.employee_id, e.full_name, e.status,
	CASE 
		e.status 
		WHEN 'active' THEN 'Đang hoạt động' 
		WHEN 'inactive' THEN 'Ngừng hoạt động hoạt động' 		
	END as 'Trạng thái tiếng việt'
from employees e;


-- lấy ra thêm 1 cột 'đánh giá', nếu lương nhân viên lớn hơn 35000 thì hiện 'cao', ngược lại 'trung bình'
select e.employee_id, e.full_name, e.salary,
	CASE 
		WHEN e.salary > 35000 THEN 'cao' 
		WHEN e.salary < 35000 THEN 'Trung bình' 
    END as 'Đánh giá'
from employees e;