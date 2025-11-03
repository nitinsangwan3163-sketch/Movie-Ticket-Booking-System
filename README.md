# Online Learning Platform - DBMS Package

This package contains SQL files and an ER diagram for an **Online Learning Platform** that handles:
- Courses, Modules, and Content management
- Student enrollments and progress tracking
- Assessments and submissions
- Grading and sample queries

Files included:
- `tables.sql`       : DDL (table creation). Oracle-friendly (uses SEQUENCE). Comments show MySQL/Postgres equivalents.
- `insert_data.sql`  : Sample INSERT statements to populate the schema with example data.
- `queries.sql`      : Useful queries (reports, progress, enrollment lists, assessment reports).
- `er_diagram.png`   : Simple ER diagram (visual)
- `README.md`        : This file

**Usage notes**
- The DDL is written to be compatible with Oracle (uses `NUMBER`, `VARCHAR2`, `DATE`, `CLOB`, `SEQUENCE`).
  - If you use MySQL/Postgres, replace `NUMBER` with `INT`/`SERIAL`/`BIGINT` and `VARCHAR2` with `VARCHAR`.
  - Remove Oracle `TRIGGER` + `SEQUENCE` combos and use `AUTO_INCREMENT` (MySQL) or `SERIAL`/`GENERATED` (Postgres).
- Run `tables.sql` first, then `insert_data.sql`, then use `queries.sql` to test reports.
- This package is intended as a starting point — adapt constraints, datatypes and indexes for your DBMS & workload.

If you'd like a version specifically tailored for MySQL or PostgreSQL (with `AUTO_INCREMENT`/`SERIAL`), tell me and I'll produce it.
