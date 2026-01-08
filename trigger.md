# PostgreSQL Triggers

## What is a Trigger?
A **Trigger** is a database object that automatically executes a function
when a specific event occurs on a table.

Triggers do not contain logic directly.
They always execute a **trigger function**.

---

## Why Use Triggers?
- Automatically enforce business rules
- Maintain data integrity
- Create audit logs
- Modify data before or after saving
- Reduce manual coding in applications

---

## Trigger Events
- INSERT
- UPDATE
- DELETE

---

## Trigger Timing
- BEFORE → executes before the operation
- AFTER → executes after the operation

---

## Trigger Level
- ROW level → executes for each affected row
- STATEMENT level → executes once per SQL statement

---

## Trigger Execution Flow
1. SQL operation is executed
2. Trigger is fired
3. Trigger calls a function
4. Function logic runs

---

## Important Keywords
- NEW → new row data
- OLD → previous row data
- TG_OP → operation type (INSERT, UPDATE, DELETE)


