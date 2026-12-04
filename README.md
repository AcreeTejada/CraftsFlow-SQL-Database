# CraftsFlow | E-Commerce Database Design & SQL Analytics

## Project Overview

CraftsFlow is a relational database inspired by the Etsy marketplace, developed as a collaborative academic project for CMSC 225: Database Modelling/Techniques at Lawrence University in Fall 2026.

The project simulates core e-commerce operations and explores how relational databases can support business analytics, inventory management, data integrity, and transaction management.

All transactional data used in this project is fictional.

## Project Motivation

We chose Etsy because it offered a different approach to e-commerce compared to platforms like Amazon. Its focus on handmade and vintage goods serves a more specialized audience, making it an interesting platform to model. It was also a marketplace that other students in our class had not chosen.

Given how frequently we shop online, we wanted to better understand what happens behind the scenes and how a relational database supports everyday e-commerce operations.

## Business Questions

The database was designed to address three primary business questions:

1. Which product categories generated the most sales and revenue in October 2026?
2. How do shipping times and delivery delays vary across carriers, and how do they relate to customer ratings?
3. Which products are estimated to run out of stock within the next 14 days based on sales over the previous 30 days?

## Technical Skills & Tools

| Area | Tools and Techniques |
|---|---|
| Database Management | MySQL 8.0 |
| Programming | SQL |
| Database Design | Entity-Relationship Modeling |
| Normalization | 1NF, 2NF, 3NF |
| Data Integrity | Primary Keys, Foreign Keys, CHECK Constraints |
| Data Analytics | Multi-Table Joins, Aggregations, Date Functions |
| Inventory Analysis | Sales-Based Stock Depletion Estimates |
| Transaction Management | Transactions, Row-Level Locking, Concurrency Control |
| Project Planning | Requirements Analysis and Scope Definition |

## Database Architecture

The database consists of 11 interconnected relational tables:

- SELLER
- SHOP
- CATEGORY
- LISTING
- LISTING_VARIANT
- CUSTOMER
- ORDER
- ORDER_ITEM
- SHIPMENT
- CARRIER
- REVIEW

The relational design was developed following Third Normal Form (3NF) principles to minimize redundancy and support data integrity.

### Entity-Relationship Diagram

![CraftsFlow Entity-Relationship Diagram](Images/CraftsFlowERD.png)

## SQL Implementation

The SQL implementation includes:

- Database and table creation
- Fictional marketplace data
- Primary and foreign key constraints
- Data validation constraints
- Multi-table analytical queries
- Transaction and concurrency demonstrations

### Business Analytics

| Analysis | Purpose |
|---|---|
| Sales and Revenue | Identify high-performing product categories |
| Shipping Performance | Examine delivery times, delays, and customer ratings |
| Inventory Management | Identify products at risk of stock depletion |

### Transaction Management

Two-user demonstrations were developed to explore concurrent database operations:

1. Two customers attempting to purchase the last available product.
2. A seller updating a product price while another user attempts to access the product for purchase.

These scenarios demonstrate conditional updates, transactions, row-level locking, and the preservation of historical purchase prices.

## Getting Started

### Requirements

- MySQL 8.0
- MySQL Workbench or another MySQL-compatible SQL client

### Instructions

1. Run `sql/database_setup.sql` to initialize the demonstration database, create the tables, and populate them with fictional data.
2. Execute the analytical queries individually from `sql/business_queries.sql`.
3. Open two separate database sessions to explore the transaction demonstrations using the relevant statements in `business_queries.sql` and `two_user_demonstration.sql`.

**Warning:** The setup script drops and recreates the 11 project tables within the dedicated demonstration database. The demonstration queries also modify selected inventory and pricing records.

## Project Scope & Limitations

- All transactional data is fictional and intended for educational purposes.
- The database does not include artisan production costs, profit margins, external payment gateways, or live shipping APIs.
- Inventory depletion estimates assume that recent sales rates remain relatively consistent.
- Shipping performance calculations are limited to delivered items with reviews and may weight shipments containing multiple reviewed items more heavily.
- User authorization and access-view concepts were documented as design considerations.

## Challenges and Lessons Learned

One of our initial challenges was determining the relationships between entities and finding the right number of tables. We wanted each table to serve a distinct purpose while remaining connected to the overall database and its business requirements.

Something I found interesting was how closely SQL resembles the English language. Although it can appear intimidating at first, queries become more intuitive once you understand the fundamentals and how different clauses work together.

The more challenging part was translating our business questions into SQL queries and determining which clauses and functions were appropriate.

I also enjoyed the balance between creativity and technical problem-solving. Developing the ERD, relational schema, and project documentation felt like the more creative side of the project, while implementing the database and writing SQL queries challenged our technical understanding.

## Contributors

**Acree Tejada**
- Led the definition of project requirements and project scope.
- Collaborated on database design, normalization, SQL implementation, analytical queries, transaction demonstrations, and project documentation.

**Jayden Robinson**
- Led the definition of project assumptions and the initial design approach.
- Collaborated throughout the subsequent database development and implementation process.

## Academic Context

Lawrence University

CMSC 225: Database Modelling/Techniques

Fall 2026

This project was developed for educational purposes and is not affiliated with Etsy.
