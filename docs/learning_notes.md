# 📘 SQL & Data Analytics: Learning Notes

Concepts I've learned while building the *Profit Leak Detection* project, each with its purpose and an example. Examples use the MapleMart retail database.

---

## Contents
1. [Working with raw data files](#1-working-with-raw-data-files)
2. [Git & GitHub](#2-git--github)
3. [Database concepts](#3-database-concepts)
4. [SQL Lesson 1: SELECT & FROM](#4-sql-lesson-1-select--from)
5. [SQL Lesson 2: WHERE](#5-sql-lesson-2-where)
6. [More SQL keywords](#6-more-sql-keywords)

---

## 1. Working with raw data files

### What is "raw data"?
- **Raw data** is the original data exactly as it was received: nothing fixed, nothing removed.
- **Purpose of keeping it untouched:** if a mistake is made later, I can always go back to the original. Raw files are kept in their own folder (e.g. `data/raw/`) and never edited.

### CSV files
- A **CSV** (comma-separated values) file is plain text: one row per line, values separated by commas. The first line is the **header row** (the column names).
  ```
  store_id,store_name,city,province
  S001,Toronto East,Toronto,ON
  ```
- **Purpose:** a simple, universal format that any tool (Excel, databases, Python) can read.

### Excel vs the real file
- Excel **changes how data is displayed** when it opens a CSV. Dates in different formats are shown the same way, and text like `$3.99` is shown as currency.
- **Notepad shows the file exactly as it is**, which is what a database will read.
- If a CSV is **saved** from Excel, Excel rewrites it in its own format and the original is lost. When closing a raw file, choose **Don't Save**.
- Excel's limit is about **1,048,576 rows**. Bigger files go into a database.

---

## 2. Git & GitHub

### Concepts
| Term | What it is | Purpose |
|---|---|---|
| **Git** | A tool that tracks changes to project files | Keeps a history of my work, so I can see or undo any change |
| **GitHub** | A website that stores Git projects online | Backs up my work and lets others (recruiters) see it |
| **Repository (repo)** | A project folder tracked by Git | Holds all project files and their history |
| **Commit** | A saved snapshot with a short message | Records *what* changed and *why* |
| **Push** | Uploading commits to GitHub | Makes my latest work visible online |
| **Clone** | Downloading a GitHub repo to my computer | Creates a local copy that's already linked to GitHub |
| **.gitignore** | A file listing what Git should skip | Keeps large or private files (like raw data) off GitHub |

### Commands
| Command | Purpose |
|---|---|
| `git clone <link>` | Download a repo from GitHub and link it (one time) |
| `cd "folder path"` | Move into a folder in cmd |
| `git status` | See which files changed and what will be uploaded |
| `git add .` | Select all changed files for the next commit |
| `git commit -m "message"` | Save a snapshot with a description |
| `git push` | Upload commits to GitHub |
| `git reset` | Un-select files that were added (files themselves are untouched) |

### Everyday workflow
```bash
cd "path\to\project-folder"
git add .
git status
git commit -m "Describe what was done"
git push
```

### Example `.gitignore`
```
data/raw/     # skip the raw data folder
*.csv         # skip every CSV file
~$*           # skip Excel temporary files
```

---

## 3. Database concepts

### The tools
| Tool | What it is | Purpose |
|---|---|---|
| **Database** | An organised store of data in tables | Holds large amounts of data that can be queried quickly |
| **PostgreSQL** | A free, professional database system | The database where the project data lives |
| **pgAdmin** | A visual app for PostgreSQL | Browse tables, import files and run SQL |
| **SQL** | Structured Query Language | The language used to ask the database questions |
| **Query Tool** | The SQL editor inside pgAdmin | Where queries are written and run (**F5**) |

### Tables, columns, rows and values
| Term | Meaning | Excel equivalent |
|---|---|---|
| **Table** | A set of related data | A sheet |
| **Column** | One type of information (e.g. `city`) | A column heading |
| **Row** | One record (e.g. one store) | A row |
| **Value** | What's in one cell (e.g. `Toronto`) | A cell |

### Column vs value ⭐
| | Example | How it's written in SQL |
|---|---|---|
| **Column name** | `channel` | No quotes → `channel` |
| **Value** | `Online - Delivery` | Single quotes → `'Online - Delivery'` |

> **Quotes = what's inside the boxes. No quotes = the name on the box.**

### Data types
- A **data type** tells the database what kind of data a column holds.

| Type | Holds | Example |
|---|---|---|
| `TEXT` | Any text, letters, symbols | `'Toronto'`, `'S001'` |
| `INTEGER` | Whole numbers | `168000` |
| `NUMERIC` | Decimal numbers (prices) | `6.49` |
| `DATE` | Calendar dates | `2025-03-26` |

- **Purpose:** the right type lets the database do maths on numbers, sort dates correctly, and reject invalid values.
- **IDs are usually TEXT**, even when they look numeric (store IDs, postal codes, phone numbers), because they're never used in calculations and could lose leading zeros.
- **Rule of thumb:** if it won't be added, subtracted or averaged, it's TEXT.

### Raw tables vs clean tables
| Stage | Data types | Primary keys | Purpose |
|---|---|---|---|
| **Raw tables** | All `TEXT` | None | Load the file exactly as it is, without errors, so nothing is lost |
| **Clean tables** | Proper types (INTEGER, DATE…) | Yes | Fixed, trustworthy data ready for analysis |

- If a raw column were typed `DATE` and the file contained an unusual date format, the import would **fail** or **misread** it. Loading as TEXT first avoids that.

### Primary key
- **What it is:** a column whose values are **unique** and **never empty**, e.g. `store_id`.
- **Purpose:** identifies each row, so one record can never be confused with another, and blocks duplicates.
- **Example:**
  ```sql
  store_id TEXT PRIMARY KEY
  ```
- Used on **clean** tables. Raw tables skip it, so that duplicates in the source file can still be loaded and then investigated.

### Load validation
- **What it is:** after importing, count the rows in each table and compare them with the source file.
- **Purpose:** proves no rows were lost or duplicated during the import.
- **Example:**
  ```sql
  SELECT COUNT(*) FROM raw_stores;
  ```

### Importing a CSV in pgAdmin
1. Right-click the table → **Import/Export Data**
2. Switch to **Import**, choose the file
3. Format: `csv` · Encoding: `UTF8` (keeps accents like *Montréal* correct)
4. Options: **Header ON** (first line is column names) · Delimiter `,`
5. **OK**

---

## 4. SQL Lesson 1: SELECT & FROM

A **query** is a question I ask the database. Every query is built from **keywords**, and each keyword has one job. These are the keywords from Lesson 1.

### `SELECT`
- **What it does:** Chooses **which columns** appear in the result.
- **Purpose:** Tables often have many columns. `SELECT` lets me show only the information I need for my question.
- **Syntax:**
  ```sql
  SELECT column1, column2, column3
  ```
- **Example:**
  ```sql
  SELECT store_name, city, province
  FROM raw_stores;
  ```
  → Shows only the store name, city and province for every store, and hides the other 5 columns.
- **Real-life comparison:** In Excel, hiding every column except the ones I care about.
- **Watch out:**
  - Separate column names with **commas**, but put **no comma after the last one**.
  - Column names take **no quotes**.
  - `SELECT` is always the **first** word of a query.

### `*` (asterisk)
- **What it does:** Means **"all columns."**
- **Purpose:** A quick way to see everything in a table without typing every column name. Useful for exploring a table for the first time.
- **Syntax:**
  ```sql
  SELECT *
  ```
- **Example:**
  ```sql
  SELECT *
  FROM raw_products;
  ```
  → Shows all 9 columns of the products table.
- **Real-life comparison:** Opening the whole Excel sheet with nothing hidden.
- **Watch out:** In real reports, professionals list the exact columns they need. `*` is mainly for exploring.

### `FROM`
- **What it does:** Tells the database **which table** to get the data from.
- **Purpose:** A database holds many tables. `FROM` points the query at the right one.
- **Syntax:**
  ```sql
  FROM table_name
  ```
- **Example:**
  ```sql
  SELECT *
  FROM raw_orders;
  ```
  → Looks inside the orders table.
- **Real-life comparison:** Clicking the right tab at the bottom of an Excel workbook.
- **Watch out:**
  - The table name must be spelled exactly as it was created.
  - `FROM` comes right **after** `SELECT`.

### `LIMIT`
- **What it does:** Shows only the **first N rows** of the result.
- **Purpose:** Big tables (like 1.9 million order lines) are slow to display and impossible to read. `LIMIT` lets me **peek** at a sample to understand the data.
- **Syntax:**
  ```sql
  LIMIT number
  ```
- **Example:**
  ```sql
  SELECT *
  FROM raw_orders
  LIMIT 10;
  ```
  → Shows only 10 orders out of 679,000.
- **Real-life comparison:** Reading the first page of a long report instead of all of it.
- **Watch out:** `LIMIT` always goes at the **very end** of the query.

### `;` (semicolon)
- **What it does:** Marks the **end** of a SQL command.
- **Purpose:** When I write several queries in one window, the semicolon tells the database where each one stops.
- **Example:** `SELECT * FROM raw_stores;`
- **Real-life comparison:** A full stop at the end of a sentence.

### `--` (comment)
- **What it does:** Turns the rest of the line into a **note** that the database ignores.
- **Purpose:** To explain what a query does, for myself and anyone reading my code on GitHub.
- **Example:**
  ```sql
  -- Count how many stores are in each region
  SELECT region, COUNT(*) FROM raw_stores GROUP BY region;
  ```

### 💡 The order of a query
Keywords must always appear in this order (I'll add more as I learn them):
```
SELECT  → which columns
FROM    → which table
WHERE   → which rows
GROUP BY→ how to group
ORDER BY→ how to sort
LIMIT   → how many rows
```

---

## 5. SQL Lesson 2: WHERE

### `WHERE`
- **What it does:** Keeps only the **rows** that match a condition.
- **Purpose:** To focus on the part of the data my question is about, like only Ontario stores, only online orders, or only Electronics products. `SELECT` chooses columns; `WHERE` chooses rows.
- **Syntax:**
  ```sql
  WHERE column_name = 'value'
  ```
  - **Left side:** the **column** to check (no quotes)
  - **Right side:** the **value** to look for (single quotes, exact spelling and capitals)
- **Example:**
  ```sql
  SELECT store_name, city
  FROM raw_stores
  WHERE city = 'Toronto';
  ```
  → Shows only the stores in Toronto.
- **Real-life comparison:** Using the filter dropdown on an Excel column and ticking one value.
- **Watch out:**
  - `WHERE` comes **after** `FROM`.
  - The left side is always a **column** name, not the table name.
  - The value must match the data **exactly**: `'Discount Store'` ≠ `'Discount store'`.

### `=` (equals)
- **What it does:** Checks whether a column **exactly matches** a value.
- **Purpose:** To find rows with one specific value.
- **Example:**
  ```sql
  SELECT *
  FROM raw_orders
  WHERE channel = 'Online - Delivery';
  ```
  → Only orders delivered to the customer's home.

### `<>` (not equal)
- **What it does:** Checks whether a column is **different from** a value.
- **Purpose:** To exclude one value and keep everything else.
- **Example:**
  ```sql
  SELECT store_name, region
  FROM raw_stores
  WHERE region <> 'Ontario';
  ```
  → Every store **outside** Ontario.
- **Real-life comparison:** In an Excel filter, ticking "Select All" and then unticking one value.

### `AND`
- **What it does:** Combines two conditions; **both** must be true.
- **Purpose:** To narrow results down further when my question has two requirements.
- **Example:**
  ```sql
  SELECT store_name, city
  FROM raw_stores
  WHERE region = 'Prairies'
    AND store_type = 'Supercentre';
  ```
  → Stores that are in the Prairies **and** are Supercentres.
- **Real-life comparison:** "I want a shirt that is blue **and** size M." It must be both.
- **Watch out:** More `AND`s give **fewer** results.

### `OR`
- **What it does:** Combines two conditions; **either one** can be true.
- **Purpose:** To include rows that match any of several values.
- **Example:**
  ```sql
  SELECT *
  FROM raw_customers
  WHERE age_band = '18-24'
     OR age_band = '65+';
  ```
  → The youngest and the oldest customers together.
- **Real-life comparison:** "I'll take tea **or** coffee." Either one is fine.
- **Watch out:**
  - More `OR`s give **more** results.
  - Repeat the column name each time: `age_band = '18-24' OR age_band = '65+'`, not `age_band = '18-24' OR '65+'`.

### Rules to remember
- SQL **keywords** are not case-sensitive (`select` = `SELECT`), but **values in quotes are**.
- Watch the **Canadian spelling**: `Supercentre`, not `Supercenter`.
- Don't use `>` or `<` on TEXT columns: they compare alphabetically, not as numbers. Use them on number and date columns.

---

## 6. More SQL Keywords

*Keywords used to build and check tables. Several get a full lesson later.*

### `CREATE TABLE`
- **What it does:** Builds a new, **empty** table: column names and data types only, no rows.
- **Purpose:** Before importing data, the database needs a "container" with the right columns to hold it.
- **Syntax:**
  ```sql
  CREATE TABLE table_name (
      column1 TYPE,
      column2 TYPE
  );
  ```
- **Example:**
  ```sql
  CREATE TABLE raw_stores (
      store_id    TEXT,
      store_name  TEXT,
      city        TEXT,
      province    TEXT,
      region      TEXT,
      store_type  TEXT,
      square_feet TEXT,
      open_date   TEXT
  );
  ```
- **Real-life comparison:** Typing only the header row in a new Excel sheet.
- **Watch out:**
  - Every column needs a **name and a type**.
  - Commas between columns, but **none after the last one**.
  - Column names and order should match the CSV header.

### `TEXT` (data type)
- **What it does:** Tells the database a column holds **text** (letters, numbers, symbols, anything).
- **Purpose:** In raw tables, everything is `TEXT` so messy values (`$3.99`, `23/05/2007`) load without errors.
- **Other types coming later:** `INTEGER` (whole numbers), `NUMERIC` (decimals like prices), `DATE` (dates).

### `ALTER TABLE ... RENAME TO`
- **What it does:** Changes an existing table's name. The data inside stays the same.
- **Purpose:** To fix a badly named table without deleting and recreating it.
- **Example:**
  ```sql
  ALTER TABLE raw_data RENAME TO raw_stores;
  ```
- **Real-life comparison:** Renaming a sheet tab in Excel.

### `COUNT(*)`
- **What it does:** Counts **how many rows** there are.
- **Purpose:** To answer "how many" questions, and to check that imports loaded every row (load validation).
- **Example:**
  ```sql
  SELECT COUNT(*)
  FROM raw_stores
  WHERE store_type = 'Discount Store';
  ```
  → One number: how many Discount Stores there are.
- **Real-life comparison:** The "Count" shown at the bottom of Excel when you select cells.
- **Watch out:** On its own, it returns **one number** for the whole table. Combined with `GROUP BY`, it returns one count per group.

### `DISTINCT`
- **What it does:** Shows each **unique** value **once**, hiding repeats.
- **Purpose:**
  - To see what values actually exist in a column (the exact spelling to use in `WHERE`).
  - To spot inconsistent values that should be the same.
- **Example:**
  ```sql
  SELECT DISTINCT province
  FROM raw_stores;
  ```
  → Each province value listed once. Also a quick way to spot the same thing written different ways (e.g. `ON` and `Ontario`).
- **Real-life comparison:** Excel's filter dropdown, which lists each value once.

### `ORDER BY` with `ASC` / `DESC`
- **What it does:** **Sorts** the result by a column.
- **Purpose:** To put results in a useful order, like biggest first, alphabetical, or newest first.
- **Syntax:**
  ```sql
  ORDER BY column ASC    -- smallest → largest, A → Z (default)
  ORDER BY column DESC   -- largest → smallest, Z → A
  ```
- **Example:**
  ```sql
  SELECT region, COUNT(*) AS store_count
  FROM raw_stores
  GROUP BY region
  ORDER BY store_count DESC;
  ```
  → Regions from most stores to fewest.
- **Real-life comparison:** Excel's Sort A→Z / Z→A buttons.

### `GROUP BY`
- **What it does:** Puts rows with the **same value** into **groups**, so I can calculate something for each group.
- **Purpose:** To answer "**per**" questions: stores **per** region, orders **per** channel, sales **per** month.
- **Example:**
  ```sql
  SELECT region, COUNT(*)
  FROM raw_stores
  GROUP BY region;
  ```
  → One row per region, with its number of stores.
- **Real-life comparison:** An Excel **pivot table** with region in Rows and Count in Values.
- **Watch out:**
  - The column in `GROUP BY` takes **no quotes**: `GROUP BY region`.
  - Usually, the columns in `SELECT` (other than counts and totals) must also be in `GROUP BY`.
  - **Good habit:** the group counts should add up to the total row count.

### `AS` (alias)
- **What it does:** Gives a column in the result a **new, readable name**.
- **Purpose:** To make results clearer, like `store_count` instead of `count`, especially for reports and dashboards.
- **Example:**
  ```sql
  SELECT region, COUNT(*) AS store_count
  FROM raw_stores
  GROUP BY region;
  ```
- **Real-life comparison:** Renaming a column heading in a report.

### `UNION ALL`
- **What it does:** **Stacks** the results of several queries on top of each other into one table.
- **Purpose:** To combine similar results in one view, like counting rows in all 8 tables at once.
- **Example:**
  ```sql
  SELECT 'stores' AS table_name, COUNT(*) FROM raw_stores
  UNION ALL
  SELECT 'products', COUNT(*) FROM raw_products;
  ```
  → One table with two rows: stores 40, products 362.
- **Watch out:** Each query must return the **same number of columns**, in the same order.

### `version()`
- **What it does:** A built-in function that returns the PostgreSQL version.
- **Purpose:** A quick test that the database is installed and connected.
- **Example:** `SELECT version();` → `PostgreSQL 18.7 ...`

---
