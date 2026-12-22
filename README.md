<p align="center">
  <a href="https://raw.githubusercontent.com/engineeredbyahmed/engineeredbyahmed/main/Farm.png"><img src="https://raw.githubusercontent.com/engineeredbyahmed/engineeredbyahmed/main/Farm.png" alt="UK farm sustainability database" width="580"></a>
</p>

<h1 align="center">
UK Farm Sustainability Database
</h1>

<p align="center">
Designing a normalized relational database and comparing relational and document-based data models for sustainable farm management.
</p>

<p align="center">

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql)
![SQL](https://img.shields.io/badge/SQL-Relational-blue)
![REST API](https://img.shields.io/badge/REST-API-success)
![Database Design](https://img.shields.io/badge/Database-Design-burgundy)
![MIT License](https://img.shields.io/badge/License-MIT-green)

</p>

---

# Overview

This project presents the design of a **normalized relational database** for managing sustainability information across farms in the United Kingdom.

The system models farms, crops, soil conditions, resource usage, and sustainability initiatives while applying **First, Second, and Third Normal Form (1NF–3NF)** to minimize redundancy and maintain data integrity.

The project also proposes a document-based database model to compare relational and NoSQL database architectures.

---

# Project Objectives

- Design a normalized relational database
- Apply 1NF, 2NF, and 3NF
- Build an Entity Relationship Diagram (ERD)
- Design RESTful API endpoints
- Compare relational and document-based databases

---

# Entity Relationship Diagram

<p align="center">
<img src="diagrams/ER diagram.png" width="900">
</p>

The relational database separates farms, crops, soil records, sustainability initiatives, resources, and resource usage into individual entities connected through primary and foreign keys.

Key design decisions include:

- Eliminating redundant data
- Resolving many-to-many relationships through a junction table
- Preserving referential integrity
- Supporting efficient querying and future scalability

---

# Relational vs Document Database

<p align="center">
<img src="diagrams/doc diagram.png" width="900">
</p>

To evaluate different data storage approaches, the project also proposes a document-based model that stores complete farm records within a single document.

### Relational Database

- Reduced redundancy
- Strong data integrity
- Primary and foreign key constraints
- Efficient analytical queries

### Document Database

- Flexible schema
- Hierarchical data representation
- Faster retrieval of complete farm records
- Simpler navigation of related information

The comparison highlights the trade-offs between consistency, flexibility, and query complexity when selecting an appropriate database architecture.

---

# Technologies

- MySQL
- SQL
- REST API Design
- Database Normalization
- Lucidchart

---

# Repository Structure

```text
.
├── diagrams/
│   ├── ER diagram.png
│   └── doc diagram.png
├── sql/
│   ├── UK_farm_sustainability.sql
├── README.md
└── LICENSE
```

---

# Future Improvements

- Implement the REST API using FastAPI
- Containerize the application with Docker
- Deploy using PostgreSQL
- Integrate real-world agricultural datasets
- Develop a web dashboard for querying farm sustainability data

---

# Author

**Ahmed Al Dulaim**

Biomedical Engineer • MSc Data Science  
University of Exeter
