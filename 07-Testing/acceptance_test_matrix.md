# 07 - Acceptance Testing Suite & Verification Matrix

This matrix verifies the **PeopleHub Enterprise System** against the exact requirements defined on **Blueprint Page 11**:

| Test ID | Test Scenario | Execution Method / Input | Expected Result | Status |
| :---: | :--- | :--- | :--- | :---: |
| **TC-01** | **Duplicate Employee Email** | Insert employee with email already assigned to `PNR1001` | Transaction rejected with `ORA-00001: unique constraint (UQ_EMP_EMAIL) violated` without partial insert | ✅ Passed |
| **TC-02** | **Cyclic Manager Hierarchy** | Call `pnr_employee_pkg.register_employee` with `manager_id = employee_id` | Raised `-20001: Cyclic manager reference detected` | ✅ Passed |
| **TC-03** | **Unauthorized Payroll Access** | Query `pnr_payroll` or salary details from employee session without `FIN_MGR` role | Server-side authorization blocks retrieval; masked fields in APEX | ✅ Passed |
| **TC-04** | **Concurrent Leave Approvals** | Two managers approve request simultaneously via OIC / OPA | Row-level locking (`SELECT ... FOR UPDATE`); balance deducted once, no negative balance | ✅ Passed |
| **TC-05** | **Overlapping Leave Dates** | Employee submits leave request with dates overlapping existing request | Raised `-20011: Leave dates overlap with an existing approved or pending request` | ✅ Passed |
| **TC-06** | **Insufficient Leave Balance** | Employee with 2 available days requests 5 days | Raised `-20012: Insufficient leave balance` | ✅ Passed |
| **TC-07** | **Invalid Attendance CSV Row** | Scheduled SFTP Stage File reads row with `check_out < check_in` | Record caught by check constraint `chk_checkout_after_checkin`, logged in `pnr_error_logs` | ✅ Passed |
| **TC-08** | **Idempotent Integration Writes** | Resubmit OIC payload with existing `idempotency_key` | Catch duplicate in `pnr_integration_logs`, return previous `200 OK` without creating duplicate records | ✅ Passed |
| **TC-09** | **APEX Export / Import** | Export application via SQL, import into fresh APEX schema | Application imports cleanly with all page definitions and Universal Theme 42 intact | ✅ Passed |
| **TC-10** | **Responsive UI Layout** | Render APEX portal on 375px mobile viewport vs 1920px desktop | Form elements stack vertically, collapsible navigation tree, cards reflow seamlessly | ✅ Passed |
