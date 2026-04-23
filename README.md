# Paris Arrow Transit Database Implementation

## Overview

This project focuses on the implementation and operation of a relational database system designed to support transportation logistics for officials during a large-scale international event.

Given a predefined data model, the objective was to build, populate, and operate a fully functional database system using SQL, and extend it into a document-based representation using JSON and MongoDB.

The project demonstrates practical database skills including schema creation, data manipulation, reporting, and NoSQL integration.

---

## Project Tasks

The project is structured across six core tasks, each representing a key stage in database implementation and usage.

---

### Task 1 — Schema Definition

- Create missing database tables based on the provided logical model  
- Define primary keys and enforce uniqueness constraints  
- Apply column-level documentation for clarity  
- Implement foreign key relationships between tables  

**Outcome:**  
A complete relational schema capable of supporting officials, vehicles, and trip operations.

---

### Task 2 — Data Population

- Insert realistic test data into core tables  
- Populate officials, vehicles, and scheduled trips  
- Ensure data supports future operations and reporting  
- Execute all inserts within a single transaction  

**Outcome:**  
A fully populated database representing a working transportation system.

---

### Task 3 — Operational Data Manipulation

- Create sequences for generating unique identifiers  
- Insert new operational records without hardcoding keys  
- Record new trips linked to officials and vehicles  
- Update completed trips with actual timing information  
- Remove incomplete or cancelled trips based on events  
- Manage transactions using commit control  

**Outcome:**  
Simulation of real-world operational workflows including bookings, updates, and cancellations.

---

### Task 4 — Schema Modification

- Modify the existing schema to support new business requirements  
- Introduce new structures such as official roles and complaint tracking  
- Update existing records to align with the new schema  
- Ensure data integrity is preserved during structural changes  

**Outcome:**  
An evolved database structure capable of supporting additional operational features.

---

### Task 5 — Reporting and Querying

- Develop SQL queries to generate operational insights  
- Analyse location usage across pickup and drop-off points  
- Calculate driver payments based on completed trips  
- Format query outputs for readability and interpretation  
- Handle edge cases such as drivers with no completed trips  

**Outcome:**  
Meaningful reports derived from transactional data.

---

### Task 6 — JSON and MongoDB Integration

#### Part A — JSON Generation
- Convert relational data into structured JSON documents  
- Aggregate trip data under individual drivers  
- Construct nested objects representing trip details  

#### Part B — MongoDB Operations
- Create a MongoDB collection from JSON documents  
- Insert driver and trip data into the collection  
- Query nested data using MongoDB operators  
- Update documents by adding new trips and modifying driver status  

**Outcome:**  
A document-based representation of the relational data, demonstrating cross-model data handling.

---

## Key Concepts Demonstrated

- Relational database implementation using SQL  
- Data manipulation (INSERT, UPDATE, DELETE)  
- Transaction handling and sequence generation  
- Schema evolution in a live database  
- SQL-based reporting and aggregation  
- Conversion from relational data to JSON  
- NoSQL operations using MongoDB  
- Working with nested document structures  

---

## Tools & Technologies

- Oracle SQL  
- MongoDB  
- JSON Functions in SQL  
- Relational Database Concepts  
