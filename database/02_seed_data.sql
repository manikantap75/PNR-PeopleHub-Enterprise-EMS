-- =====================================================
-- Employee Management System (EMS)
-- 02_seed_data.sql : Initial Sample Data
-- =====================================================

-- Insert Departments
INSERT INTO departments (dept_name, manager_name, location)
VALUES ('Human Resources', 'Sarah Jenkins', 'Hyderabad - Tech Park 1');

INSERT INTO departments (dept_name, manager_name, location)
VALUES ('Cloud Engineering', 'Vikram Patel', 'Bengaluru - SEZ Wing B');

INSERT INTO departments (dept_name, manager_name, location)
VALUES ('Finance & Payroll', 'Anita Sharma', 'Mumbai - Corporate Tower');

INSERT INTO departments (dept_name, manager_name, location)
VALUES ('Quality Assurance', 'Rajesh Nair', 'Pune - Hinjewadi Campus');

-- Insert Employees
INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, salary, hire_date, manager_email, employment_type, status)
VALUES ('Aarav', 'Sharma', 'aarav.sharma@company.com', '+91 9876543210', 'Cloud Architect', 2, 120000.00, DATE '2023-01-15', 'vikram.patel@company.com', 'FULL_TIME', 'ACTIVE');

INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, salary, hire_date, manager_email, employment_type, status)
VALUES ('Priya', 'Reddy', 'priya.reddy@company.com', '+91 9876543211', 'Oracle APEX Developer', 2, 75000.00, DATE '2023-06-01', 'vikram.patel@company.com', 'FULL_TIME', 'ACTIVE');

INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, salary, hire_date, manager_email, employment_type, status)
VALUES ('Rohan', 'Verma', 'rohan.verma@company.com', '+91 9876543212', 'Integration Specialist', 2, 85000.00, DATE '2023-04-10', 'vikram.patel@company.com', 'FULL_TIME', 'ACTIVE');

INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, salary, hire_date, manager_email, employment_type, status)
VALUES ('Neha', 'Kulkarni', 'neha.k@company.com', '+91 9876543213', 'HR Generalist', 1, 60000.00, DATE '2022-09-20', 'sarah.jenkins@company.com', 'FULL_TIME', 'ACTIVE');

INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, salary, hire_date, manager_email, employment_type, status)
VALUES ('Siddharth', 'Mehta', 'siddharth.m@company.com', '+91 9876543214', 'Financial Analyst', 3, 70000.00, DATE '2023-08-01', 'anita.sharma@company.com', 'FULL_TIME', 'ACTIVE');

-- Insert Sample Leave Requests
INSERT INTO leave_requests (emp_id, leave_type, start_date, end_date, reason, status, approver_email, decision_date, manager_comments)
VALUES (1, 'ANNUAL', DATE '2026-12-20', DATE '2026-12-26', 'Year-end family vacation', 'APPROVED', 'vikram.patel@company.com', SYSDATE - 5, 'Approved. Enjoy your holidays!');

INSERT INTO leave_requests (emp_id, leave_type, start_date, end_date, reason, status, approver_email)
VALUES (2, 'CASUAL', DATE '2026-12-01', DATE '2026-12-02', 'Personal errands in hometown', 'PENDING', 'vikram.patel@company.com');

INSERT INTO leave_requests (emp_id, leave_type, start_date, end_date, reason, status, approver_email)
VALUES (3, 'SICK', DATE '2026-11-20', DATE '2026-11-21', 'Fever and viral infection', 'APPROVED', 'vikram.patel@company.com', SYSDATE - 2, 'Approved. Take care and rest.');

COMMIT;
