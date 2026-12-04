# Lab 03.1 — SQL Server Constraints

> **Course topic:** Completed (original hands-on exercises).  
> **GitHub documentation:** Reviewed; reorganised scripts still require an independent replay.  
> **Environment:** SQL Server Developer Edition / SSMS / disposable `TreinamentoDBA` database.

## 1. Objective

Create and test `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK`, `DEFAULT` and `NOT NULL` restrictions. Practise `ALTER TABLE` to remove/recreate constraints; compare `WITH NOCHECK`, `NOCHECK CONSTRAINT`, `CHECK CONSTRAINT`, and `WITH CHECK CHECK CONSTRAINT`.

This lab documents my personal studies, with Power Tuning training and Microsoft documentation as references. The `.sql` upload was split into runnable stages; the source Word file provides visual evidence. **Do not run these exercises on production databases.**

## 2. Lab objects

- `dbo.Department`: `Id` is an `IDENTITY` primary key. `Name_Employee` is the column name used in the original exercise, although `DepartmentName` would be clearer.
- `dbo.Employee`: employee ID, name, email, age, payment, registration date, department reference.
- Constraints: `PK_Department`, `PK_Employee`, `UQ_Employee_Email`, `FK_Employee_Department`, `CK_Employee_Age`, `CK_Employee_Payment`, and `DF_Employee_RegistrationDate`.

## 3. Implementation — Step by Step

### Step 1 — Setup and seed records

Execute [01-setup.sql](scripts/01-setup.sql) in a **fresh, isolated `TreinamentoDBA` database**. It creates the two tables, declares constraints, inserts one department and one employee, and queries the resulting rows.

For safety, this GitHub adaptation **does not automatically drop existing tables**, unlike the original study script. Stop and review if the tables already exist.

Earlier demonstration screenshots (using Portuguese table names from a previous iteration):

![Earlier constraint inspection](screenshots/01-legacy-constraint-overview.png)

![Earlier valid records](screenshots/02-legacy-sample-data.png)

### Step 2 — Test each constraint

Open [02-test-constraints.sql](scripts/02-test-constraints.sql) and execute each test **separately**. Some statements intentionally fail, and that failure is the expected result.

| Scenario | Expected result |
|---|---|
| Reuse `Department.Id = 1`, after enabling `IDENTITY_INSERT` | 2627 — duplicate `PRIMARY KEY` |
| Use `Employee.DepartmentId = 99` | 547 — `FOREIGN KEY` violation |
| Insert duplicate `Email` | 2627 — `UNIQUE` violation |
| Insert `Age = 16` | 547 — age `CHECK` violation |
| Omit `RegistrationDate` | Successful insert using `DEFAULT` |
| Omit `Name_Employee` | 515 — `NOT NULL` violation |

**Screenshots from the earlier exercise** (Portuguese object names, but equivalent concepts):

![Earlier duplicate email test](screenshots/03-legacy-unique-violation.png)

![Earlier duplicate primary key test](screenshots/04-legacy-primary-key-violation.png)

![Earlier foreign key violation](screenshots/05-legacy-foreign-key-violation.png)

![Earlier minimum-age violation](screenshots/06-legacy-check-age-violation.png)

![Earlier default date test](screenshots/07-legacy-default-value.png)

![Earlier not-null test](screenshots/08-legacy-not-null-violation.png)

### Step 3 — DROP and ADD using ALTER TABLE

Run [03-alter-drop-add.sql](scripts/03-alter-drop-add.sql) **only once**, after the earlier tests. The script drops and recreates the PK, FK, UNIQUE, age CHECK, and DEFAULT constraints. `CK_Employee_Payment` is deliberately left in place.

The `ALTER COLUMN ... NOT NULL` command in the source repeats the existing nullability; it does not demonstrate a change from `NULL` to `NOT NULL`.

### Step 4 — Stricter age CHECK and WITH NOCHECK

Run [04-check-nocheck.sql](scripts/04-check-nocheck.sql) section by section:

1. Insert an employee aged 19 (valid under `Age >= 18`).
2. Drop the old age constraint.
3. Try adding `CHECK (Age >= 21)` normally: **expected error 547** due to existing data.
4. Add the stricter rule with `WITH NOCHECK`: pre-existing rows are not verified; the constraint is **untrusted**.
5. Disable with `NOCHECK CONSTRAINT` and re-enable with `CHECK CONSTRAINT`; prior untrusted data remain unvalidated.
6. Try `WITH CHECK CHECK CONSTRAINT`: **expected error 547**, because the age-19 row is still present.

The source Word shows the failed validation:

![WITH CHECK CHECK fails on existing data](screenshots/09-check-check-validation-error.png)

### Step 5 — Inspect trust and enablement

Run [05-inspect-constraints.sql](scripts/05-inspect-constraints.sql) to inspect `is_disabled` and `is_not_trusted` in `sys.check_constraints` and `sys.foreign_keys`.

The captured result in the document is:

| Constraint | is_disabled | is_not_trusted |
|---|---:|---:|
| `CK_Employee_Payment` | 0 | 0 |
| `CK_Employee_Age` | 0 | 1 |

![Enabled but untrusted constraint](screenshots/10-untrusted-constraint-status.png)

Interpretation: `CK_Employee_Age` is **enabled** but **untrusted**. New changes are checked against the rule, while old rows were not verified. To restore trust, correct all violations and run `ALTER TABLE dbo.Employee WITH CHECK CHECK CONSTRAINT CK_Employee_Age;`.

### Step 6 — Optional cleanup

[99-cleanup-reference.sql](scripts/99-cleanup-reference.sql) contains **commented-out** table deletion statements. Cleanup is optional and must be reviewed before running.

## 4. How to Reproduce This Lab

| Order | Script | Expected outcome |
|---|---|---|
| 1 | [01-setup.sql](scripts/01-setup.sql) | Tables, constraints and seed rows |
| 2 | [02-test-constraints.sql](scripts/02-test-constraints.sql) | Individual negative tests and DEFAULT success |
| 3 | [03-alter-drop-add.sql](scripts/03-alter-drop-add.sql) | Constraints rebuilt |
| 4 | [04-check-nocheck.sql](scripts/04-check-nocheck.sql) | Age-21 constraint created as untrusted; validation fails on age 19 |
| 5 | [05-inspect-constraints.sql](scripts/05-inspect-constraints.sql) | Status and trust inspected |
| Optional | [99-cleanup-reference.sql](scripts/99-cleanup-reference.sql) | Read-only check; destructive commands commented out |

**Important:** this is a staged training workflow, not an idempotent migration. Do not select all scripts and execute them at once. The original source includes intentional errors; pause at each step to check the observed outcome.

## 5. Lessons Learned

- `IDENTITY` generation differs from `PRIMARY KEY` uniqueness.
- Existing rows can prevent a new/stricter CHECK constraint from being created with validation.
- `WITH NOCHECK` creates an enabled but untrusted constraint when existing rows are not checked.
- `CHECK CONSTRAINT` and `WITH CHECK CHECK CONSTRAINT` are not equivalent regarding validation of old rows.
- A query against `sys.check_constraints` helps verify whether an enabled rule is trusted.

## 6. Documentation Notes

- **Screenshots 01–08 are from an earlier version of this study using `Funcionarios`, `Departamentos` and `DataCadastro`.** The final SQL uses `Employee`, `Department` and `RegistrationDate`. Screenshots 09–10 correspond to the final English-named age constraint exercise. Replace older screenshots for a completely uniform final presentation.
- This README separates *source evidence* (SSMS screenshots and original statements) from *reviewer-edited scripts*. The author reports having tested the exercise in order, but the split GitHub files have **not** been executed independently by the reviewer.
- The original script contained automatic `DROP TABLE` statements; they were replaced by an existence guard in the GitHub version to prevent accidental data loss.

## 7. References

- [Microsoft Learn — ALTER TABLE (Transact-SQL)](https://learn.microsoft.com/en-us/sql/t-sql/statements/alter-table-transact-sql)
- [Microsoft Learn — UNIQUE and CHECK constraints](https://learn.microsoft.com/en-us/sql/relational-databases/tables/unique-constraints-and-check-constraints)
- [Microsoft Learn — sys.check_constraints](https://learn.microsoft.com/en-us/sql/relational-databases/system-catalog-views/sys-check-constraints-transact-sql)
- [Power Tuning — Tarefas do Dia a Dia de um DBA](https://cursos.powertuning.com.br/course/tarefas-do-dia-a-dia-de-um-dba)

*Independent lab notes, not an official Power Tuning training repository.*
