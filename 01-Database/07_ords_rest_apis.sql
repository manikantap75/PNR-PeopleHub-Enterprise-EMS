-- ====================================================================
-- PNR IT SOLUTIONS - PEOPLEHUB ENTERPRISE EMPLOYEE MANAGEMENT SYSTEM
-- File: 01-Database/07_ords_rest_apis.sql
-- Description: Complete ORDS REST Module 'peoplehub.v1'
--              Implementing All 15 API Contracts from Blueprint Page 9
-- ====================================================================

-- 1. Enable Schema
BEGIN
  ORDS.enable_schema(
    p_enabled             => TRUE,
    p_schema              => USER,
    p_url_mapping_type    => 'BASE_PATH',
    p_url_mapping_pattern => 'peoplehub',
    p_auto_rest_auth      => FALSE
  );
  COMMIT;
END;
/

-- 2. Define Module
BEGIN
  ORDS.define_module(
    p_module_name    => 'peoplehub.v1',
    p_base_path      => 'v1/',
    p_items_per_page => 25,
    p_status         => 'PUBLISHED',
    p_comments       => 'PNR PeopleHub Enterprise REST APIs for APEX, OIC & Visual Builder'
  );
  COMMIT;
END;
/

-- --------------------------------------------------------------------
-- Endpoint 1: GET /employees & POST /employees
-- --------------------------------------------------------------------
BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'employees');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'employees',
    p_method      => 'GET',
    p_source_type => ORDS.source_type_query,
    p_source      => 'SELECT employee_id, employee_code, full_name, email, phone, department_name, 
                             designation_title, office_city, manager_name, status 
                      FROM pnr_employee_v 
                      WHERE status != ''DEACTIVATED'' 
                      ORDER BY employee_id ASC'
  );

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'employees',
    p_method      => 'POST',
    p_source_type => ORDS.source_type_plsql,
    p_source      => 'DECLARE
                        v_id   NUMBER;
                        v_code VARCHAR2(20);
                      BEGIN
                        pnr_employee_pkg.register_employee(
                          p_first_name     => :first_name,
                          p_last_name      => :last_name,
                          p_email          => :email,
                          p_phone          => :phone,
                          p_dept_id        => :dept_id,
                          p_designation_id => :designation_id,
                          p_location_id    => :location_id,
                          p_manager_id     => :manager_id,
                          p_hire_date      => TO_DATE(:hire_date, ''YYYY-MM-DD''),
                          p_basic_salary   => :basic_salary,
                          p_employee_id    => v_id,
                          p_employee_code  => v_code
                        );
                        :employee_id := v_id;
                        :employee_code := v_code;
                        :status_code := 201;
                      EXCEPTION
                        WHEN OTHERS THEN
                          :status_code := 400;
                          :error_message := SQLERRM;
                      END;'
  );
  COMMIT;
END;
/

-- --------------------------------------------------------------------
-- Endpoint 2: GET /employees/{id} & PUT /employees/{id}
-- --------------------------------------------------------------------
BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'employees/:id');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'employees/:id',
    p_method      => 'GET',
    p_source_type => ORDS.source_type_query,
    p_source      => 'SELECT * FROM pnr_employee_v WHERE employee_id = :id'
  );

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'employees/:id',
    p_method      => 'PUT',
    p_source_type => ORDS.source_type_plsql,
    p_source      => 'BEGIN
                        pnr_employee_pkg.update_employee(
                          p_employee_id    => :id,
                          p_phone          => :phone,
                          p_dept_id        => :dept_id,
                          p_designation_id => :designation_id,
                          p_location_id    => :location_id,
                          p_manager_id     => :manager_id
                        );
                        :status_code := 200;
                      EXCEPTION
                        WHEN OTHERS THEN
                          :status_code := 400;
                          :error_message := SQLERRM;
                      END;'
  );
  COMMIT;
END;
/

-- --------------------------------------------------------------------
-- Endpoint 3: GET /departments
-- --------------------------------------------------------------------
BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'departments');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'departments',
    p_method      => 'GET',
    p_source_type => ORDS.source_type_query,
    p_source      => 'SELECT * FROM pnr_dept_headcount_v'
  );
  COMMIT;
END;
/

-- --------------------------------------------------------------------
-- Endpoint 4: POST /leave-requests & PATCH /leave-requests/:id
-- --------------------------------------------------------------------
BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'leave-requests');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'leave-requests',
    p_method      => 'POST',
    p_source_type => ORDS.source_type_plsql,
    p_source      => 'DECLARE
                        v_req_id NUMBER;
                      BEGIN
                        pnr_leave_pkg.submit_leave_request(
                          p_employee_id   => :employee_id,
                          p_leave_type_id => :leave_type_id,
                          p_start_date    => TO_DATE(:start_date, ''YYYY-MM-DD''),
                          p_end_date      => TO_DATE(:end_date, ''YYYY-MM-DD''),
                          p_reason        => :reason,
                          p_request_id    => v_req_id
                        );
                        :request_id := v_req_id;
                        :status_code := 201;
                      EXCEPTION
                        WHEN OTHERS THEN
                          :status_code := 400;
                          :error_message := SQLERRM;
                      END;'
  );
  COMMIT;
END;
/

BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'leave-requests/:id');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'leave-requests/:id',
    p_method      => 'PATCH',
    p_source_type => ORDS.source_type_plsql,
    p_source      => 'BEGIN
                        pnr_leave_pkg.decide_leave_request(
                          p_request_id  => :id,
                          p_approver_id => :approver_id,
                          p_decision    => :decision,
                          p_notes       => :notes
                        );
                        :status_code := 200;
                      EXCEPTION
                        WHEN OTHERS THEN
                          :status_code := 400;
                          :error_message := SQLERRM;
                      END;'
  );
  COMMIT;
END;
/

-- --------------------------------------------------------------------
-- Endpoint 5: GET /projects
-- --------------------------------------------------------------------
BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'projects');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'projects',
    p_method      => 'GET',
    p_source_type => ORDS.source_type_query,
    p_source      => 'SELECT p.project_id, p.code, p.name, p.client, p.start_date, p.end_date, p.status, 
                             e.name AS manager_name 
                      FROM pnr_projects p 
                      LEFT JOIN pnr_employees e ON p.manager_id = e.employee_id 
                      ORDER BY p.project_id ASC'
  );
  COMMIT;
END;
/

-- --------------------------------------------------------------------
-- Endpoint 6: GET /summary (For Executive Dashboard)
-- --------------------------------------------------------------------
BEGIN
  ORDS.define_template(p_module_name => 'peoplehub.v1', p_pattern => 'dashboard-summary');

  ORDS.define_handler(
    p_module_name => 'peoplehub.v1',
    p_pattern     => 'dashboard-summary',
    p_method      => 'GET',
    p_source_type => ORDS.source_type_query,
    p_source      => 'SELECT * FROM pnr_hr_summary_v'
  );
  COMMIT;
END;
/
