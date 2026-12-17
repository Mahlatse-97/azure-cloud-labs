# Ticket #03: Production VM Backup & Proactive CPU Alerting

## Ticket Overview
- **Ticket ID:** INC-1003
- **Priority:** Medium (P3)
- **Category:** Backup, Disaster Recovery & Monitoring
- **Target Resource:** `vm-prod-web01` (Region: South Africa North)
- **Resource Group:** `rg-ticket03-backup-monitor`
- **Status:** Resolved

---

## Problem Statement
The infrastructure team requested automated daily backups and proactive resource monitoring for a newly deployed production Linux web server (`vm-prod-web01`) to meet business continuity requirements and prevent unplanned CPU-related downtime.

---

## Resolution Steps

### 1. Configured Automated VM Backup (Recovery Services Vault)
1. Navigated to `vm-prod-web01` -> **Backup + disaster recovery** -> **Backup**.
2. Provisioned a new Recovery Services Vault (`vault764`) in **South Africa North**.
3. Applied the **`EnhancedPolicy-mxrv2m26` (Enhanced)** backup policy to protect all attached disks.
4. Verified that **Backup Pre-Check** returned **Passed** and confirmed the backup item was registered under the vault.

![VM Backup Pre-Check and Policy Status](images/ticket03-vm-backup-status.png)

### 2. Configured Proactive High-CPU Alerting (Azure Monitor)
1. Navigated to `vm-prod-web01` -> **Monitoring** -> **Alerts** -> **+ Create** -> **Alert rule**.
2. Defined the metric signal condition:
   - **Signal:** `Percentage CPU` (Platform Metric)
   - **Threshold Type:** Static (`Average` > `80%`)
   - **Evaluation Frequency:** Every `1 minute` with a `5-minute` lookback period
3. Created an **Action Group** with email notification routing to the on-call support address.
4. Named the alert rule **`ag-cloud-support-ops`** (Severity: `3 - Informational`), enabled it, and verified active status.

![Azure Monitor High CPU Alert Rule Enabled](images/ticket03-cpu-alert-rule.png)

---

## Verification & Post-Implementation Cleanup
- Confirmed `Backup Pre-Check: Passed` and active `EnhancedPolicy-mxrv2m26` attachment on `vm-prod-web01`.
- Verified alert rule `ag-cloud-support-ops` displayed **Enabled** under Azure Monitor Alert Rules.
- *(Lab Cost Control)* Stopped backup protection, purged backup data in `vault764`, and deleted `rg-ticket03-backup-monitor` after validation.
