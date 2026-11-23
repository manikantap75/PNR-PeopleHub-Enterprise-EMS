-- =====================================================
-- Employee Management System (EMS)
-- 03_ords_rest_endpoints.sql : ORDS REST Module & Handlers
-- Used by Oracle Integration Cloud (OIC) & external apps
-- =====================================================

-- Step 1: Enable Schema for ORDS
BEGIN
  ORDS.enable_schema(
    p_enabled             => TRUE,
    p_schema              => USER,
    p_url_mapping_type    => 'BASE_PATH',
    p_url_mapping_pattern => 'ems',
    p_auto_rest_auth      => FALSE
  );
  COMMIT;
END;
/

-- Step 2: Define REST Module 'ems.v1'
BEGIN
  ORDS.define_module(
    p_module_name    => 'ems.v1',
    p_base_path      => 'v1/',
    p_items_per_page => 25,
    p_status         => 'PUBLISHED',
    p_comments       => 'Employee Management System REST APIs for OIC'
  );
  COMMIT;
END;
/

-- -----------------------------------------------------
-- Template 1: /v1/employees/
-- -----------------------------------------------------
BEGIN
  ORDS.define_template(
    p_module_name    => 'ems.v1',
    p_pattern        => 'employees/'
  );

  -- GET: Fetch all active employees
  ORDS.define_handler(
    p_module_name    => 'ems.v1',
    p_pattern        => 'employees/',
    p_method         => 'GET',
    p_source_type    => ORDS.source_type_query,
    p_source         => 'SELECT e.emp_id, e.first_name, e.last_name, e.email, e.phone, e.job_title,
                                d.dept_name, e.salary, e.hire_date, e.manager_email, e.status
                         FROM employees e
                         LEFT JOIN departments d ON e.dept_id = d.dept_id
                         ORDER BY e.emp_id ASC',
    p_items_per_page => 50
  );

  -- POST: Insert new employee
  ORDS.define_handler(
    p_module_name    => 'ems.v1',
    p_pattern        => 'employees/',
    p_method         => 'POST',
    p_source_type    => ORDS.source_type_plsql,
    p_source         => 'BEGIN
                           INSERT INTO employees (first_name, last_name, email, phone, job_title, dept_id, salary, manager_email)
                           VALUES (:first_name, :last_name, :email, :phone, :job_title, :dept_id, :salary, :manager_email)
                           RETURNING emp_id INTO :emp_id;
                           :status_code := 201;
                         END;'
  );
  COMMIT;
END;
/

-- -----------------------------------------------------
-- Template 2: /v1/leave-requests/
-- -----------------------------------------------------
BEGIN
  ORDS.define_template(
    p_module_name    => 'ems.v1',
    p_pattern        => 'leave-requests/'
  );

  -- GET: Fetch all leave requests
  ORDS.define_handler(
    p_module_name    => 'ems.v1',
    p_pattern        => 'leave-requests/',
    p_method         => 'GET',
    p_source_type    => ORDS.source_type_query,
    p_source         => 'SELECT lr.request_id, lr.emp_id, e.first_name || '' '' || e.last_name AS employee_name,
                                e.email AS employee_email, lr.leave_type, lr.start_date, lr.end_date,
                                lr.total_days, lr.reason, lr.status, lr.approver_email, lr.manager_comments
                         FROM leave_requests lr
                         JOIN employees e ON lr.emp_id = e.emp_id
                         ORDER BY lr.request_id DESC',
    p_items_per_page => 50
  );

  -- POST: Submit a new leave request (Called from APEX / OPA)
  ORDS.define_handler(
    p_module_name    => 'ems.v1',
    p_pattern        => 'leave-requests/',
    p_method         => 'POST',
    p_source_type    => ORDS.source_type_plsql,
    p_source         => 'BEGIN
                           INSERT INTO leave_requests (emp_id, leave_type, start_date, end_date, reason, approver_email, status)
                           VALUES (:emp_id, :leave_type, TO_DATE(:start_date, ''YYYY-MM-DD''), TO_DATE(:end_date, ''YYYY-MM-DD''), :reason, :approver_email, ''PENDING'')
                           RETURNING request_id INTO :request_id;
                           :status_code := 201;
                         END;'
  );
  COMMIT;
END;
/

-- -----------------------------------------------------
-- Template 3: /v1/leave-requests/:id/status (Called by OIC on OPA Approval)
-- -----------------------------------------------------
BEGIN
  ORDS.define_template(
    p_module_name    => 'ems.v1',
    p_pattern        => 'leave-requests/:id/status'
  );

  -- PUT: Update status to APPROVED or REJECTED
  ORDS.define_handler(
    p_module_name    => 'ems.v1',
    p_pattern        => 'leave-requests/:id/status',
    p_method         => 'PUT',
    p_source_type    => ORDS.source_type_plsql,
    p_source         => 'BEGIN
                           UPDATE leave_requests
                           SET status = :status,
                               manager_comments = :comments,
                               decision_date = CURRENT_TIMESTAMP
                           WHERE request_id = :id;
                           
                           IF SQL%ROWCOUNT = 0 THEN
                             :status_code := 404;
                           ELSE
                             :status_code := 200;
                           END IF;
                         END;'
  );
  COMMIT;
END;
/
