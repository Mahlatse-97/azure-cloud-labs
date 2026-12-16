# Support Ticket #01: Preventing Accidental Resource Deletion

## Ticket Summary
- Issue: Staging storage resources were previously deleted during routine cleanup.
- Root Cause: Lack of governance controls on shared staging Resource Groups.
- Resolution: Provisioned a tagged Resource Group (rg-support-ticket-01) in South Africa North and applied a CanNotDelete Resource Lock.

## Verification & Proof
Attempting to delete the Resource Group while the lock is active is blocked by Azure (ScopeLocked):

![Resource Lock Error](./ticket-01-lock-error.png)

## Standard Operating Procedure (Decommissioning)
To safely decommission locked resources when a project ends:
1. Navigate to Resource Group > Settings > Locks.
2. Delete the active Delete lock (StagingLock).
3. Return to Overview and delete the Resource Group cleanly.
