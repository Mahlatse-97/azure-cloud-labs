# Support Ticket #02: Web Server Connectivity & Admin Password Recovery

## Ticket Summary
- Issue: Users were unable to reach the staging web server (vm-web-prod01) over HTTP, and the developer was locked out due to a forgotten local administrator password.
- Root Cause: The attached Network Security Group (NSG) lacked an inbound rule allowing TCP Port 80 traffic, and local credentials required an out-of-band reset.
- Resolution: Added an inbound NSG firewall rule permitting HTTP traffic and reset the local administrator credentials using the Azure VM Agent.

## Troubleshooting & Verification
1. Firewall Remediation: Navigated to Virtual Machine > Networking > Network settings and created a high-priority inbound security rule (Allow-HTTP-Inbound) permitting TCP Port 80 traffic.

![Inbound HTTP Firewall Rule](./ticket-02-nsg-rule.png)

2. Credential Recovery: Navigated to Virtual Machine > Help > Reset password and reset the local admin account (azureadmin) via the Azure VM Agent without requiring a server reboot.

![Admin Password Reset](./ticket-02-password-reset.png)

3. Decommissioning: Verified configuration changes and deleted rg-support-ticket-02 to eliminate ongoing compute and public IP charges.
