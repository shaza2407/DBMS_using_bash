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

### Directory Structure

```text
BashDBMS/
│
├── main.sh
├── database_manager.sh
├── table_manager.sh
├── record_manager.sh
├── validation.sh
├── display.sh
│
└── databases/
    │
    ├── University/
    │   ├── Students/
    │   │   ├── metadata
    │   │   └── data.csv
    │   │
    │   └── Courses/
    │       ├── metadata
    │       └── data.csv
    │
    └── Company/
        └── Employees/
            ├── metadata
            └── data.csv
```

### Metadata Structure

Each table has a metadata file that stores its schema information:

- Table name.
- Number of columns.
- Column names.
- Column data types.
- Primary key information.

Example:

```text
TABLE_NAME=Students
COLUMN_COUNT=3
COLUMN_NAMES=ID,Name,Age
COLUMN_TYPES=INT,STRING,INT
PRIMARY_KEY=ID
```

### Data Storage

Table records are stored in CSV files.

Example `data.csv`:

```csv
1,Ahmed,22
2,Mona,21
3,Omar,23
```

**Primary Key Constraint:** The first column of every table is considered its primary key and is used to uniquely identify records, particularly during delete and update operations.

## Application Menus

### Main Menu

```text
=================================
           BASH DBMS
=================================

1. Create Database
2. List Databases
3. Connect To Database
4. Drop Database
5. Exit

Choose an option:
```

### Database Menu

```text
=================================
       DATABASE: University
=================================

1. Create Table
2. List Tables
3. Drop Table
4. Insert Into Table
5. Select From Table
6. Delete From Table
7. Update Row
8. Back To Main Menu

Choose an option:
```

## Technologies Used

- **Bash:** Main programming and scripting language.
- **Linux Shell Utilities:** File system operations and text processing.
- **CSV:** Storage format for table records.
- **File System:** Persistent storage for databases and tables.

## Getting Started

### Prerequisites

- Linux or a Unix-like operating system.
- Bash shell.
- Standard command-line utilities such as `awk`, `sed`, `grep`, and `find`.

### Installation

1. Clone the repository:

```bash
git clone <repository-url>
```

2. Navigate to the project directory:

```bash
cd BashDBMS
```

3. Give execution permission to the main script:

```bash
chmod +x main.sh
```

4. Run the application:

```bash
./main.sh
```

## Project Development Plan

The project is developed incrementally through the following phases:

- [ ] **Phase 1:** Project setup and architecture.
- [ ] **Phase 2:** Database management operations.
- [ ] **Phase 3:** Table management operations.
- [ ] **Phase 4:** CRUD operations on table records.
- [ ] **Phase 5:** Data validation and error handling.
- [ ] **Phase 6:** Testing and CLI improvements.

### Bonus Features

- [ ] SQL command interpreter to execute SQL-like statements instead of navigating menus.
- [ ] GUI interface to provide a graphical alternative to the CLI.

## Design Considerations

- Databases are stored locally as directories.
- Relative paths are used to ensure portability.
- Table metadata and raw records are stored separately.
- Database and table operations are implemented using reusable Bash functions.
- Input validation is performed before modifying stored data.
- The first column is treated as the primary key.

## Future Improvements

Potential enhancements include:

- Support for conditional queries using `WHERE`.
- Support for selecting specific columns.
- Sorting and filtering records.
- More data types and constraints.
- Improved CSV parsing and handling of special characters.
- SQL command support.
- Graphical user interface.

---

**Project:** Bash Shell Script Database Management System (DBMS)  
**Language:** Bash  
**Storage:** CSV + Metadata Files  
**Interface:** Command-Line Interface (CLI)
