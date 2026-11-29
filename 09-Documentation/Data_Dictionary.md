# 09 - Complete PeopleHub Database Dictionary (30 Tables)

This data dictionary formally defines all **30 tables** across the **Core**, **Operations**, and **Lifecycle & Control** domains as specified in **Blueprint Pages 6 & 7**:

---

## 🏛️ Domain 1: Core & Identity (Tables 1 - 7)
1. **`PNR_LOCATIONS`**: Office hubs across Hyderabad, Bengaluru, Chennai, and Pune with timezone metadata.
2. **`PNR_DESIGNATIONS`**: Job titles, compensation bands (L1 to E1), and minimum/maximum salary boundaries.
3. **`PNR_DEPARTMENTS`**: Organizational units (Engineering, Operations, Finance, Sales & Support, HR) with manager links.
4. **`PNR_EMPLOYEES`**: System of Record for 250 synthetic employees with self-referencing manager hierarchy.
5. **`PNR_USERS`**: Authentication credentials and SSO identity subject references.
6. **`PNR_ROLES`**: Role definitions (`SYS_ADMIN`, `HR_MGR`, `PROJ_MGR`, `EMPLOYEE`, `FIN_MGR`, `INT_ADMIN`).
7. **`PNR_USER_ROLES`**: Many-to-many junction mapping users to enterprise authorization boundaries.

---

## ⚙️ Domain 2: Workforce Operations (Tables 8 - 15)
8. **`PNR_ATTENDANCE`**: Daily check-in/check-out punches, hours calculated, status (`PRESENT`, `ABSENT`, `ON_LEAVE`).
9. **`PNR_LEAVE_TYPES`**: Leave categories (Casual, Sick, Earned, Maternity, Unpaid) with annual quota rules.
10. **`PNR_LEAVE_BALANCES`**: Per-employee annual leave ledger with virtual available day calculations.
11. **`PNR_LEAVE_REQUESTS`**: Employee applications with date checks and manager approval notes.
12. **`PNR_HOLIDAYS`**: Location-specific annual corporate holiday calendar.
13. **`PNR_PROJECTS`**: Client engagements with status (`ACTIVE`, `PIPELINE`), manager, and budget.
14. **`PNR_PROJECT_ASSIGNMENTS`**: Employee allocations (% time) to projects.
15. **`PNR_TIMESHEETS`**: Weekly project billable hours with status lifecycle (`DRAFT`, `SUBMITTED`, `APPROVED`).

---

## 💼 Domain 3: Lifecycle, Finance & Governance (Tables 16 - 30)
16. **`PNR_SALARY_DETAILS`**: CTC breakdowns, basic pay, allowances, and statutory deductions.
17. **`PNR_PAYROLL`**: Monthly generated payroll records with gross, tax, and net disbursements.
18. **`PNR_PERFORMANCE`**: Annual and quarterly appraisal ratings, goals, and manager reviews.
19. **`PNR_RECRUITMENT`**: Job openings per department and designation.
20. **`PNR_CANDIDATES`**: Applicant tracking through screening, technical interview, offer, and hire stages.
21. **`PNR_ONBOARDING`**: Automated joining tasks assigned to HR, IT, and Finance.
22. **`PNR_OFFBOARDING`**: Resignation clearance workflows, IT asset handovers, and final settlements.
23. **`PNR_ASSETS`**: Hardware equipment (laptops, monitors, security keys) with asset tags and serial numbers.
24. **`PNR_ASSET_ASSIGNMENTS`**: Custody history of hardware assigned to employees.
25. **`PNR_DOCUMENTS`**: Encrypted document metadata pointing to OCI Object Storage buckets.
26. **`PNR_APPROVALS`**: Centralized approval orchestration table interfacing with Oracle Process Automation.
27. **`PNR_NOTIFICATIONS`**: In-app broadcast messages and action alerts for employees.
28. **`PNR_INTEGRATION_LOGS`**: Detailed interface tracking for OIC, Stage File jobs, and SOAP/REST adapters.
29. **`PNR_ERROR_LOGS`**: Sanitized error captures with correlation IDs and PL/SQL call stacks.
30. **`PNR_AUDIT_LOGS`**: Immutable audit ledger recording actor, timestamp, and masked sensitive changes.
