# 02 - Oracle APEX UI & Page Catalog Implementation

## 🎨 Theme 42 Design Specifications (from Blueprint Page 3)

The **PeopleHub** enterprise portal uses Oracle APEX Universal Theme (Theme 42) styled with corporate IT consulting aesthetics:

| Element | Color Hex Code | Role in UI |
| :--- | :--- | :--- |
| **Primary Navy** | `#14263F` | Top Header, Sidebar Navigation, Table Header |
| **Accent Blue** | `#315F9E` | Primary Action Buttons, Links, Active Tabs |
| **Success Green** | `#17835C` | Badges (`PRESENT`, `APPROVED`), KPI Trend Arrows |
| **Light Background** | `#F3F6FB` | Content Canvas, Modal Backgrounds |
| **Alert Red** | `#D32F2F` | `REJECTED`, `ABSENT`, Deactivate Actions |
| **Warning Yellow** | `#F57C00` | `PENDING`, `ON_HOLD`, Review Required |

---

## 📑 20-Module Page Catalog (from Blueprint Page 4)

| Page # | Module | APEX Pattern | Data Source |
| :---: | :--- | :--- | :--- |
| **1** | **Executive Dashboard** | Cards + Charts + Summary | `pnr_hr_summary_v`, `pnr_dept_headcount_v` |
| **2** | **Employees Directory** | Interactive Report + Search Facets | `pnr_employee_v` |
| **3** | **Employee Detail & 360** | Tabs: Profile, Salary, Docs, Projects | `pnr_employees`, `pnr_salary_details` |
| **4** | **Departments** | Report & Form | `pnr_departments` |
| **5** | **Designations & Bands** | LOV & Form | `pnr_designations` |
| **6** | **Locations & Offices** | Card View & Form | `pnr_locations` |
| **7** | **Attendance Daily Punch** | Interactive Grid + Punch Button | `pnr_attendance` |
| **8** | **Leave Request Portal** | Form + Calendar View | `pnr_leave_requests` |
| **9** | **Leave Balance & History** | Cards & Badges | `pnr_leave_balances` |
| **10** | **Holiday Calendar** | FullCalendar Plugin | `pnr_holidays` |
| **11** | **Projects & Allocations** | Master-Detail Grid | `pnr_projects` + `pnr_project_assignments` |
| **12** | **Timesheet Submission** | Editable Grid with Totaling | `pnr_timesheets` |
| **13** | **Payroll & Payslips** | Restricted Form (Finance Role) | `pnr_payroll` |
| **14** | **Performance Appraisals** | Form & Review Cards | `pnr_performance` |
| **15** | **Recruitment Vacancies** | Kanban Board / Master-Detail | `pnr_recruitment` + `pnr_candidates` |
| **16** | **Onboarding Checklist** | Task Checklist Component | `pnr_onboarding` |
| **17** | **Offboarding Clearance** | Multi-department Approval Form | `pnr_offboarding` |
| **18** | **IT Assets & Laptops** | Master-Detail Inventory | `pnr_assets` + `pnr_asset_assignments` |
| **19** | **Approvals Center** | Unified Manager Action Hub | `pnr_approvals` (1-click Approve/Reject) |
| **20** | **Audit Trail & System** | Read-Only Interactive Report | `pnr_audit_logs`, `pnr_integration_logs` |

---

## 🚀 How to Apply PeopleHub Theme Colors in APEX:
1. Open your APEX Application $\rightarrow$ **Shared Components** $\rightarrow$ **User Interface Attributes** $\rightarrow$ **Cascading Style Sheets (CSS)**.
2. In the **Inline CSS** or **File URL**, add the code from `theme_styles.css`.
3. Save and refresh the application to see the custom corporate navy branding!
