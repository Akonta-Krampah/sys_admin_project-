# Linux Multi-Team Access Management

## 📌 Objective
Implement secure multi-user access to an application server so that developers, QA, operations, and managers each have the minimum permissions needed to perform their tasks.

---

## 👥 Users & Groups
- **devs** → modify application code
- **qa** → view logs
- **ops** → manage deployments and restart services
- **managers** → read reports

---

## 📂 Directory Structure
- `/srv/app/code` → developers
- `/srv/app/logs` → QA testers
- `/srv/app/reports` → managers

---

## 🔐 Permissions & ACL
- Developers: RWX on `/srv/app/code`
- QA: Read-only on `/srv/app/logs`
- Managers: Read-only on `/srv/app/reports`
- ACLs:
  - QA can also read reports
  - Managers can also read logs

---

## ⚙️ Sudo Rules
Members of `ops` group can restart only the app service without requiring root or full sudo access:

```bash
sudo systemctl restart app.service

