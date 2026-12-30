# Bash Shell Script Database Management System (DBMS)

A lightweight Database Management System implemented entirely using **Bash Shell Scripting**. The application provides an interactive command-line interface (CLI) that allows users to create and manage databases, define tables, and perform CRUD (Create, Read, Update, Delete) operations on stored records.

## Project Overview

The main objective of this project is to develop a simple DBMS that enables users to store, retrieve, and manipulate structured data directly on the hard disk without relying on an external database engine.

The application uses the local file system for database storage, where each database is represented as a directory and each table is stored in files containing its metadata and records.

## Features

### 1. Database Management

The main menu provides the following operations:

- **Create Database:** Create a new database.
- **List Databases:** Display all available databases.
- **Connect to Database:** Select and access a specific database.
- **Drop Database:** Delete an existing database.

### 2. Table Management

After connecting to a database, users can manage its tables through the database menu:

- **Create Table:** Create a new table by specifying its columns and data types.
- **List Tables:** Display all tables available in the connected database.
- **Drop Table:** Delete an existing table.

### 3. Record Management (CRUD Operations)

The application supports the following operations on table records:

- **Insert:** Add new records to a table.
- **Select:** Retrieve and display table records in a formatted view.
- **Delete:** Remove records using the primary key.
- **Update:** Modify existing record values.

### 4. Data Validation

- Support for different data types, including integers, floating-point numbers, and strings.
- Validate user input according to the defined column data types.
- Prevent duplicate primary key values.
- Validate database and table names.
- Handle invalid inputs and missing records.

## Database Storage Architecture

The application stores databases inside a dedicated `databases` directory located relative to the project script.

Each database is represented as a directory, and each table has its own directory containing metadata and raw data files.
# Bash Shell Script DBMS

A menu-based command-line Database Management System written in Bash. It stores databases, tables and records as directories and files on disk.

## Requirements

- Bash
- Standard Unix tools: `awk`, `mkdir`, `rm`, `mv`, `touch`, `dirname`, `basename`

## How to Run

```bash
cd DBMS_using_bash
./main.sh
```

## Features

### Main Menu

| Option | Description |
|---|---|
| Create Database | Creates a new database |
| List Databases | Shows all databases |
| Connect To Database | Opens the table menu of a database |
| Drop Database | Deletes a database and all its tables, after confirmation |
| Exit | Closes the program |

### Table Menu

| Option | Description |
|---|---|
| Create Table | Defines columns, their types and the primary key |
| List Tables | Shows all tables in the database |
| Drop Table | Deletes a table and its data, after confirmation |
| Insert into Table | Adds one row |
| Select From Table | Shows all rows, or rows where a column equals a value |
| Delete From Table | Deletes one row by its primary key, after confirmation |
| Update Row | Changes one column of the row with a given primary key |
| Back to Main Menu | Returns to the Main Menu |

## Project Structure

```
DBMS_using_bash/
├── main.sh               # Entry point and Main Menu
├── database_manager.sh   # Database operations
├── table_manager.sh      # Table Menu and table operations
├── record_manager.sh     # Insert, select, delete, update
├── validation.sh         # Input checks
├── display.sh            # Messages and input helpers
└── databases/            # All stored data
```

## Storage Format

```
databases/
└── <database_name>/
    └── <table_name>/
        ├── metadata
        └── data
```

`metadata` describes the table:

```
table_name=students
cols_count=3
cols_names=id:name:age
cols_types=int:string:int
primary_key=id
```

`data` holds one record per line, with fields separated by `:`

```
1:Ali:21
2:Mona:22
```

## Validation Rules

- Database, table and column names start with a letter, followed by letters, digits or `_` (maximum 64 characters).
- A table has 1 to 20 columns, with unique names.
- Column types are `int` or `string`.
- Values cannot be empty or contain `:`.
- Primary key values are unique.
- Integers are stored without leading zeros (`007` becomes `7`).

## Limitations

- It is designed for one user at a time, because there is no file locking.
- There are no `NULL` values.
- Select filters by one column and supports equality only.able has a metadata file that stores its schema information:
