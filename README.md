# MySQL Support Ticketing Database

A small MySQL database modeling a customer support ticketing system, built to practice core database concepts including schema design, joins, aggregate functions, and CRUD operations.

## Overview

The database tracks support tickets raised by customers and assigned to support agents — similar to how a telecom or IT support team might manage incoming issues (e.g. network problems, account access issues, app crashes).

## Structure

- **Agents** — support staff handling tickets
- **Customers** — customers raising issues
- **Tickets** — individual support tickets, linking a customer to an agent, with status and timestamps

## Files

- `schema.sql` — database and table creation, with sample data
- `queries.sql` — practice queries covering:
  - Filtering (`WHERE`, `LIKE`)
  - Sorting and limiting results (`ORDER BY`, `LIMIT`)
  - Joins (`INNER JOIN`, `LEFT JOIN`)
  - Aggregation (`GROUP BY`, `COUNT`, `HAVING`)
  - Data modification (`UPDATE`, `DELETE`)
  - String formatting (`CONCAT_WS`)

## How to Run

1. Open MySQL Workbench, MySQL CLI, or any MySQL-compatible SQL editor
2. Run `schema.sql` first to create the database, tables, and sample data
3. Run any query from `queries.sql` to explore the data

## What This Demonstrates

- Designing a normalized schema with foreign key relationships
- Writing joins across multiple related tables
- Using aggregate functions to summarize data (e.g. tickets handled per agent)
- Basic data manipulation (updating ticket status, removing records)
