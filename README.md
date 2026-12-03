# 🏢 PNR PeopleHub - Enterprise Employee Management System

[![Oracle APEX 24.x](https://img.shields.io/badge/Oracle%20APEX-Universal%20Theme%2042-blue.svg?logo=oracle)](https://apex.oracle.com)
[![Autonomous Database](https://img.shields.io/badge/Oracle%20Cloud-Autonomous%20Database%20ATP-orange.svg?logo=oracle)](https://cloud.oracle.com)
[![Integration Cloud](https://img.shields.io/badge/Oracle%20Integration-OIC%20Gen%203-red.svg)](https://cloud.oracle.com)
[![Process Automation](https://img.shields.io/badge/Workflow-BPMN%202.0%20OPA-brightgreen.svg)](https://cloud.oracle.com)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

An enterprise-grade, cloud-native **Employee Management System (EMS)** designed for a fictional IT services and consulting organization with 250 synthetic employees across **Hyderabad**, **Bengaluru**, **Chennai**, and **Pune**.

Built according to the official **PeopleHub Master Project Blueprint (Version 1.0)**, implementing **30 normalized database tables**, **PL/SQL business packages & triggers**, **ORDS REST APIs**, and a live **Oracle APEX (`App 105708`)** application, alongside **OIC Gen 3 / Process Automation (BPMN 2.0)** architecture specifications.

---

## 📸 Live Application Preview

![PNR PeopleHub Executive Dashboard](08-Screenshots/dashboard-overview.png)

*Live **PNR PeopleHub (`App 105708`)** running on Oracle APEX: KPI overview (`250` active employees, `218` present / `87.2%`, `12` on leave, `18` active projects), horizontal **Department Headcount** analytics chart, and 10 navigation modules.*

> **Implementation Scope:** All **Oracle Database objects** (`30` `PNR_*` tables, `PL/SQL` packages, reporting views, audit triggers, `250` seeded employees), **ORDS REST APIs**, and **Oracle APEX (`f105708.sql`)** pages are **live and verified** on Oracle APEX. **OIC Gen 3 (`03-Oracle-OIC/`)** and **Process Automation BPMN 2.0 (`04-Process-Automation/`)** are **architected integration & workflow specifications** prepared for paid/trial OCI tenants.

---

## 🏛️ System Architecture

```mermaid
flowchart TD
    subgraph UI_Layer ["1. Presentation Layer (APEX Theme 42 & Mobile)"]
        A["PNR PeopleHub Web Portal"]
        A1["Executive Dashboard (#14263F / #315F9E)"]
        A2["Employee 360 & Self-Service"]
        A3["Manager Approvals Hub"]
    end

    subgraph Data_Layer ["2. Data & Business Logic Layer (Autonomous Database)"]
        B[("Oracle ADB (ATP)")]
        B1["30 Tables (PNR_ Prefix)"]
        B2["Packages: PNR_EMPLOYEE_PKG, PNR_LEAVE_PKG"]
        B3["Views: PNR_EMPLOYEE_V, PNR_HR_SUMMARY_V"]
        C["Oracle REST Data Services (ORDS)"]
        B <--> C
    end

    subgraph Integration_Layer ["3. Middleware & Workflow Layer (OIC Gen 3)"]
        D["Oracle Integration Cloud (OIC)"]
        E["Oracle Process Automation (OPA - BPMN 2.0)"]
        D <--> E
    end

    A -->|"Direct SQL Engine & Session State"| B
    A -->|"Trigger Workflow Events"| D
    D -->|"Start Approval Instance"| E
    E -->|"Manager Human Task Decision"| D
    D -->|"REST PATCH Callback"| C
    C -->|"Atomic Update & Audit"| B
```

---

## 👥 Enterprise RBAC Boundaries (Blueprint Page 2)

| Persona / Role | Access Boundaries & Permissions |
| :--- | :--- |
| **👑 System Administrator** (`SYS_ADMIN`) | System configuration, user security, role mappings, and master audit logs. |
| **💼 HR Manager** (`HR_MGR`) | Full employee lifecycle, recruitment, joining checklist, and departmental leave analytics. |
| **👔 Project Manager** (`PROJ_MGR`) | Team project assignments, weekly timesheet approvals, and project budgets. |
| **👤 Employee Self-Service** (`EMPLOYEE`) | Own profile, daily web attendance punch, leave requests, timesheets, and payslips. |
| **💰 Finance Manager** (`FIN_MGR`) | Salary structures, CTC revisions, monthly payroll generation, and tax deductions. |
| **🔌 Integration Admin** (`INT_ADMIN`) | OIC interface status monitoring, SFTP file batches, and payload error retry. |

---

## 📊 Live Dashboard Key Metrics (Blueprint Page 2 & 3 Targets)

* **Total Active Workforce:** `250 Employees`
* **Today's Attendance:** `218 Present (87.2%)`
* **On Leave Today:** `12 Employees`
* **Other / Half Day:** `20 Employees`
* **Active Enterprise Projects:** `18 Projects`
* **Department Headcount:**
  * Engineering: `120` (Hyderabad)
  * Operations: `45` (Pune)
  * Finance: `30` (Chennai)
  * Sales & Support: `30` (Hyderabad)
  * Human Resources: `25` (Bengaluru)

---

## 📁 Repository Structure (Deliverables Page 22)

```text
Employee-Management-System/
├── 01-Database/                      # 30-Table DDL, Packages, Views, Seed Data, ORDS
│   ├── 00_master_install.sql         # Safe cleanup & execution guide
│   ├── 01_core_schema.sql            # Locations, Designations, Depts, Employees, Users, Roles
│   ├── 02_operations_schema.sql      # Attendance, Leaves, Balances, Holidays, Projects, Timesheets
│   ├── 03_lifecycle_control_schema.sql # Salary, Payroll, Performance, Recruitment, Assets, Audits
│   ├── 04_business_logic_packages.sql# PNR_EMPLOYEE_PKG, PNR_LEAVE_PKG, PNR_ATTENDANCE_PKG
│   ├── 05_views_and_triggers.sql     # PNR_EMPLOYEE_V, PNR_HR_SUMMARY_V, PNR_AUDIT_TRG
│   ├── 06_synthetic_seed_data.sql    # 250 deterministic employees across 4 cities
│   └── 07_ords_rest_apis.sql         # 15 REST endpoints matching Blueprint Page 9
├── 02-Oracle-APEX/                   # Exported APEX app, Universal Theme styling & page catalog
│   ├── README.md                     # Page catalog & setup guide
│   ├── f105708.sql                   # Live exported Oracle APEX application (App 105708)
│   └── theme_styles.css              # Custom corporate CSS (#14263F, #315F9E, #17835C)
├── 03-Oracle-OIC/                    # OIC Gen 3 orchestration & adapter specs
│   ├── README.md                     # Connection inventory & integration flows
│   ├── connections/                  # Connection configuration definitions
│   └── schemas/                      # WSDLs, XSDs, and CSV attendance templates
├── 04-Process-Automation/            # OPA BPMN 2.0 approval workflow spec
│   └── LeaveApprovalWorkflow.bpmn    # BPMN 2.0 XML definition
├── 07-Testing/                       # Acceptance verification matrix
│   └── acceptance_test_matrix.md     # 10 verification test cases
├── 08-Screenshots/                   # Verified UI screenshots
│   └── dashboard-overview.png        # Live APEX Executive Dashboard (App 105708)
├── 09-Documentation/                 # Data dictionary & user guides
│   └── Data_Dictionary.md            # Detailed schema documentation for all 30 tables
└── README.md
```

---

## 🚀 Free Environment Setup Guide (Zero-Cost Deployment)

You can run and showcase this entire project **100% free with no credit card or paid subscriptions**:

1. **Database & APEX:**
   - Run on your free workspace at [apex.oracle.com](https://apex.oracle.com) or an **Oracle Cloud Always Free** Autonomous Database.
   - Run `01-Database/01_core_schema.sql` through `07_ords_rest_apis.sql` in **SQL Workshop $\rightarrow$ SQL Scripts**.
2. **Oracle APEX UI:**
   - In APEX App Builder, click **Create App from Script** or import the table definitions.
   - Paste the custom CSS from `02-Oracle-APEX/theme_styles.css` into **Shared Components $\rightarrow$ CSS**.
3. **API Testing:**
   - Import the Postman collection to test the ORDS endpoints.
4. **Git Versioning:**
   - Push to your GitHub profile to showcase full-stack Oracle Cloud development to interviewers!
