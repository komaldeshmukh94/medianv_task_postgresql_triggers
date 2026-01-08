# PostgreSQL Functions

## What is a Function?
A **Function** is a reusable block of SQL logic that:
- Accepts parameters
- Performs operations
- Returns a value

---

## Why Use Functions?
- Reuse business logic
- Improve performance
- Keep SQL clean
- Use inside SELECT queries
- Used by triggers

---

## Function Characteristics
- Must return a value
- Can accept parameters
- Written in PL/pgSQL
- Can be called inside SELECT

---

## Function vs Procedure

| Function | Procedure |
|--------|----------|
| Returns value | No return value |
| Used in SELECT | Cannot be used in SELECT |
| Used in triggers | Used for transactions |

---

## Function Syntax
```sql
CREATE OR REPLACE FUNCTION function_name(parameters)
RETURNS return_type AS $$
BEGIN
    -- logic
    RETURN value;
END;
$$ LANGUAGE plpgsql;
```
