# Oracle Process Automation (OPA) Guide

This folder documents the **BPMN 2.0 Leave Approval Workflow** built in Oracle Process Automation (Gen 3).

---

## 1. Process Architecture

```
[Start Event] 
      │ (Leave Submission Payload)
      ▼
[Manager Approval Task] (Human Task assigned to approver_email)
      │
      ▼
[Exclusive Gateway] 
   ├── Outcome = "APPROVE" ──► [Service Task: Call OIC Callback (Approved)] ──► [End Event]
   └── Outcome = "REJECT"  ──► [Service Task: Call OIC Callback (Rejected)] ──► [End Event]
```

---

## 2. Step-by-Step Build Steps

### Step 1: Create Application
1. In OIC Gen 3, select **Processes** from the navigation drawer.
2. Click **Create** $\rightarrow$ Name: `EmployeeLeaveApproval`.

### Step 2: Define Data Object (`LeaveRequestDO`)
Create a custom Business Object with fields:
- `requestId` (Number)
- `employeeName` (String)
- `employeeEmail` (String)
- `leaveType` (String)
- `startDate` (Date)
- `endDate` (Date)
- `reason` (String)
- `managerComments` (String)
- `decision` (String)

### Step 3: Configure Human Task (User Task)
1. Add a **User Task** titled `Review Leave Request`.
2. **Assignment:** Expression: `leaveRequestDO.approverEmail`.
3. **Task Actions:** Add two outcomes:
   - `APPROVE`
   - `REJECT`
4. **Task Form:** Create a simple form showing the employee's request details and an editable `Comments` text area.

### Step 4: Configure Service Tasks (Integrations)
1. Add an **Exclusive Gateway** after the human task.
2. Condition 1: `taskOutcome == 'APPROVE'`
   - Target: Service Task calling OIC REST integration with payload:
     `{"requestId": leaveRequestDO.requestId, "status": "APPROVED", "comments": leaveRequestDO.managerComments}`
3. Condition 2: `taskOutcome == 'REJECT'`
   - Target: Service Task calling OIC REST integration with payload:
     `{"requestId": leaveRequestDO.requestId, "status": "REJECTED", "comments": leaveRequestDO.managerComments}`
4. Connect both paths to the **End Event**.
