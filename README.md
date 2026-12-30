# Electronic Device Repair Service Database

Academic group project for SC2207 Database Systems, Nanyang Technological University (2026), SDAE Team 4.

## Overview

A relational database for an electronic device repair business, including customer accounts, devices, service tickets, repair procedures, technician work sessions, spare parts, purchasing, bills and warranty claims.

## Contents

- schema.sql: 20 related tables, primary and foreign keys, and CHECK constraints.
- sample_data.sql: demonstration records, with sample contact details anonymised.
- analytical_queries.sql: repair-time, revenue, warranty and repeat-customer queries.
- triggers.sql: stock-allocation trigger.
- trigger_tests.sql: original corporate, warranty and retail allocation scenarios.

## Running the project

Use Microsoft SQL Server and a new empty database (e.g. in SQL Server Management Studio). Run the scripts in this order:

1. schema.sql
2. sample_data.sql
3. analytical_queries.sql
4. triggers.sql
5. trigger_tests.sql (the third insert is expected to fail).

The scripts assume the default dbo schema. Recreate the database before repeating the insertion and trigger demonstrations.

## Attribution

Risshi Arivananthan — project team member. The original coursework is a collaborative effort, not an individually authored codebase
