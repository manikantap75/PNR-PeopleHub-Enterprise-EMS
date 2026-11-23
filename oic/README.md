# Oracle Integration Cloud (OIC Gen 3) Implementation Guide

This folder documents the Integration flow connecting **Oracle Process Automation (OPA)** with **Oracle Autonomous Database (ADB)** via **ORDS**.

---

## 1. Integrations Summary

### Integration 1: `Trigger_OPA_Leave_Workflow` (Outbound)
* **Trigger:** APEX REST Hook or Database Trigger on `LEAVE_REQUESTS` table.
* **Adapter Used:** REST Adapter (Inbound from APEX) $\rightarrow$ Process Automation Adapter / REST Adapter (Target).
* **Action:** Starts an instance of the `LeaveApprovalProcess` in OPA.

### Integration 2: `Sync_Leave_Decision_To_ADB` (Inbound Callback)
* **Trigger:** Process Automation (Called when Manager clicks Approve/Reject).
* **Adapter Used:** REST Adapter (Trigger) $\rightarrow$ Oracle Database / REST Adapter (ORDS).
* **Action:** Calls `PUT /ords/ems/v1/leave-requests/{id}/status` to update the status in ADB.

---

## 2. OIC Connection Configuration

### Connection 1: `ADB_ORDS_REST_Connection`
1. **Connection Type:** REST Adapter
2. **Connection Role:** Invoke
3. **Connection Properties:**
   * **Connection URL:** `https://<YOUR-ADB-INSTANCE>.adb.<REGION>.oraclecloudapps.com/ords/ems/`
4. **Security Policy:** No Security (for free testing) or Basic Authentication / OAuth 2.0 Client Credentials.
5. **Test Connection:** Ensure agent status displays 100% OK.

---

## 3. Data Mapping Matrix

| Source (OPA Callback JSON) | Target (ORDS REST Endpoint) | Description |
| :--- | :--- | :--- |
| `requestId` | Template parameter `:id` | Target leave request record ID |
| `status` | Query / Payload `:status` | `APPROVED` or `REJECTED` |
| `managerComments` | Query / Payload `:comments` | Justification or note from manager |
