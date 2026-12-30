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

Each database is represented as a
