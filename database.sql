-- ============= DATABASE SCHEMA =============
-- Create database
CREATE DATABASE IF NOT EXISTS employee_db;
USE employee_db;

-- ============= TABLES =============

-- 1. Users table (for authentication)
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    role ENUM('admin', 'hr', 'employee') DEFAULT 'employee',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_username (username),
    INDEX idx_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Departments table
CREATE TABLE IF NOT EXISTS departments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    manager_id INT,
    budget DECIMAL(12, 2) DEFAULT 0,
    location VARCHAR(100),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Employees table
CREATE TABLE IF NOT EXISTS employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_code VARCHAR(20) UNIQUE,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    department VARCHAR(50),
    department_id INT,
    position VARCHAR(100),
    salary DECIMAL(10, 2),
    join_date DATE,
    birth_date DATE,
    gender ENUM('Male', 'Female', 'Other'),
    status ENUM('Active', 'Inactive', 'On Leave', 'Terminated') DEFAULT 'Active',
    address TEXT,
    city VARCHAR(50),
    country VARCHAR(50),
    photo VARCHAR(255),
    emergency_contact VARCHAR(100),
    emergency_phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL,
    INDEX idx_name (name),
    INDEX idx_email (email),
    INDEX idx_department (department),
    INDEX idx_status (status),
    INDEX idx_join_date (join_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Attendance table
CREATE TABLE IF NOT EXISTS attendance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    date DATE NOT NULL,
    check_in TIME,
    check_out TIME,
    status ENUM('Present', 'Absent', 'Late', 'Half Day', 'Holiday', 'Weekend') DEFAULT 'Present',
    overtime_hours DECIMAL(4, 2) DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    UNIQUE KEY unique_attendance (employee_id, date),
    INDEX idx_date (date),
    INDEX idx_employee (employee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 5. Leave requests table
CREATE TABLE IF NOT EXISTS leave_requests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    leave_type ENUM('Sick', 'Vacation', 'Personal', 'Maternity', 'Paternity', 'Other') NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    reason TEXT,
    status ENUM('Pending', 'Approved', 'Rejected', 'Cancelled') DEFAULT 'Pending',
    approved_by INT,
    approved_date DATETIME,
    comments TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (approved_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_employee (employee_id),
    INDEX idx_status (status),
    INDEX idx_dates (start_date, end_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. Salary history table
CREATE TABLE IF NOT EXISTS salary_history (
    id INT PRIMARY KEY AUTO_INCREMENT,
    employee_id INT NOT NULL,
    old_salary DECIMAL(10, 2),
    new_salary DECIMAL(10, 2),
    change_date DATE,
    reason VARCHAR(255),
    approved_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    FOREIGN KEY (approved_by) REFERENCES users(id) ON DELETE SET NULL,
    INDEX idx_employee (employee_id),
    INDEX idx_change_date (change_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 7. Projects table
CREATE TABLE IF NOT EXISTS projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    department_id INT,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(12, 2),
    status ENUM('Planning', 'Active', 'On Hold', 'Completed', 'Cancelled') DEFAULT 'Planning',
    project_manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL,
    FOREIGN KEY (project_manager_id) REFERENCES employees(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_dates (start_date, end_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 8. Project assignments table
CREATE TABLE IF NOT EXISTS project_assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    project_id INT NOT NULL,
    employee_id INT NOT NULL,
    role VARCHAR(100),
    assigned_date DATE,
    completed_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (employee_id) REFERENCES employees(id) ON DELETE CASCADE,
    UNIQUE KEY unique_assignment (project_id, employee_id),
    INDEX idx_project (project_id),
    INDEX idx_employee (employee_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ============= SAMPLE DATA =============

-- Insert sample users
INSERT INTO users (username, password, email, full_name, role) VALUES
('admin', 'admin123', 'admin@company.com', 'System Administrator', 'admin'),
('hr_manager', 'hr123', 'hr@company.com', 'HR Manager', 'hr'),
('john_doe', 'john123', 'john@company.com', 'John Doe', 'employee');

-- Insert sample departments
INSERT INTO departments (name, budget, location, description) VALUES
('IT', 500000, 'Building A, Floor 3', 'Information Technology Department'),
('HR', 200000, 'Building A, Floor 2', 'Human Resources Department'),
('Sales', 350000, 'Building B, Floor 1', 'Sales and Marketing Department'),
('Marketing', 250000, 'Building B, Floor 2', 'Marketing and Communications'),
('Finance', 300000, 'Building A, Floor 4', 'Finance and Accounting Department'),
('Operations', 400000, 'Building C', 'Operations Management'),
('R&D', 600000, 'Building D', 'Research and Development');

-- Insert sample employees
INSERT INTO employees (employee_code, name, email, phone, department, department_id, position, salary, join_date, birth_date, gender, status, address, city, country) VALUES
('EMP001', 'John Doe', 'john.doe@company.com', '123-456-7890', 'IT', 1, 'Senior Developer', 75000, '2020-01-15', '1990-05-20', 'Male', 'Active', '123 Main St', 'New York', 'USA'),
('EMP002', 'Jane Smith', 'jane.smith@company.com', '098-765-4321', 'HR', 2, 'HR Manager', 65000, '2019-03-20', '1988-08-15', 'Female', 'Active', '456 Oak Ave', 'New York', 'USA'),
('EMP003', 'Bob Wilson', 'bob.wilson@company.com', '555-123-4567', 'Sales', 3, 'Sales Executive', 55000, '2021-06-10', '1992-12-10', 'Male', 'Active', '789 Pine Rd', 'Chicago', 'USA'),
('EMP004', 'Alice Brown', 'alice.brown@company.com', '777-888-9999', 'Marketing', 4, 'Marketing Specialist', 60000, '2020-09-05', '1991-03-25', 'Female', 'On Leave', '321 Elm St', 'Boston', 'USA'),
('EMP005', 'Charlie Davis', 'charlie.davis@company.com', '444-555-6666', 'IT', 1, 'Junior Developer', 45000, '2022-01-10', '1995-07-30', 'Male', 'Active', '654 Maple Dr', 'Seattle', 'USA'),
('EMP006', 'Diana Prince', 'diana.prince@company.com', '111-222-3333', 'Finance', 5, 'Financial Analyst', 70000, '2019-11-15', '1989-09-18', 'Female', 'Active', '987 Cedar Ln', 'San Francisco', 'USA'),
('EMP007', 'Edward Norton', 'edward.norton@company.com', '999-888-7777', 'Operations', 6, 'Operations Manager', 80000, '2018-05-20', '1987-01-12', 'Male', 'Active', '147 Birch St', 'Los Angeles', 'USA'),
('EMP008', 'Fiona Green', 'fiona.green@company.com', '666-555-4444', 'R&D', 7, 'Research Scientist', 85000, '2020-03-08', '1990-11-22', 'Female', 'Active', '258 Spruce Ave', 'Austin', 'USA'),
('EMP009', 'George Miller', 'george.miller@company.com', '333-222-1111', 'IT', 1, 'DevOps Engineer', 72000, '2021-02-14', '1993-06-05', 'Male', 'Active', '369 Willow Rd', 'Denver', 'USA'),
('EMP010', 'Helen Turner', 'helen.turner@company.com', '222-333-4444', 'HR', 2, 'HR Assistant', 40000, '2022-07-01', '1994-04-17', 'Female', 'Active', '741 Ash Ct', 'Portland', 'USA');

-- Update department managers
UPDATE departments SET manager_id = 1 WHERE name = 'IT';
UPDATE departments SET manager_id = 2 WHERE name = 'HR';
UPDATE departments SET manager_id = 3 WHERE name = 'Sales';
UPDATE departments SET manager_id = 4 WHERE name = 'Marketing';
UPDATE departments SET manager_id = 6 WHERE name = 'Finance';
UPDATE departments SET manager_id = 7 WHERE name = 'Operations';
UPDATE departments SET manager_id = 8 WHERE name = 'R&D';

-- Insert sample attendance records
INSERT INTO attendance (employee_id, date, check_in, check_out, status) VALUES
(1, CURDATE(), '09:00:00', '18:00:00', 'Present'),
(2, CURDATE(), '08:45:00', '17:30:00', 'Present'),
(3, CURDATE(), '09:15:00', '18:30:00', 'Late'),
(4, CURDATE(), NULL, NULL, 'Absent'),
(5, CURDATE(), '09:00:00', '18:00:00', 'Present'),
(6, CURDATE(), '08:30:00', '17:00:00', 'Present'),
(7, CURDATE(), '09:00:00', '19:00:00', 'Present'),
(8, CURDATE(), '09:30:00', '18:00:00', 'Late'),
(9, CURDATE(), '09:00:00', '18:00:00', 'Present'),
(10, CURDATE(), '09:00:00', '13:00:00', 'Half Day');

-- Insert sample leave requests
INSERT INTO leave_requests (employee_id, leave_type, start_date, end_date, reason, status) VALUES
(4, 'Vacation', DATE_ADD(CURDATE(), INTERVAL 7 DAY), DATE_ADD(CURDATE(), INTERVAL 14 DAY), 'Family vacation', 'Approved'),
(5, 'Sick', CURDATE(), DATE_ADD(CURDATE(), INTERVAL 2 DAY), 'Flu symptoms', 'Pending'),
(3, 'Personal', DATE_ADD(CURDATE(), INTERVAL 30 DAY), DATE_ADD(CURDATE(), INTERVAL 32 DAY), 'Personal matters', 'Pending');

-- Insert sample projects
INSERT INTO projects (name, description, department_id, start_date, end_date, budget, status, project_manager_id) VALUES
('Website Redesign', 'Complete redesign of company website', 1, '2024-01-01', '2024-06-30', 150000, 'Active', 1),
('Sales Campaign Q1', 'Q1 2024 sales campaign', 3, '2024-01-01', '2024-03-31', 50000, 'Active', 3),
('Employee Training Program', 'Annual employee development program', 2, '2024-02-01', '2024-12-31', 75000, 'Planning', 2),
('Product Launch X', 'New product launch campaign', 4, '2024-03-01', '2024-05-31', 100000, 'Planning', 4);

-- Insert sample project assignments
INSERT INTO project_assignments (project_id, employee_id, role, assigned_date) VALUES
(1, 1, 'Project Lead', '2024-01-01'),
(1, 5, 'Developer', '2024-01-01'),
(1, 9, 'DevOps', '2024-01-01'),
(2, 3, 'Campaign Manager', '2024-01-01'),
(3, 2, 'Program Coordinator', '2024-02-01'),
(3, 10, 'Assistant', '2024-02-01');

-- Insert sample salary history
INSERT INTO salary_history (employee_id, old_salary, new_salary, change_date, reason, approved_by) VALUES
(1, 70000, 75000, '2023-01-01', 'Annual raise', 1),
(2, 60000, 65000, '2023-01-01', 'Performance bonus', 1),
(5, 40000, 45000, '2023-06-01', 'Promotion', 1);

-- ============= VIEWS =============

-- Create view for employee dashboard
CREATE OR REPLACE VIEW employee_dashboard AS
SELECT 
    e.id,
    e.employee_code,
    e.name,
    e.email,
    e.phone,
    e.department,
    d.name as department_name,
    e.position,
    e.salary,
    e.join_date,
    e.status,
    TIMESTAMPDIFF(YEAR, e.join_date, CURDATE()) as years_of_service,
    (SELECT COUNT(*) FROM project_assignments pa WHERE pa.employee_id = e.id) as total_projects,
    (SELECT COUNT(*) FROM attendance a WHERE a.employee_id = e.id AND a.status = 'Present' AND MONTH(a.date) = MONTH(CURDATE())) as present_days_this_month
FROM employees e
LEFT JOIN departments d ON e.department_id = d.id;

-- Create view for department summary
CREATE OR REPLACE VIEW department_summary AS
SELECT 
    d.id,
    d.name,
    d.budget,
    COUNT(DISTINCT e.id) as employee_count,
    AVG(e.salary) as avg_salary,
    SUM(e.salary) as total_salary,
    COUNT(DISTINCT p.id) as active_projects,
    (SELECT e2.name FROM employees e2 WHERE e2.id = d.manager_id) as manager_name
FROM departments d
LEFT JOIN employees e ON d.id = e.department_id AND e.status = 'Active'
LEFT JOIN projects p ON d.id = p.department_id AND p.status = 'Active'
GROUP BY d.id;

-- ============= STORED PROCEDURES =============

-- Procedure to calculate monthly salary
DELIMITER //
CREATE PROCEDURE CalculateMonthlySalary(IN month INT, IN year INT)
BEGIN
    SELECT 
        e.name,
        e.department,
        e.salary as base_salary,
        COUNT(a.id) as present_days,
        SUM(a.overtime_hours) as total_overtime,
        e.salary as monthly_salary,
        (e.salary * 0.1) as allowances,
        (e.salary * 1.1) as total_payment
    FROM employees e
    LEFT JOIN attendance a ON e.id = a.employee_id 
        AND MONTH(a.date) = month 
        AND YEAR(a.date) = year
        AND a.status = 'Present'
    WHERE e.status = 'Active'
    GROUP BY e.id;
END //
DELIMITER ;

-- Procedure to approve leave request
DELIMITER //
CREATE PROCEDURE ApproveLeaveRequest(
    IN request_id INT,
    IN approver_id INT,
    IN comments TEXT
)
BEGIN
    UPDATE leave_requests 
    SET 
        status = 'Approved',
        approved_by = approver_id,
        approved_date = NOW(),
        comments = comments
    WHERE id = request_id;
END //
DELIMITER ;

-- ============= TRIGGERS =============

-- Trigger to generate employee code
DELIMITER //
CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    IF NEW.employee_code IS NULL THEN
        SET NEW.employee_code = CONCAT('EMP', LPAD((SELECT AUTO_INCREMENT FROM information_schema.tables WHERE table_name = 'employees' AND table_schema = DATABASE()), 3, '0'));
    END IF;
END //
DELIMITER ;

-- Trigger to log salary changes
DELIMITER //
CREATE TRIGGER after_employee_salary_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    IF NEW.salary != OLD.salary THEN
        INSERT INTO salary_history (employee_id, old_salary, new_salary, change_date, reason)
        VALUES (NEW.id, OLD.salary, NEW.salary, CURDATE(), 'Salary updated');
    END IF;
END //
DELIMITER ;

-- ============= INDEXES FOR OPTIMIZATION =============
-- Already included inline with table creation

-- ============= USER PRIVILEGES =============
-- Grant appropriate privileges
-- GRANT SELECT, INSERT, UPDATE ON employee_db.* TO 'app_user'@'localhost';
-- GRANT ALL PRIVILEGES ON employee_db.* TO 'admin_user'@'localhost';

-- ============= FUNCTIONS =============

-- Function to calculate leave balance
DELIMITER //
CREATE FUNCTION GetLeaveBalance(emp_id INT, leave_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE total_leaves INT DEFAULT 21; -- Annual leave quota
    DECLARE used_leaves INT;
    
    SELECT COUNT(DISTINCT date) INTO used_leaves
    FROM (
        SELECT DATE_ADD(start_date, INTERVAL seq DAY) as date
        FROM leave_requests
        CROSS JOIN (
            SELECT 0 as seq UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 
            UNION SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7
            UNION SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11
            UNION SELECT 12 UNION SELECT 13 UNION SELECT 14
        ) as sequence
        WHERE employee_id = emp_id 
            AND status = 'Approved'
            AND YEAR(start_date) = leave_year
            AND DATE_ADD(start_date, INTERVAL seq DAY) <= end_date
    ) as leave_dates;
    
    RETURN total_leaves - IFNULL(used_leaves, 0);
END //
DELIMITER ;

-- ============= SAMPLE QUERIES FOR TESTING =============

-- Get all active employees with department info
-- SELECT * FROM employee_dashboard WHERE status = 'Active';

-- Get department statistics
-- SELECT * FROM department_summary;

-- Get today's attendance
-- SELECT e.name, a.check_in, a.check_out, a.status 
-- FROM attendance a 
-- JOIN employees e ON a.employee_id = e.id 
-- WHERE a.date = CURDATE();

-- Get pending leave requests
-- SELECT e.name, l.leave_type, l.start_date, l.end_date, l.reason 
-- FROM leave_requests l 
-- JOIN employees e ON l.employee_id = e.id 
-- WHERE l.status = 'Pending';

-- Calculate monthly salary
-- CALL CalculateMonthlySalary(MONTH(CURDATE()), YEAR(CURDATE()));

-- Get employee leave balance
-- SELECT GetLeaveBalance(1, YEAR(CURDATE())) as leave_balance;