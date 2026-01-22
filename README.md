# SQL Commands: DDL, DML, and DCL

This README provides a clear overview of **SQL commands** with examples, focusing on **DDL (Data Definition Language)**, **DML (Data Manipulation Language)**, and **DCL (Data Control Language)**. It is suitable for beginners and for academic or lab practice (e.g., MySQL / SQL Server).

---

## 1. DDL – Data Definition Language

DDL commands are used to **define, modify, and delete database structures** such as tables.

### Common DDL Commands

* `CREATE`
* `ALTER`
* `DROP`
* `TRUNCATE`
* `RENAME`

### Examples

#### Create Table

```sql
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(30)
);
```

#### Alter Table – Add Column

```sql
ALTER TABLE Student ADD email VARCHAR(50);
```

#### Alter Table – Modify Column

```sql
ALTER TABLE Student ALTER COLUMN name VARCHAR(100);
```

#### Drop Column

```sql
ALTER TABLE Student DROP COLUMN age;
```

#### Drop Table

```sql
DROP TABLE Student;
```

#### Truncate Table

```sql
TRUNCATE TABLE Student;
```

---

## 2. DML – Data Manipulation Language

DML commands are used to **insert, update, delete, and retrieve data** from tables.

### Common DML Commands

* `INSERT`
* `SELECT`
* `UPDATE`
* `DELETE`

### Examples

#### Insert Data

```sql
INSERT INTO Student (student_id, name, department, email)
VALUES (1, 'Adithya', 'Computer Science', 'adi@gmail.com');
```

#### Select Data

```sql
SELECT * FROM Student;
```

#### Update Data

```sql
UPDATE Student
SET email = 'adithya.cs@gmail.com'
WHERE student_id = 1;
```

#### Delete Data

```sql
DELETE FROM Student WHERE student_id = 1;
```

---

## 3. DCL – Data Control Language

DCL commands are used to **control access and permissions** in the database.

### Common DCL Commands

* `GRANT`
* `REVOKE`

### Examples

#### Grant Permission

```sql
GRANT SELECT, INSERT ON Student TO user1;
```

#### Revoke Permission

```sql
REVOKE INSERT ON Student FROM user1;
```

---

## 4. Summary Table

| Command Type | Purpose                    | Examples                       |
| ------------ | -------------------------- | ------------------------------ |
| DDL          | Defines database structure | CREATE, ALTER, DROP            |
| DML          | Manages table data         | INSERT, SELECT, UPDATE, DELETE |
| DCL          | Controls access            | GRANT, REVOKE                  |

---

## 5. Notes

* DDL commands **auto-commit** changes.
* DML commands can be **rolled back** (when used with transactions).
* DCL commands are mainly used by **database administrators**.

---

### Author

Prepared for SQL practice and academic reference.
