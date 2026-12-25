# Football Scouting Information System (SQL Server)

[![SQL tests](https://github.com/onuralpsb/scouting-information-system-database/actions/workflows/sql-tests.yml/badge.svg)](https://github.com/onuralpsb/scouting-information-system-database/actions/workflows/sql-tests.yml)

A relational database for a football scouting company. It tracks young prospects from the first scouting report to a contract offer: who scouted them, how they were graded, which agent represents them, and which clubs want them.

**Stack:** Microsoft SQL Server 2022, T-SQL, Docker Compose, GitHub Actions

## Highlights

- 14 related tables with primary, foreign, unique and check constraints
- A supertype and two subtypes: every `ORGANIZATION` is a `PRO_CLUB` or a `YOUTH_ACADEMY`, and only professional clubs can make offers
- A self-referencing table: scouts can supervise other scouts
- Scalar and table-valued functions, stored procedures with output parameters, clustered and covering indexes
- Example queries, from simple filters to outer joins, correlated subqueries and set operations

## Data model

```mermaid
erDiagram
    AGENT |o--o{ PROSPECT : represents
    PROSPECT ||--o| PHYSICAL_PROFILE : has
    PROSPECT ||--o{ HIGHLIGHT_REEL : "appears in"
    PROSPECT ||--o{ REPORT : "is assessed in"
    PROSPECT ||--o{ CONTRACT_OFFER : receives
    REGION |o--o{ SCOUT : employs
    SCOUT |o--o{ SCOUT : supervises
    SCOUT ||--o{ REPORT : writes
    REPORT ||--o{ SKILL_GRADE : contains
    ORGANIZATION ||--o| PRO_CLUB : "can be"
    ORGANIZATION ||--o| YOUTH_ACADEMY : "can be"
    PRO_CLUB ||--o{ CONTRACT_OFFER : makes
    ORGANIZATION ||--o{ PLAYS_IN : "takes part"
    MATCH ||--o{ PLAYS_IN : "is played by"
```

Every person, club, sponsor and contact detail in the sample data is fictional.

## Run it

You need [Docker](https://docs.docker.com/get-docker/).

```bash
git clone https://github.com/onuralpsb/scouting-information-system-database.git
cd scouting-information-system-database
cp .env.example .env            # then set your own password
docker compose up -d --wait
./scripts/setup.sh
./scripts/run_sql.sh queries/02_joins.sql
```

`setup.sh` drops and rebuilds every table, so you can run it again at any time.

**Without Docker:** open the files in `sql/` in SQL Server Management Studio or Azure Data Studio and run them in numeric order.

## Queries

| File | What it shows |
|---|---|
| [`01_filtering_and_aggregation.sql`](queries/01_filtering_and_aggregation.sql) | `WHERE`, `ORDER BY`, `TOP`, `GROUP BY`, catalog views |
| [`02_joins.sql`](queries/02_joins.sql) | Inner, left, right, full, cross and self joins |
| [`03_subqueries_sets_and_nulls.sql`](queries/03_subqueries_sets_and_nulls.sql) | `IN`, `EXISTS`, correlated subqueries, `UNION`, `INTERSECT`, `EXCEPT`, `COALESCE`, `CASE` |
| [`04_builtin_functions.sql`](queries/04_builtin_functions.sql) | String, date and numeric functions |
| [`05_functions_and_temp_tables.sql`](queries/05_functions_and_temp_tables.sql) | The project's own functions and a temporary table |
| [`06_stored_procedures.sql`](queries/06_stored_procedures.sql) | Procedures with output parameters |

## Tests

Every push starts a real SQL Server in GitHub Actions, builds the database twice, runs all the queries and checks the results. To run the checks yourself:

```bash
./scripts/run_sql.sh tests/check_results.sql
```

## Project structure

```text
sql/        Schema, sample data, functions, procedures and indexes, in numeric order
queries/    Example queries by topic
tests/      Result checks
scripts/    Database setup and SQL runner
```
