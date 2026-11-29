-- ====================================================================
-- PNR IT SOLUTIONS - PEOPLEHUB ENTERPRISE EMPLOYEE MANAGEMENT SYSTEM
-- File: 01-Database/05_views_and_triggers.sql
-- Description: Standard Reporting Views, Dashboards & Audit Triggers
-- ====================================================================

-- 1. PNR_EMPLOYEE_V (Master Employee 360 View)
CREATE OR REPLACE VIEW pnr_employee_v AS
SELECT 
    e.employee_id,
    e.employee_code,
    e.first_name,
    e.last_name,
    e.name AS full_name,
    e.email,
    e.phone,
    d.dept_id,
    d.name AS department_name,
    d.code AS department_code,
    ds.designation_id,
    ds.title AS designation_title,
    ds.grade AS designation_grade,
    l.location_id,
    l.city AS office_city,
    l.office_name,
    m.employee_id AS manager_id,
    m.name AS manager_name,
    m.email AS manager_email,
    e.hire_date,
    e.status,
    sd.basic AS basic_salary,
    sd.total_ctc
FROM pnr_employees e
LEFT JOIN pnr_departments d ON e.dept_id = d.dept_id
LEFT JOIN pnr_designations ds ON e.designation_id = ds.designation_id
LEFT JOIN pnr_locations l ON e.location_id = l.location_id
LEFT JOIN pnr_employees m ON e.manager_id = m.employee_id
LEFT JOIN pnr_salary_details sd ON e.employee_id = sd.employee_id;

-- 2. PNR_HR_SUMMARY_V (Main Executive Dashboard View - Matching Blueprint Page 3)
CREATE OR REPLACE VIEW pnr_hr_summary_v AS
SELECT
    (SELECT COUNT(*) FROM pnr_employees WHERE status = 'ACTIVE') AS total_employees,
    (SELECT COUNT(*) FROM pnr_attendance WHERE work_date = TRUNC(SYSDATE) AND status = 'PRESENT') AS present_today,
    (SELECT COUNT(*) FROM pnr_leave_requests WHERE TRUNC(SYSDATE) BETWEEN start_date AND end_date AND status = 'APPROVED') AS on_leave_today,
    (SELECT COUNT(*) FROM pnr_projects WHERE status = 'ACTIVE') AS active_projects,
    ROUND(
        (SELECT COUNT(*) FROM pnr_attendance WHERE work_date = TRUNC(SYSDATE) AND status = 'PRESENT') * 100.0 /
        NULLIF((SELECT COUNT(*) FROM pnr_employees WHERE status = 'ACTIVE'), 0), 1
    ) AS attendance_rate_pct
FROM DUAL;

-- 3. PNR_DEPT_HEADCOUNT_V (Department breakdown chart)
CREATE OR REPLACE VIEW pnr_dept_headcount_v AS
SELECT 
    d.name AS department_name,
    d.code AS department_code,
    l.city AS location_city,
    COUNT(e.employee_id) AS headcount
FROM pnr_departments d
LEFT JOIN pnr_locations l ON d.location_id = l.location_id
LEFT JOIN pnr_employees e ON d.dept_id = e.dept_id AND e.status = 'ACTIVE'
GROUP BY d.name, d.code, l.city
ORDER BY headcount DESC;

-- 4. PNR_AUDIT_TRG (Audits sensitive employee changes without plaintext leaks)
CREATE OR REPLACE TRIGGER pnr_emp_audit_trg
AFTER UPDATE ON pnr_employees
FOR EACH ROW
BEGIN
    IF :OLD.status != :NEW.status THEN
        INSERT INTO pnr_audit_logs (actor_id, entity_type, entity_id, action, masked_change)
        VALUES (:NEW.manager_id, 'EMPLOYEE', :NEW.employee_id, 'STATUS_CHANGE', 
                'Status changed from ' || :OLD.status || ' to ' || :NEW.status);
    END IF;
    
    IF :OLD.dept_id != :NEW.dept_id THEN
        INSERT INTO pnr_audit_logs (actor_id, entity_type, entity_id, action, masked_change)
        VALUES (:NEW.manager_id, 'EMPLOYEE', :NEW.employee_id, 'UPDATE', 
                'Transferred department from ID ' || :OLD.dept_id || ' to ' || :NEW.dept_id);
    END IF;
END;
/
