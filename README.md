# Amtrak Data Analytics DBMS Project

## Overview
This project presents an end-to-end Database Management Systems (DBMS) and data analytics solution to analyze Amtrak operations.

It combines:
- Relational database design
- Data cleaning and transformation
- SQL-based analysis
- Tableau visualization

The objective is to generate insights on ridership, performance, and cost efficiency to support data-driven decision-making.

---

## Project Structure

###  SQL
Contains all database scripts required to build and analyze the system.

- **DROP.sql**  
  Drops existing tables to reset the database

- **CREATE.sql**  
  Creates all tables with primary keys, foreign keys, and constraints

- **INSERT.sql**  
  Inserts cleaned and structured data into tables

- **DML.sql**  
  Contains analytical queries answering key business questions:
  - Top 5 states by ridership
  - States with below-average guest rewards
  - On-Time Performance (OTP) analysis
  - Employment cost ratio evaluation

---

### Tableau
Contains the visualization layer of the project.

- **Tableau_Dashboard.twb**  
  Interactive dashboard used to:
  - Compare ridership across states
  - Visualize geographic distribution of rewards (AGR)
  - Analyze On-Time Performance trends
  - Evaluate employment cost efficiency

---

### Design.pdf
Represents the database design process, including:
- Business requirements and objectives
- Entity definitions and attributes
- ERD (Entity Relationship Diagram)
- Relational schema
- Business rules and referential integrity constraints

---

### Report.pdf
Detailed analytical report covering:
- Data processing and cleaning steps
- Database design iterations
- Key findings from SQL and Tableau analysis
- Insights on ridership, OTP, AGR, and cost ratios
- Business recommendations for optimization

---

### Presentation.pdf
Project presentation summarizing:
- Problem statement
- Approach and methodology
- Key SQL queries
- Dashboard insights
- Final recommendations

---

## Tech Stack
- SQL Server (Database & Querying)
- Tableau (Data Visualization)
- Excel (Data Cleaning & Preparation)
- Lucidchart (ERD Design)

---

## Key Insights
- Ridership is highest in major metropolitan regions (East Coast & California)
- States with lower guest rewards (AGR) tend to have lower ridership
- Higher On-Time Performance (OTP) is associated with Northeast Corridor routes
- Employment cost ratio varies independently of ridership trends

---

## Business Impact
This project helps:
- Identify inefficiencies in workforce allocation
- Improve route and station planning
- Optimize operational costs
- Enhance customer engagement through rewards programs

---

## How to Run the Project

### Step 1: Database Setup
Execute SQL files in the following order:
1. DROP  
2. CREATE  
3. INSERT  
4. DML  

### Step 2: Tableau Dashboard
- Open the `.twbx` file from the Tableau folder
- Connect to the SQL database if required
- Explore interactive visualizations

---

## Data Sources

This project utilizes publicly available datasets from:

- [Amtrak State Fact Sheets](https://www.amtrak.com/about-amtrak/amtrak-facts/state-fact-sheets.html)  
- [Amtrak Reports & Documents](https://www.amtrak.com/about-amtrak/reports-documents.html)  
- [Amtrak Train Routes](https://www.amtrak.com/train-routes)  
- [Great American Stations](https://www.greatamericanstations.com/)  

The data was cleaned, transformed, and structured into a relational database for analysis.

---

## Notes
This project was developed as part of a Database Management Systems (DBMS) course and is intended for academic and portfolio use.