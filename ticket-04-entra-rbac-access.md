# Ticket #04: Identity & Access Management (Microsoft Entra ID & RBAC)

## Ticket Overview
- **Ticket ID:** INC-1004
- **Priority:** Medium (P3)
- **Category:** Identity, Access Control & Governance
- **Target Scope:** Resource Group (`rg-ticket04-rbac-demo`)
- **Security Group:** `GRP-Azure-Support-Readers`
- **Status:** Resolved

---

## Problem Statement
A newly onboarded Junior CloudOps Engineer (`junior.cloudops`) needed read-only visibility into production Azure resources to investigate alerts and logs without risking accidental configuration changes or resource deletions.

---

## Resolution Steps

### 1. Provisioned User & Security Group in Microsoft Entra ID
1. Navigated to **Microsoft Entra ID** -> **Users** -> **+ New user** and created the account `junior.cloudops` (**Junior CloudOps Engineer**).
2. Navigated to **Microsoft Entra ID** -> **Groups** -> **+ New group** and created an `Assigned` **Security** group named **`GRP-Azure-Support-Readers`**.
3. Added `Junior CloudOps Engineer` as a direct member of `GRP-Azure-Support-Readers` to follow group-based access control best practices.

![Entra ID Security Group Membership](./ticket04-entra-group.png)

### 2. Assigned Least-Privilege RBAC Role on Resource Group
1. Opened the target resource group (`rg-ticket04-rbac-demo`) and navigated to **Access control (IAM)**.
2. Selected **+ Add** -> **Add role assignment** and chose the built-in **`Reader`** role.
3. Scoped the assignment to the security group **`GRP-Azure-Support-Readers`** rather than an individual user account to simplify future onboarding and offboarding.
4. Verified under the **Role assignments** blade that `GRP-Azure-Support-Readers` inherited `Reader` permissions at the resource group scope.

![Azure RBAC Reader Role Assignment](./ticket04-rbac-assignment.png)

---

## Verification & Governance Best Practices
- Confirmed `GRP-Azure-Support-Readers` displays `Type: Security` with `1` direct user member in Microsoft Entra ID.
- Confirmed `Reader` role assignment is active at the resource group scope (`This resource`), enforcing the **Principle of Least Privilege**.
