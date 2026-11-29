# Task 24 – End-to-End Retail Business Analytics

The goal of this task was to perform end-to-end data analysis by retrieving data from a SQL database, cleaning and analyzing it using Python, and building an interactive business analytics dashboard in Power BI.

## Project Workflow

### 1. SQL Data Extraction
- Connected Python to the MySQL database.
- Retrieved retail sales data using SQL JOIN queries.
- Combined information from Orders, Customers, Products, and Order Details tables.

### 2. Data Cleaning and Analysis (Python)
- Loaded SQL data into Pandas DataFrame.
- Converted order dates into datetime format.
- Converted numerical columns into appropriate data types.
- Removed duplicate records.
- Handled missing values.
- Performed category-wise and region-wise sales analysis.
- Identified top-performing products.
- Exported the cleaned dataset to CSV.

### 3. Power BI Dashboard
Created an interactive Retail Business Analytics Dashboard containing:

**Key Performance Indicators (KPIs):**
- Total Sales
- Total Profit
- Total Orders
- Total Quantity

**Visualizations:**
- Category-wise Sales
- Region-wise Sales
- Top 10 Products by Sales
- Region-wise Profit

**Interactive Filters:**
- Region
- Category
- Order Date

## Business Insights

1. Technology generated the highest sales, totaling 82,617.73.
2. The West region achieved the highest profit of 10,721.57, while the Central region recorded a loss of 2,313.28.
3. Cisco TelePresence System EX90 Videoconferencing Unit was the top-selling product, generating 22,638.48 in sales.

## Technologies Used

- MySQL
- SQL
- Python
- Pandas
- MySQL Connector
- Power BI
- Data Visualization

## Project Files

- task24_analysis.py – Python script for SQL data extraction, cleaning, and analysis.
- Task_24_Retail_Sales_Cleaned.csv – Cleaned retail sales dataset.
- Task_24_Retail_Business_Analytics.pbix – Interactive Power BI dashboard.

## Project Summary

This project demonstrates an end-to-end data analytics workflow, from SQL data extraction and Python-based data cleaning to interactive dashboard development in Power BI.
**Week:** 2  
**Task:** 24 – Advanced End-to-End Analytics
