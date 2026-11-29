-- ====================================================================
-- PNR IT SOLUTIONS - PEOPLEHUB ENTERPRISE EMPLOYEE MANAGEMENT SYSTEM
-- File: 01-Database/04_business_logic_packages.sql
-- Description: Core PL/SQL Business Packages required by Blueprint Page 8
--              (PNR_EMPLOYEE_PKG, PNR_LEAVE_PKG, PNR_ATTENDANCE_PKG, PNR_PAYROLL_PKG)
-- ====================================================================

-- ====================================================================
-- 1. PNR_EMPLOYEE_PKG
-- ====================================================================
CREATE OR REPLACE PACKAGE pnr_employee_pkg AS
    PROCEDURE register_employee (
        p_first_name     IN VARCHAR2,
        p_last_name      IN VARCHAR2,
        p_email          IN VARCHAR2,
        p_phone          IN VARCHAR2,
        p_dept_id        IN NUMBER,
        p_designation_id IN NUMBER,
        p_location_id    IN NUMBER,
        p_manager_id     IN NUMBER,
        p_hire_date      IN DATE DEFAULT SYSDATE,
        p_basic_salary   IN NUMBER,
        p_employee_id    OUT NUMBER,
        p_employee_code  OUT VARCHAR2
    );

    PROCEDURE update_employee (
        p_employee_id    IN NUMBER,
        p_phone          IN VARCHAR2,
        p_dept_id        IN NUMBER,
        p_designation_id IN NUMBER,
        p_location_id    IN NUMBER,
        p_manager_id     IN NUMBER
    );

    PROCEDURE deactivate_employee (
        p_employee_id IN NUMBER,
        p_reason      IN VARCHAR2
    );
END pnr_employee_pkg;
/

CREATE OR REPLACE PACKAGE BODY pnr_employee_pkg AS
    PROCEDURE register_employee (
        p_first_name     IN VARCHAR2,
        p_last_name      IN VARCHAR2,
        p_email          IN VARCHAR2,
        p_phone          IN VARCHAR2,
        p_dept_id        IN NUMBER,
        p_designation_id IN NUMBER,
        p_location_id    IN NUMBER,
        p_manager_id     IN NUMBER,
        p_hire_date      IN DATE DEFAULT SYSDATE,
        p_basic_salary   IN NUMBER,
        p_employee_id    OUT NUMBER,
        p_employee_code  OUT VARCHAR2
    ) AS
        v_next_val NUMBER;
        v_code     VARCHAR2(20);
    BEGIN
        -- Generate deterministic sequence code e.g. PNR1001
        SELECT NVL(MAX(employee_id), 1000) + 1 INTO v_next_val FROM pnr_employees;
        v_code := 'PNR' || TO_CHAR(v_next_val);

        -- Validate manager doesn't self-reference
        IF p_manager_id IS NOT NULL AND p_manager_id = v_next_val THEN
            RAISE_APPLICATION_ERROR(-20001, 'Cyclic manager reference detected: Employee cannot manage themselves.');
        END IF;

        INSERT INTO pnr_employees (
            employee_code, first_name, last_name, email, phone, dept_id, designation_id, location_id, manager_id, hire_date, status
        ) VALUES (
            v_code, p_first_name, p_last_name, LOWER(p_email), p_phone, p_dept_id, p_designation_id, p_location_id, p_manager_id, NVL(p_hire_date, SYSDATE), 'ACTIVE'
        ) RETURNING employee_id INTO p_employee_id;

        p_employee_code := v_code;

        -- Create initial salary detail
        INSERT INTO pnr_salary_details (employee_id, effective_date, basic, allowance, deduction)
        VALUES (p_employee_id, NVL(p_hire_date, SYSDATE), p_basic_salary, p_basic_salary * 0.30, p_basic_salary * 0.12);

        -- Auto-allocate default leave balances (Casual=12, Sick=10, Earned=15)
        FOR lt IN (SELECT leave_type_id, annual_allowance FROM pnr_leave_types) LOOP
            INSERT INTO pnr_leave_balances (employee_id, leave_type_id, year, allocated_days, consumed_days, reserved_days)
            VALUES (p_employee_id, lt.leave_type_id, TO_NUMBER(TO_CHAR(SYSDATE, 'YYYY')), lt.annual_allowance, 0, 0);
        END LOOP;
    END register_employee;

    PROCEDURE update_employee (
        p_employee_id    IN NUMBER,
        p_phone          IN VARCHAR2,
        p_dept_id        IN NUMBER,
        p_designation_id IN NUMBER,
        p_location_id    IN NUMBER,
        p_manager_id     IN NUMBER
    ) AS
    BEGIN
        IF p_manager_id = p_employee_id THEN
            RAISE_APPLICATION_ERROR(-20002, 'Cyclic manager error: Employee cannot be their own manager.');
        END IF;

        UPDATE pnr_employees
        SET phone = p_phone,
            dept_id = p_dept_id,
            designation_id = p_designation_id,
            location_id = p_location_id,
            manager_id = p_manager_id,
            updated_at = CURRENT_TIMESTAMP
        WHERE employee_id = p_employee_id;
    END update_employee;

    PROCEDURE deactivate_employee (
        p_employee_id IN NUMBER,
        p_reason      IN VARCHAR2
    ) AS
    BEGIN
        UPDATE pnr_employees
        SET status = 'DEACTIVATED',
            updated_at = CURRENT_TIMESTAMP
        WHERE employee_id = p_employee_id;

        INSERT INTO pnr_audit_logs (actor_id, entity_type, entity_id, action, masked_change)
        VALUES (NULL, 'EMPLOYEE', p_employee_id, 'STATUS_CHANGE', 'Employee deactivated. Reason: ' || p_reason);
    END deactivate_employee;
END pnr_employee_pkg;
/

-- ====================================================================
-- 2. PNR_LEAVE_PKG (Atomic balance lock & approval)
-- ====================================================================
CREATE OR REPLACE PACKAGE pnr_leave_pkg AS
    PROCEDURE submit_leave_request (
        p_employee_id   IN NUMBER,
        p_leave_type_id IN NUMBER,
        p_start_date    IN DATE,
        p_end_date      IN DATE,
        p_reason        IN VARCHAR2,
        p_request_id    OUT NUMBER
    );

    PROCEDURE decide_leave_request (
        p_request_id   IN NUMBER,
        p_approver_id  IN NUMBER,
        p_decision     IN VARCHAR2, -- 'APPROVED' or 'REJECTED'
        p_notes        IN VARCHAR2
    );
END pnr_leave_pkg;
/

CREATE OR REPLACE PACKAGE BODY pnr_leave_pkg AS
    PROCEDURE submit_leave_request (
        p_employee_id   IN NUMBER,
        p_leave_type_id IN NUMBER,
        p_start_date    IN DATE,
        p_end_date      IN DATE,
        p_reason        IN VARCHAR2,
        p_request_id    OUT NUMBER
    ) AS
        v_days      NUMBER;
        v_available NUMBER;
        v_current_yr NUMBER := TO_NUMBER(TO_CHAR(p_start_date, 'YYYY'));
    BEGIN
        v_days := p_end_date - p_start_date + 1;
        IF v_days <= 0 THEN
            RAISE_APPLICATION_ERROR(-20010, 'End date must be greater than or equal to start date.');
        END IF;

        -- Check for overlapping active/pending leave requests
        FOR overlap IN (
            SELECT 1 FROM pnr_leave_requests
            WHERE employee_id = p_employee_id
              AND status IN ('PENDING', 'APPROVED')
              AND ((p_start_date BETWEEN start_date AND end_date) OR (p_end_date BETWEEN start_date AND end_date))
        ) LOOP
            RAISE_APPLICATION_ERROR(-20011, 'Leave dates overlap with an existing approved or pending request.');
        END LOOP;

        -- Atomic lock on balance row
        SELECT available_days INTO v_available
        FROM pnr_leave_balances
        WHERE employee_id = p_employee_id
          AND leave_type_id = p_leave_type_id
          AND year = v_current_yr
        FOR UPDATE;

        IF v_available < v_days THEN
            RAISE_APPLICATION_ERROR(-20012, 'Insufficient leave balance. Requested: ' || v_days || ', Available: ' || v_available);
        END IF;

        -- Reserve days
        UPDATE pnr_leave_balances
        SET reserved_days = reserved_days + v_days
        WHERE employee_id = p_employee_id
          AND leave_type_id = p_leave_type_id
          AND year = v_current_yr;

        -- Create request
        INSERT INTO pnr_leave_requests (employee_id, leave_type_id, start_date, end_date, days, reason, status)
        VALUES (p_employee_id, p_leave_type_id, p_start_date, p_end_date, v_days, p_reason, 'PENDING')
        RETURNING request_id INTO p_request_id;
    END submit_leave_request;

    PROCEDURE decide_leave_request (
        p_request_id   IN NUMBER,
        p_approver_id  IN NUMBER,
        p_decision     IN VARCHAR2,
        p_notes        IN VARCHAR2
    ) AS
        v_emp_id       NUMBER;
        v_lt_id        NUMBER;
        v_days         NUMBER;
        v_start_date   DATE;
        v_year         NUMBER;
    BEGIN
        SELECT employee_id, leave_type_id, days, start_date
        INTO v_emp_id, v_lt_id, v_days, v_start_date
        FROM pnr_leave_requests
        WHERE request_id = p_request_id AND status = 'PENDING'
        FOR UPDATE;

        v_year := TO_NUMBER(TO_CHAR(v_start_date, 'YYYY'));

        IF UPPER(p_decision) = 'APPROVED' THEN
            -- Deduct from balance atomically
            UPDATE pnr_leave_balances
            SET reserved_days = reserved_days - v_days,
                consumed_days = consumed_days + v_days
            WHERE employee_id = v_emp_id AND leave_type_id = v_lt_id AND year = v_year;

            UPDATE pnr_leave_requests
            SET status = 'APPROVED', approver_id = p_approver_id, decision_notes = p_notes, decided_at = CURRENT_TIMESTAMP
            WHERE request_id = p_request_id;
        ELSE
            -- Release reserved balance
            UPDATE pnr_leave_balances
            SET reserved_days = reserved_days - v_days
            WHERE employee_id = v_emp_id AND leave_type_id = v_lt_id AND year = v_year;

            UPDATE pnr_leave_requests
            SET status = 'REJECTED', approver_id = p_approver_id, decision_notes = p_notes, decided_at = CURRENT_TIMESTAMP
            WHERE request_id = p_request_id;
        END IF;

        -- Log in central approvals table
        INSERT INTO pnr_approvals (entity_type, entity_id, approver_id, decision, notes, decided_at)
        VALUES ('LEAVE', p_request_id, p_approver_id, UPPER(p_decision), p_notes, CURRENT_TIMESTAMP);
    END decide_leave_request;
END pnr_leave_pkg;
/

-- ====================================================================
-- 3. PNR_ATTENDANCE_PKG (Daily check-in / check-out / batch import)
-- ====================================================================
CREATE OR REPLACE PACKAGE pnr_attendance_pkg AS
    PROCEDURE record_punch (
        p_employee_id IN NUMBER,
        p_punch_time  IN TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
        p_source      IN VARCHAR2 DEFAULT 'WEB'
    );
END pnr_attendance_pkg;
/

CREATE OR REPLACE PACKAGE BODY pnr_attendance_pkg AS
    PROCEDURE record_punch (
        p_employee_id IN NUMBER,
        p_punch_time  IN TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
        p_source      IN VARCHAR2 DEFAULT 'WEB'
    ) AS
        v_today DATE := TRUNC(CAST(p_punch_time AS DATE));
        v_count NUMBER;
    BEGIN
        SELECT COUNT(*) INTO v_count FROM pnr_attendance
        WHERE employee_id = p_employee_id AND work_date = v_today;

        IF v_count = 0 THEN
            -- First punch of the day: Check-In
            INSERT INTO pnr_attendance (employee_id, work_date, check_in, status, source)
            VALUES (p_employee_id, v_today, p_punch_time, 'PRESENT', p_source);
        ELSE
            -- Subsequent punch: Check-Out & compute hours
            UPDATE pnr_attendance
            SET check_out = p_punch_time,
                hours_worked = ROUND((CAST(p_punch_time AS DATE) - CAST(check_in AS DATE)) * 24, 2)
            WHERE employee_id = p_employee_id AND work_date = v_today;
        END IF;
    END record_punch;
END pnr_attendance_pkg;
/
