# PostgreSQL Audit Logs

## What is an Audit Log?
An **Audit Log** tracks changes made to data:
- What was changed
- When it was changed
- How it was changed

---

## Why Audit Logs Are Important
- Security and compliance
- Debugging and tracking
- Data change history
- Accountability

---

## What is Stored in Audit Logs?
- Operation type (INSERT, UPDATE, DELETE)
- Old data
- New data
- Timestamp

---

## How Audit Logging Works
1. Data change occurs
2. Trigger fires
3. Trigger function inserts record into audit table

---

## Audit Logging Components
- Main table
- Audit table
- Trigger function
- Trigger

---

## Real-Life Example
Tracking product price updates.


