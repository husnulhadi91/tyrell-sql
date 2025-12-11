# SQL Optimization Query

## Purpose
Improve performance of a complex SQL JOIN + text-search query that originally took ~8 seconds by focussing on subquery and JOINs for the filtered required data only.

## Key Improvements

### 1. Use FULLTEXT instead of OR + LIKE
LIKE '%keyword%' disables indexes and forces full table scans.  
Replacing with FULLTEXT reduces cost dramatically.

### 2. Filter Jobs first using subquery
Instead of joining 13 tables before filtering, the optimized version:
- Searches Jobs table only
- Limits to 50 rows
- Joins other tables afterward
This reduces JOIN load.

### 3. Add required indexes
Foreign keys, deleted flags, and FULLTEXT indexes are added.

## Contents

- **original-query.sql** – Full original query
- **optimized-query.sql** – New optimized query
- **indexing.sql** – SQL for creating required indexes

## Expected Performance Gain
8 seconds → < est 300 ms
Tested enviroment by using small scale set up in local only 

## Time Spent
~2 hours
