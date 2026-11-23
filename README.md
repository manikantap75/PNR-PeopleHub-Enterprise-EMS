# Cloud-Native Employee Management & Workflow System

A full-stack, enterprise-grade Employee Management System (EMS) architected with **Oracle Autonomous Database (ADB)**, **Oracle APEX**, **Oracle Integration Cloud (OIC Gen 3)**, and **Oracle Process Automation (OPA)**.

---

## 🏛️ System Architecture

```mermaid
flowchart TD
    subgraph UI_Layer ["Frontend / Portal Layer"]
        A["Oracle APEX Web App"]
        A1["Employee Directory Grid"]
        A2["Leave Request Form"]
        A3["Executive Analytics Dashboard"]
    end

    subgraph Data_Layer ["Data & API Layer (Oracle Cloud Always Free)"]
        B["Oracle Autonomous Database (ADB)"]
        C["Oracle REST Data Services (ORDS)"]
        B <--> C
    end

    subgraph Integration_Layer ["Orchestration & Workflow Layer (OIC Gen 3)"]
        D["Oracle Integration Cloud (OIC)"]
        E["Oracle Process Automation (OPA)"]
        D <--> E
    end

    A -->|"1. Submit Leave Request / CRUD"| C
    C -->|"2. Trigger Workflow"| D
    D -->|"3. Assign Manager Human Task"| E
    E -->|"4. Manager Decision (Approve/Reject)"| D
    D -->|"5. PUT status callback"| C
    C -->|"6. Real-time Status Sync"| B
    B -.->|"7. Instant Update"| A
```

---

## 🚀 Key Features

1. **Employee Directory & Department Management:**
   - Centralized employee repository with role, salary, department mapping, and manager hierarchy.
   - Interactive Grids in Oracle APEX with pagination, search, filters, and audit timestamp tracking.

2. **Self-Service Leave Portal:**
   - Employees submit leave requests with date validation and reason.
   - Automatic calculation of total days via virtual columns.

3. **Multi-Level Approval Workflow (Process Automation):**
   - Business process modeled in BPMN 2.0 in Oracle Process Automation.
   - Tasks dynamically routed to the employee's manager email.

4. **Event-Driven Integration (OIC Gen 3):**
   - Decoupled REST architecture via Oracle REST Data Services (ORDS).
   - Bi-directional callback synchronization: manager decisions in OPA instantly reflect in APEX.

5. **Security & Audit Trail:**
   - Automated database audit trigger recording every status transition with timestamps and user details.

---

## 📁 Repository Structure

```
├── database/
│   ├── 01_schema.sql              # DDL scripts: departments, employees, leave_requests, audit_log
│   ├── 02_seed_data.sql           # Realistic seed data for immediate testing
│   └── 03_ords_rest_endpoints.sql # ORDS REST API module & handlers (GET, POST, PUT)
├── apex/
│   ├── README.md                  # APEX application creation walkthrough
│   └── screenshots/               # UI visual captures
├── oic/
│   ├── README.md                  # OIC REST Adapter & connection configuration
│   └── payloads/
│       ├── leave_request_event.json
│       └── leave_approval_callback.json
├── process-automation/
│   └── README.md                  # OPA BPMN process design & human task configuration
├── postman/
│   └── EMS_Postman_Collection.json# Complete API test suite
└── README.md
```

---

## 🛠️ Step-by-Step Setup Guide

### 1. Database Setup (Oracle Autonomous Database)
1. Log into **Oracle Cloud** $\rightarrow$ **Autonomous Database** $\rightarrow$ **Database Actions (SQL)**.
2. Execute `database/01_schema.sql` to build tables and triggers.
3. Execute `database/02_seed_data.sql` to insert demo records.
4. Execute `database/03_ords_rest_endpoints.sql` to enable REST APIs.

### 2. Oracle APEX Setup
1. In your Autonomous Database console, click **APEX** $\rightarrow$ **App Builder**.
2. Click **Create Application** $\rightarrow$ Name: `Employee Management System`.
3. Add 3 pages:
   - **Dashboard Page:** Cards region for Total Employees, Pending Leaves, and Department distribution chart.
   - **Employees Page:** Interactive Grid on table `EMPLOYEES`.
   - **Leave Requests Page:** Interactive Report with Form on table `LEAVE_REQUESTS`.

### 3. OIC & Process Automation Setup
1. In OIC Gen 3, configure the REST Connection pointing to your ADB ORDS base path (`/ords/ems/v1/`).
2. In **Process Automation**, build the `LeaveApprovalProcess` according to `process-automation/README.md`.
3. Activate both the integration and the process.

---

## 👨‍💻 Tech Stack
- **Database:** Oracle Autonomous Database (ATP / ADW - Always Free)
- **APIs:** Oracle REST Data Services (ORDS)
- **Frontend:** Oracle APEX 23.x / 24.x
- **Middleware:** Oracle Integration Cloud (OIC Gen 3)
- **Workflow:** Oracle Process Automation (OPA)
- **API Testing:** Postman
