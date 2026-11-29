# 03 - Oracle Integration Cloud (OIC Gen 3) Implementation Specs

This module implements the 6 enterprise integration patterns required by **Blueprint Page 9 & 16**:

---

## 🔌 1. Connection Inventory

| Connection Name | Adapter Type | Role | Target Endpoint / Description |
| :--- | :--- | :--- | :--- |
| **`ADB_PeopleHub_ORDS`** | REST Adapter | Invoke | Autonomous Database ORDS `/ords/peoplehub/v1/` |
| **`SFTP_Biometric_Server`** | FTP / SFTP | Trigger / Invoke | Daily attendance CSV drop directory `/inbound/attendance/` |
| **`OPA_Workflow_Engine`** | Oracle Process Automation | Invoke | Initiates Leave & Onboarding BPMN instances |
| **`Payroll_Legacy_SOAP`** | SOAP Adapter | Invoke | Fictional payroll calculation mock service (`PayrollService.wsdl`) |
| **`APEX_Inbound_REST`** | REST Adapter | Trigger | Listens for events emitted from APEX application pages |

---

## ⚙️ 2. Core Integration Flows

### Flow 1: `EMS_Sync_Employee_ATP`
* **Pattern:** Synchronous App-Driven Orchestration (REST $\rightarrow$ ATP Invoke)
* **Trigger:** `POST /ic/api/integration/v1/flows/rest/EMS_SYNC_EMP/1.0/create`
* **Logic:** 
  1. Validates payload fields (email regex, required department).
  2. Invokes ADB REST endpoint `POST /ords/peoplehub/v1/employees`.
  3. Returns `201 Created` with generated `employee_code` (e.g., `PNR1025`).

### Flow 2: `EMS_Batch_Import_Attendance`
* **Pattern:** Scheduled Orchestration (Hourly / Daily 23:00)
* **Logic:**
  1. Polls SFTP server for `attendance_YYYYMMDD.csv`.
  2. Uses **Stage File** action (Read in Segments) with CSV schema.
  3. Loops through records with **For Each**.
  4. Calls `pnr_attendance_pkg.record_punch` via Database Adapter.
  5. Moves processed file to `/archive/`.

### Flow 3: `EMS_Leave_Approval_Callback`
* **Pattern:** Asynchronous REST Trigger from Oracle Process Automation (OPA)
* **Logic:**
  1. OPA task completes with decision (`APPROVED` or `REJECTED`).
  2. OIC receives callback payload.
  3. Invokes `PATCH /ords/peoplehub/v1/leave-requests/{id}`.
  4. Triggers employee notification email.
