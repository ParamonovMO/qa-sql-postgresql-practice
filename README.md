# QA SQL & PostgreSQL Practice

A small portfolio project demonstrating practical SQL skills for a QA Engineer using PostgreSQL.

## Project overview

The sample database represents a small online store. It contains customers, products, orders, and order items. The SQL scripts cover common data retrieval, aggregation, joins, and data-quality checks that are useful during database testing.

## Tech stack

- PostgreSQL 14+
- SQL
- pgAdmin / DBeaver / psql (any PostgreSQL client)

## Database structure

| Table | Purpose |
|---|---|
| `customers` | Customer profiles |
| `products` | Product catalog |
| `orders` | Customer orders |
| `order_items` | Products included in each order |

Relationships:
- One customer can have many orders.
- One order can contain many order items.
- One product can appear in many order items.

## How to run

1. Create a database, for example `qa_store`.
2. Run `sql/01_schema.sql`.
3. Run `sql/02_seed_data.sql`.
4. Run `sql/03_basic_queries.sql` to explore the data.
5. Run `sql/04_joins.sql` to practice joins.
6. Run `sql/05_qa_checks.sql` to execute data-quality checks.

You can run scripts in pgAdmin, DBeaver, or with `psql`.

Example using `psql`:

```bash
psql -U postgres -d qa_store -f sql/01_schema.sql
psql -U postgres -d qa_store -f sql/02_seed_data.sql
```

## SQL topics covered

- `SELECT`, `WHERE`, `DISTINCT`
- `ORDER BY`, `LIMIT`
- `COUNT`, `SUM`, `AVG`
- `GROUP BY`, `HAVING`
- `INNER JOIN`, `LEFT JOIN`
- `IS NULL`
- Data validation queries

## QA scenarios

The checks in `sql/05_qa_checks.sql` help identify:
- Duplicate customer emails
- Orders without a valid customer
- Order items with non-positive quantity or price
- Orders without any items
- Differences between an order's stored total and the calculated total
- Products with invalid prices

Expected result: each query should return **zero rows** for a clean dataset, except where the query is explicitly intended to show records (for example, products that have never been ordered).

## Suggested test cases

See [`docs/test-cases.md`](docs/test-cases.md) for example database test cases and expected results.

## Repository structure

```text
qa-sql-postgresql-practice/
├── README.md
├── sql/
│   ├── 01_schema.sql
│   ├── 02_seed_data.sql
│   ├── 03_basic_queries.sql
│   ├── 04_joins.sql
│   └── 05_qa_checks.sql
└── docs/
    └── test-cases.md
```

## Purpose

This repository is a compact SQL practice project for a QA Engineer portfolio. It can be extended with negative test data, constraints testing, transactions, indexes, and automated database checks.
