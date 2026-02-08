# Data Loading Process

## Overview

The Olist dataset consists of 9 CSV files.
Each CSV file was loaded into PostgreSQL as a separate table
to preserve the original data structure.

## Tools

- PostgreSQL
- COPY / \copy command

## Loading Approach

- One CSV file corresponds to one table
- Data was loaded in a dependency-safe order
- No data transformation was applied during loading
- Original raw data was preserved

## Notes

- Timestamp columns were stored using PostgreSQL TIMESTAMP type
- Some columns contain NULL values, which were intentionally allowed
- Foreign key constraints were added after data loading (if applicable)
