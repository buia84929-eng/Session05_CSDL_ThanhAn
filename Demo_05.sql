CREATE DATABASE CNTT6_Session05;
USE CNTT6_Session05;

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

-- Tính tổng lương của các nhân viên đang làm việc (active) theo từng phòng ban.
-- Chỉ lấy những phòng ban có tổng lương lớn hơn 35,000. Sắp xếp kết quả từ cao xuống thấp
-- và chỉ lấy 2 phòng ban đứng đầu.

SELECT department_id, salary
FROM employees
WHERE status ='active'
GROUP BY department_id, salary
HAVING sum(salary) > 15000
ORDER BY salary DESC  
LIMIT 2 OFFSET 4; 

-- Toán tử AND . Ví dụ : lấy ra danh sách các nhân viên ngừng hoạt động và lương > 30000
SELECT  * FROM employees 
WHERE status ='inactive' AND salary > 10000;

-- Toán tử OR . Ví dụ lấy ra danh sách các nv ngừng hoạt động hoặc có lương > 30000
SELECT  * FROM employees 
WHERE status ='inactive' OR salary > 30000;

-- Câu lệnh AS (Alias)
-- Lấy dữ liệu từ bảng employees và đặt tên cột là tiếng việt
SELECT employee_id AS 'Mã nhân viên', full_name AS 'Họ và tên', salary AS 'Lương'
FROM employees;

SELECT d.department_id FROM departments AS d;






