✈️ Flight Bookings & Revenue Insights

📌 Project Overview

Flight Bookings & Revenue Insights is an end-to-end Data Analytics and Business Intelligence project built from scratch using Microsoft SQL Server and Power BI.

The project simulates an airline business environment under the fictional brand SkyWings Airlines, focusing on flight bookings, passenger activity, revenue performance, discounts, and operational trends.

The main objective is to transform raw transactional data into a structured analytical database and an interactive Power BI dashboard that provides meaningful business insights.

---

🛠️ Technology Stack

- Database: Microsoft SQL Server
- Query Language: T-SQL
- Data Modeling: Star Schema
- ETL: T-SQL / SQL Server
- BI & Visualization: Power BI
- Version Control: Git & GitHub

---

🏗️ Data Architecture

The database was designed using a Star Schema to separate transactional data from descriptive dimensions and improve analytical querying.

Fact Table

- "FactBooking"

Contains the main booking-level transactional data used for revenue, passenger, booking, and discount analysis.

Dimension Tables

- "DimDate"
- "DimCustomer"
- "DimFlight"
- "DimAirport"

This structure allows analytical queries to efficiently combine booking transactions with customer, flight, airport, and date information.

---

🔄 ETL Process

The project includes a dedicated ETL layer implemented using SQL scripts.

ETL workflow

Raw Data → Data Cleaning → Dimension Loading → Fact Loading → Analytical Views → Power BI

The ETL scripts handle the transformation and loading of data into the analytical model.

Examples:

ETLAirPort.sql
ETLCustomer.sql
ETLDate.sql
ETLFlights.sql
ETLFactBooking.sql

Data quality and validation were also considered through supporting SQL scripts such as:

Check.sql
NumberClean.sql

---

📊 Power BI Dashboard

The Power BI dashboard provides an interactive overview of airline performance.

Key KPIs

- Total Revenue: 491K
- Running Revenue: 617K
- Total Bookings: 57K

Main Visualizations

🌍 Passengers by Region

Breakdown of passengers across major geographical regions:

- Asia
- Europe
- Middle East
- North America

💰 Total Revenue by Country

Comparison of revenue generated across major markets including:

- India
- UAE
- USA
- Germany
- Singapore
- France
- Qatar
- Thailand
- UK

🏷️ Discount by City

Analysis of discounts across major cities such as:

- London
- Paris
- Frankfurt
- Doha
- New York
- Dubai
- Singapore
- Mumbai

📈 Daily Passenger Trend

Daily passenger activity used to identify fluctuations and operational trends over time.

🎛️ Interactive Filters

The dashboard also provides interactive filtering by:

- Aircraft
- Date

---

🧮 SQL Analytics

Analytical views were created to simplify reporting and provide reusable datasets for BI analysis.

Examples include:

vw_FactBooking_Analytics.sql
vw_FactBooking_Details.sql

These views help separate analytical logic from the visualization layer and make the Power BI reporting process more structured.

---

⚡ Database & Query Optimization

The project focuses on keeping analytical logic within the SQL Server backend rather than relying entirely on Power BI calculations.

Areas covered include:

- Efficient T-SQL queries
- Fact and Dimension modeling
- Reusable SQL Views
- Data validation
- ETL transformation
- Key and relationship management
- Query performance considerations

The database structure was designed with analytical performance and maintainability in mind.

---

📁 Project Structure

Flight-Bookings-Revenue-Insights/
│
├── Check.sql
├── Create DimAirport.sql
├── Create DimCustomers.sql
├── Create DimDate.sql
├── Create DimFlights.sql
├── Create FactBooking.sql
│
├── ETLAirPort.sql
├── ETLCustomer.sql
├── ETLDate.sql
├── ETLFactBooking.sql
├── ETLFlights.sql
│
├── KEYs.sql
├── NumberClean.sql
├── craetetable transaction.sql
│
├── vw_FactBooking_Analytics.sql
├── vw_FactBooking_Details.sql
│
├── README.md
└──Screenshot 2026-08-10 152523.png

---

🔍 Business Questions Answered

The project can be used to answer questions such as:

- What is the total revenue generated from bookings?
- How many total bookings were made?
- Which countries generate the highest revenue?
- Which regions contribute the most passengers?
- Which cities receive the highest discounts?
- How does passenger volume change over time?
- How does revenue perform across different markets?
- How can booking data be structured for efficient BI reporting?

---

🚀 End-to-End Workflow

Raw Transactional Data
        ↓
Data Cleaning & Validation
        ↓
ETL Processing
        ↓
Star Schema
        ↓
Fact & Dimension Tables
        ↓
SQL Analytical Views
        ↓
Power BI
        ↓
Interactive Business Dashboard
        ↓
Business Insights

---

📸 Dashboard Preview

"Flight Bookings & Revenue Insights" (Screenshot%202026-08-10%20152523.png)

---

🎯 Key Skills Demonstrated

This project demonstrates practical experience in:

- SQL Server
- T-SQL
- Data Cleaning
- ETL Development
- Data Modeling
- Star Schema
- Fact & Dimension Tables
- SQL Views
- Data Validation
- Query Optimization
- Power BI
- Dashboard Development
- Business Intelligence
- Data Analytics

---

💡 Project Outcome

This project demonstrates how raw airline booking data can be transformed into a structured analytical solution using SQL Server and Power BI.

Rather than building only a visualization layer, the project focuses on the complete analytics workflow:

Data → Database → ETL → Data Model → SQL Analytics → Power BI → Business Insights

---

👨‍💻 Author

Yazan Shahin

Data Analytics | SQL | Power BI | Business Intelligence | SQL Developer
