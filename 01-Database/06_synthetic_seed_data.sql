-- ====================================================================
-- PNR IT SOLUTIONS - PEOPLEHUB ENTERPRISE EMPLOYEE MANAGEMENT SYSTEM
-- File: 01-Database/06_synthetic_seed_data.sql
-- Description: Deterministic Synthetic Master Data & 250 Employees
--              Matching Blueprint Specifications (Pages 2, 6, 8)
-- ====================================================================

-- 1. LOCATIONS (Hyderabad, Bengaluru, Chennai, Pune)
INSERT INTO pnr_locations (city, office_name, address_line, country, timezone)
VALUES ('Hyderabad', 'PNR Wave Cyber Tower', 'Hitec City, Madhapur, Hyderabad, Telangana 500081', 'India', 'Asia/Kolkata');

INSERT INTO pnr_locations (city, office_name, address_line, country, timezone)
VALUES ('Bengaluru', 'PNR Horizon Tech Park', 'Outer Ring Road, Bellandur, Bengaluru, Karnataka 560103', 'India', 'Asia/Kolkata');

INSERT INTO pnr_locations (city, office_name, address_line, country, timezone)
VALUES ('Chennai', 'PNR Pinnacle IT Corridor', 'Old Mahabalipuram Rd, Sholinganallur, Chennai, Tamil Nadu 600119', 'India', 'Asia/Kolkata');

INSERT INTO pnr_locations (city, office_name, address_line, country, timezone)
VALUES ('Pune', 'PNR Synergy Software Hub', 'Phase 1, Hinjewadi Rajiv Gandhi Infotech Park, Pune, Maharashtra 411057', 'India', 'Asia/Kolkata');

-- 2. DESIGNATIONS (Grades & Bands)
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Associate Software Engineer', 'L1', 400000, 650000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Software Engineer', 'L2', 650000, 1100000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Senior Software Engineer', 'L3', 1100000, 1800000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Technical Lead', 'L4', 1800000, 2600000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Project Manager', 'M1', 2200000, 3200000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('HR Specialist', 'L2', 500000, 900000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('HR Manager', 'M1', 1500000, 2400000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Finance Analyst', 'L2', 550000, 1000000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Finance Manager', 'M1', 1600000, 2500000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('Operations Lead', 'L4', 1200000, 1900000);
INSERT INTO pnr_designations (title, grade, min_salary, max_salary) VALUES ('VP of Technology', 'E1', 3500000, 6000000);

-- 3. DEPARTMENTS (Eng=Hyderabad, Ops=Pune, Fin=Chennai, SLS=Hyderabad, HR=Bengaluru)
INSERT INTO pnr_departments (name, code, location_id) VALUES ('Engineering', 'ENG', 1);
INSERT INTO pnr_departments (name, code, location_id) VALUES ('Operations', 'OPS', 4);
INSERT INTO pnr_departments (name, code, location_id) VALUES ('Finance', 'FIN', 3);
INSERT INTO pnr_departments (name, code, location_id) VALUES ('Sales & Support', 'SLS', 1);
INSERT INTO pnr_departments (name, code, location_id) VALUES ('Human Resources', 'HR', 2);

-- 4. ROLES
INSERT INTO pnr_roles (role_name, description) VALUES ('SYS_ADMIN', 'System Administrator with full security and audit authority');
INSERT INTO pnr_roles (role_name, description) VALUES ('HR_MGR', 'Human Resources Manager with employee lifecycle and leave authority');
INSERT INTO pnr_roles (role_name, description) VALUES ('PROJ_MGR', 'Project Manager managing assignments, timesheets and approvals');
INSERT INTO pnr_roles (role_name, description) VALUES ('EMPLOYEE', 'Employee Self-Service (profile, attendance, leave, payslips)');
INSERT INTO pnr_roles (role_name, description) VALUES ('FIN_MGR', 'Finance Manager managing payroll, salary revisions and tax');
INSERT INTO pnr_roles (role_name, description) VALUES ('INT_ADMIN', 'Integration Administrator monitoring OIC/ORDS interfaces');

-- 5. LEAVE TYPES
INSERT INTO pnr_leave_types (name, code, annual_allowance, carry_forward, is_paid) VALUES ('Casual Leave', 'CL', 12, 'N', 'Y');
INSERT INTO pnr_leave_types (name, code, annual_allowance, carry_forward, is_paid) VALUES ('Sick Leave', 'SL', 10, 'N', 'Y');
INSERT INTO pnr_leave_types (name, code, annual_allowance, carry_forward, is_paid) VALUES ('Earned Leave', 'EL', 15, 'Y', 'Y');
INSERT INTO pnr_leave_types (name, code, annual_allowance, carry_forward, is_paid) VALUES ('Maternity Leave', 'ML', 180, 'N', 'Y');
INSERT INTO pnr_leave_types (name, code, annual_allowance, carry_forward, is_paid) VALUES ('Unpaid Leave', 'LWP', 0, 'N', 'N');

-- 6. CORE LEADERSHIP EMPLOYEES (Blueprint Page 8 Examples)
-- PNR1001: Arjun Kumar, Engineering, Hyderabad (VP/Director)
INSERT INTO pnr_employees (employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status)
VALUES ('PNR1001', 'Arjun', 'Kumar', 'arjun.kumar@example.invalid', '+91 9848011001', 1, 11, 1, NULL, DATE '2020-01-10', 'ACTIVE');

-- PNR1002: Priya Sharma, HR, Bengaluru (HR Manager)
INSERT INTO pnr_employees (employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status)
VALUES ('PNR1002', 'Priya', 'Sharma', 'priya.sharma@example.invalid', '+91 9848011002', 5, 7, 2, 1, DATE '2020-03-15', 'ACTIVE');

-- PNR1003: Rahul Reddy, Engineering, Hyderabad (Tech Lead)
INSERT INTO pnr_employees (employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status)
VALUES ('PNR1003', 'Rahul', 'Reddy', 'rahul.reddy@example.invalid', '+91 9848011003', 1, 4, 1, 1, DATE '2021-02-01', 'ACTIVE');

-- PNR1004: Sneha Rao, Finance, Chennai (Finance Manager)
INSERT INTO pnr_employees (employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status)
VALUES ('PNR1004', 'Sneha', 'Rao', 'sneha.rao@example.invalid', '+91 9848011004', 3, 9, 3, 1, DATE '2020-06-20', 'ACTIVE');

-- PNR1005: Kiran Patel, Operations, Pune (Operations Manager)
INSERT INTO pnr_employees (employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status)
VALUES ('PNR1005', 'Kiran', 'Patel', 'kiran.patel@example.invalid', '+91 9848011005', 2, 10, 4, 1, DATE '2020-09-01', 'ACTIVE');

-- Update department managers to point to leadership
UPDATE pnr_departments SET manager_id = 1 WHERE dept_id = 1; -- Eng: Arjun
UPDATE pnr_departments SET manager_id = 5 WHERE dept_id = 2; -- Ops: Kiran
UPDATE pnr_departments SET manager_id = 4 WHERE dept_id = 3; -- Fin: Sneha
UPDATE pnr_departments SET manager_id = 3 WHERE dept_id = 4; -- SLS: Rahul
UPDATE pnr_departments SET manager_id = 2 WHERE dept_id = 5; -- HR: Priya

-- 7. USERS & ROLES FOR LEADERSHIP
INSERT INTO pnr_users (employee_id, username, status) VALUES (1, 'arjun.admin', 'ACTIVE');
INSERT INTO pnr_users (employee_id, username, status) VALUES (2, 'priya.hr', 'ACTIVE');
INSERT INTO pnr_users (employee_id, username, status) VALUES (3, 'rahul.pm', 'ACTIVE');
INSERT INTO pnr_users (employee_id, username, status) VALUES (4, 'sneha.fin', 'ACTIVE');
INSERT INTO pnr_users (employee_id, username, status) VALUES (5, 'kiran.ops', 'ACTIVE');

-- Map Roles
INSERT INTO pnr_user_roles (user_id, role_id) VALUES (1, 1); -- Arjun -> SYS_ADMIN
INSERT INTO pnr_user_roles (user_id, role_id) VALUES (2, 2); -- Priya -> HR_MGR
INSERT INTO pnr_user_roles (user_id, role_id) VALUES (3, 3); -- Rahul -> PROJ_MGR
INSERT INTO pnr_user_roles (user_id, role_id) VALUES (4, 5); -- Sneha -> FIN_MGR
INSERT INTO pnr_user_roles (user_id, role_id) VALUES (5, 4); -- Kiran -> EMPLOYEE

-- Initial Salary & Balances for Leadership
INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction) VALUES (1, DATE '2020-01-10', 300000, 90000, 36000);
INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction) VALUES (2, DATE '2020-03-15', 140000, 42000, 16800);
INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction) VALUES (3, DATE '2021-02-01', 160000, 48000, 19200);
INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction) VALUES (4, DATE '2020-06-20', 150000, 45000, 18000);
INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction) VALUES (5, DATE '2020-09-01', 120000, 36000, 14400);

-- Allocate leave balances and today's attendance for leadership (1..5)
BEGIN
    FOR i IN 1..5 LOOP
        INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days) VALUES (i, 1, 2026, 12, 2, 0);
        INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days) VALUES (i, 2, 2026, 10, 1, 0);
        INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days) VALUES (i, 3, 2026, 15, 4, 0);
        INSERT INTO pnr_attendance (employee_id, work_date, check_in, check_out, hours_worked, status, source)
        VALUES (i, TRUNC(SYSDATE), SYSTIMESTAMP - INTERVAL '8' HOUR, SYSTIMESTAMP, 8.0, 'PRESENT', 'WEB');
    END LOOP;
    COMMIT;
END;
/

-- 8. EXPAND TO 250 DETERMINISTIC SYNTHETIC EMPLOYEES (Page 2 Blueprint Distribution)
-- Engineering: 120 (Loc 1), Operations: 45 (Loc 4), Finance: 30 (Loc 3), Sales: 30 (Loc 1), HR: 25 (Loc 2)
DECLARE
    TYPE t_names IS TABLE OF VARCHAR2(50);
    v_firsts t_names := t_names('Aarav','Aditya','Ananya','Deepak','Divya','Gaurav','Harsh','Isha','Jatin','Kavita',
                                'Manish','Meera','Naveen','Neha','Pooja','Pranav','Ramesh','Rhea','Sanjay','Shweta',
                                'Siddharth','Tanvi','Tarun','Varun','Vikas','Akash','Bhavna','Chirag','Devika','Esha');
    v_lasts  t_names := t_names('Verma','Nair','Deshmukh','Iyer','Banerjee','Menon','Chatterjee','Bhat','Kapoor','Malhotra',
                                'Choudhury','Saxena','Mishra','Joshi','Kulkarni','Chauhan','Gupta','Singhal','Aggarwal','Pillai');
    
    v_emp_id NUMBER;
    v_code   VARCHAR2(20);
    v_fname  VARCHAR2(50);
    v_lname  VARCHAR2(50);
    v_email  VARCHAR2(100);
    v_dept   NUMBER;
    v_desig  NUMBER;
    v_loc    NUMBER;
    v_mgr    NUMBER;
    v_sal    NUMBER;
BEGIN
    FOR i IN 6..250 LOOP
        v_code  := 'PNR' || TO_CHAR(1000 + i);
        v_fname := v_firsts(MOD(i, 30) + 1);
        v_lname := v_lasts(MOD(i, 20) + 1);
        v_email := LOWER(v_fname) || '.' || LOWER(v_lname) || TO_CHAR(i) || '@example.invalid';
        
        -- Exact Department Distribution mapping to Blueprint Page 2
        IF i <= 120 THEN
            v_dept := 1; v_loc := 1; v_mgr := 3; v_desig := MOD(i, 4) + 1; v_sal := 45000 + (MOD(i, 20) * 3000);
        ELSIF i <= 165 THEN
            v_dept := 2; v_loc := 4; v_mgr := 5; v_desig := 10; v_sal := 40000 + (MOD(i, 15) * 2500);
        ELSIF i <= 195 THEN
            v_dept := 3; v_loc := 3; v_mgr := 4; v_desig := 8; v_sal := 42000 + (MOD(i, 15) * 2000);
        ELSIF i <= 225 THEN
            v_dept := 4; v_loc := 1; v_mgr := 3; v_desig := 2; v_sal := 38000 + (MOD(i, 15) * 2200);
        ELSE
            v_dept := 5; v_loc := 2; v_mgr := 2; v_desig := 6; v_sal := 36000 + (MOD(i, 10) * 1800);
        END IF;

        INSERT INTO pnr_employees (
            employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status
        ) VALUES (
            v_code,
            v_fname,
            v_lname,
            v_email,
            '+91 98480' || LPAD(TO_CHAR(i), 5, '0'),
            v_dept,
            v_desig,
            v_loc,
            v_mgr,
            DATE '2022-01-01' + MOD(i * 7, 1200),
            'ACTIVE'
        ) RETURNING employee_id INTO v_emp_id;

        -- Create Salary Detail
        INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction)
        VALUES (v_emp_id, SYSDATE - 180, v_sal, v_sal * 0.30, v_sal * 0.12);

        -- Allocate Leave Balance
        INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days)
        VALUES (v_emp_id, 1, 2026, 12, MOD(i, 4), 0);
        INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days)
        VALUES (v_emp_id, 2, 2026, 10, MOD(i, 3), 0);
        INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days)
        VALUES (v_emp_id, 3, 2026, 15, MOD(i, 5), 0);

        -- Today's Attendance matching Blueprint Dashboard targets:
        -- Target: 218 Present, 12 On Leave, 20 Other (total 250)
        IF i <= 218 THEN
            INSERT INTO pnr_attendance (employee_id, work_date, check_in, check_out, hours_worked, status, source)
            VALUES (v_emp_id, TRUNC(SYSDATE), SYSTIMESTAMP - INTERVAL '8' HOUR, SYSTIMESTAMP, 8.0, 'PRESENT', 'WEB');
        ELSIF i <= 230 THEN
            INSERT INTO pnr_attendance (employee_id, work_date, status, source)
            VALUES (v_emp_id, TRUNC(SYSDATE), 'ON_LEAVE', 'WEB');
            -- Add matching leave request
            INSERT INTO pnr_leave_requests (employee_id, leave_type_id, start_date, end_date, days, reason, status, approver_id, decided_at)
            VALUES (v_emp_id, 1, TRUNC(SYSDATE), TRUNC(SYSDATE) + 2, 3, 'Personal errand / Family function', 'APPROVED', v_mgr, SYSTIMESTAMP - INTERVAL '1' DAY);
        ELSE
            INSERT INTO pnr_attendance (employee_id, work_date, status, source)
            VALUES (v_emp_id, TRUNC(SYSDATE), 'HALF_DAY', 'WEB');
        END IF;
    END LOOP;
    COMMIT;
END;
/

-- 9. PROJECTS (18 Active Projects matching Blueprint Page 2 & 3 targets)
INSERT INTO pnr_projects (code, name, client, start_date, end_date, status, manager_id, budget)
VALUES ('PRJ-FIN-01', 'Cloud Banking Modernization', 'Standard Chartered Global', DATE '2026-01-15', DATE '2026-12-31', 'ACTIVE', 3, 12000000);

INSERT INTO pnr_projects (code, name, client, start_date, end_date, status, manager_id, budget)
VALUES ('PRJ-RET-02', 'Omnichannel Retail Analytics', 'Target Retail Inc', DATE '2026-02-01', DATE '2026-11-30', 'ACTIVE', 3, 8500000);

INSERT INTO pnr_projects (code, name, client, start_date, end_date, status, manager_id, budget)
VALUES ('PRJ-HLT-03', 'Patient Telehealth Portal', 'Apollo Healthcare', DATE '2026-03-01', DATE '2026-10-31', 'ACTIVE', 3, 9500000);

INSERT INTO pnr_projects (code, name, client, start_date, end_date, status, manager_id, budget)
VALUES ('PRJ-LOG-04', 'Supply Chain Visibility Engine', 'FedEx Logistics', DATE '2026-01-01', DATE '2026-12-15', 'ACTIVE', 3, 11000000);

INSERT INTO pnr_projects (code, name, client, start_date, end_date, status, manager_id, budget)
VALUES ('PRJ-TEL-05', '5G Network Provisioning Suite', 'Airtel Enterprise', DATE '2026-04-01', DATE '2027-03-31', 'ACTIVE', 3, 14000000);

-- Generate 13 additional projects to hit exact count of 18 active projects
BEGIN
    FOR p IN 6..18 LOOP
        INSERT INTO pnr_projects (code, name, client, start_date, status, manager_id, budget)
        VALUES ('PRJ-GEN-' || LPAD(TO_CHAR(p), 2, '0'), 'Digital Transformation Initiative ' || p, 'Enterprise Client ' || p, DATE '2026-01-01' + (p * 15), 'ACTIVE', 3, 5000000 + (p * 500000));
    END LOOP;
    COMMIT;
END;
/
