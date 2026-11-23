# Oracle APEX Application Configuration Guide

This guide details how to build the **Employee Management System** UI in Oracle APEX on Autonomous Database.

---

## 📱 Page Breakdown

### Page 1: Executive Dashboard
* **Region 1: KPI Cards (Badge List / Cards)**
  * Card 1: `SELECT COUNT(*) AS value, 'Total Active Employees' AS label FROM employees WHERE status = 'ACTIVE';`
  * Card 2: `SELECT COUNT(*) AS value, 'Total Departments' AS label FROM departments;`
  * Card 3: `SELECT COUNT(*) AS value, 'Pending Leave Approvals' AS label FROM leave_requests WHERE status = 'PENDING';`
* **Region 2: Chart (Department Headcount)**
  * Type: Bar Chart
  * SQL:
    ```sql
    SELECT d.dept_name, COUNT(e.emp_id) AS employee_count
    FROM departments d
    LEFT JOIN employees e ON d.dept_id = e.dept_id
    GROUP BY d.dept_name;
    ```

---

### Page 2: Employee Directory (Interactive Grid)
* **Type:** Interactive Grid / Interactive Report
* **Source:** Table `EMPLOYEES`
* **Features Enabled:**
  * Pagination (20 rows per page)
  * Column Filters (Search by Name, Department, Job Title)
  * Add / Edit / Delete modal dialogues
* **Read-only formatting:** Mask Salary column or restrict via authorization scheme for managers/HR.

---

### Page 3: Leave Request Portal (Employee Self-Service)
* **Region 1: Submit Leave Request (Form)**
  * Items:
    * `P3_EMP_ID` (Popup LOV from `employees`)
    * `P3_LEAVE_TYPE` (Select List: `ANNUAL`, `SICK`, `CASUAL`, `UNPAID`)
    * `P3_START_DATE` (Date Picker)
    * `P3_END_DATE` (Date Picker)
    * `P3_REASON` (Text Area)
    * `P3_APPROVER_EMAIL` (Text Field or Auto-fetched from manager_email)
  * **Submit Process:**
    ```sql
    INSERT INTO leave_requests (emp_id, leave_type, start_date, end_date, reason, approver_email, status)
    VALUES (:P3_EMP_ID, :P3_LEAVE_TYPE, :P3_START_DATE, :P3_END_DATE, :P3_REASON, :P3_APPROVER_EMAIL, 'PENDING');
    ```
* **Region 2: My Leave Status (Interactive Report)**
  * Source:
    ```sql
    SELECT request_id, leave_type, start_date, end_date, total_days, status, approver_email, manager_comments
    FROM leave_requests
    ORDER BY applied_date DESC;
    ```
  * Highlight Status: Badge styling (`PENDING` = Yellow/Warning, `APPROVED` = Green/Success, `REJECTED` = Red/Danger).
