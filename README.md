### Supply Chain Intelligence Dashboard

An end-to-end Data Warehouse & Business Intelligence project built using SQL Server and Power BI, designed to transform raw and inconsistent supply-chain data into actionable business insights.

The project follows a Medallion Architecture approach:

Bronze → Silver → Gold → Power BI

📊 Project Overview

The objective of this project was to build an analytical solution covering the main areas of a supply-chain business:

Sales & Profitability
Customers & Salesmen
Orders & Delivery Performance
Shipping & Markets
Product Performance
Discounts & Quantity Analysis

The final Power BI dashboard consists of four analytical pages:

Overview | Customers | Operations | Products

🏗️ Data Warehouse Architecture

The project follows a layered architecture to improve data quality, maintainability, and analytical performance.

Bronze Layer

Raw source data
Preserved source-level information
Initial data profiling

Silver Layer

Data cleaning and standardization
Handling missing values
Standardizing inconsistent categories
Removing logical duplicates
Preparing clean analytical data

Gold Layer

Business-ready dimensional model
Fact and dimension tables
Reusable analytical structure
Power BI-ready data
Architecture Diagram




🛠️ Tools & Technologies
SQL Server
Power BI
DAX
Power Query
Data Warehousing
Medallion Architecture
Dimensional Modeling
📈 Key KPIs

The final dashboard provides the following key metrics:

KPI	Value
Total Sales	$33.05M
Total Profit	$3.97M
Profit Margin	12.0%
Total Orders	65,752
Total Customers	20,652
Total Quantity	384.08K
Average Order Value	$502.7
Total Products	118
Average Product Price	$166.4
Total Discount	$3.73M
🔎 Key Insights
Sales & Markets
Europe generated the highest total sales among the displayed markets at $9.77M.
LATAM recorded the highest displayed total quantity at 112.94K.
The Consumer segment was the largest sales contributor with $17.2M in sales.
Operations & Delivery

One of the most important findings was the gap in delivery performance:

On-Time Delivery: 18.64%
Late Orders: 57.31%
Cancelled Orders: 2.08%
Average Delivery Days: 3.5

This indicates that delivery performance represents an important area for further operational investigation.

Shipping

Standard Class represented 59.94% of total orders, making it the dominant shipping mode.

Products

The product analysis focuses on:

Sales & Profit by Product
Product Discounts
Quantity
Product Pricing
Discount vs Profit relationships
🧹 Data Quality Challenges

A major part of the project was improving the reliability of the source data before analysis.

Key challenges included:

Inconsistent casing
Extra spaces
Abbreviated values
Logically duplicated categories
Missing values
Inconsistent Market names
Inconsistent Delivery Status values
Inconsistent Shipping Mode values
Maintaining the correct Fact-table grain

These issues were addressed through the transformation process while preserving the original source data in the Bronze layer.

📊 Dashboard

The final Power BI dashboard contains four analytical pages:

1. Overview

Provides a high-level view of:

Sales
Profit
Profit Margin
Orders
Quantity
Market Performance
Customer Segments
Sales Trends
2. Customers

Focuses on:

Customer performance
Customer segments
Salesmen
Sales & Profit by Salesman
Discount behavior
Customer geography
3. Operations

Focuses on:

Order trends
Order status
Delivery performance
Shipping modes
Market orders
Late delivery by region
4. Products

Focuses on:

Product sales
Product profitability
Product discounts
Quantity
Product pricing
Discount vs Profit
🎯 Business Recommendations

Based on the dashboard analysis:

Investigate the causes of late deliveries, especially across regions and shipping modes.
Review Standard Class performance, since it represents the majority of orders.
Analyze discount effectiveness to determine whether higher discounts are generating sufficient sales and profit.
Investigate market-level operational differences to identify where improvements could have the greatest impact.
Continue enforcing data standardization rules in the Silver layer to maintain reliable reporting.
📷 Dashboard Preview
Overview

<img width="965" height="542" alt="Overview" src="https://github.com/user-attachments/assets/98d2bb61-ad0b-4af7-9ac9-3f2adcb0310e" />



Customers


<img width="967" height="549" alt="Customers" src="https://github.com/user-attachments/assets/e307fd7f-1193-419d-ad3b-ab6dac26dfbc" />


Operations

<img width="966" height="546" alt="Orders" src="https://github.com/user-attachments/assets/6ec4cd33-c756-4358-af41-a2e28c3896fb" />



Products
<img width="967" height="545" alt="Products" src="https://github.com/user-attachments/assets/393218e5-09d6-4187-a213-255fd1c6e473" />


Diagram

<img width="1366" height="768" alt="Diagram" src="https://github.com/user-attachments/assets/34a5f6fa-03f8-4ca5-9abc-ade0d6324e6d" />


📁 Project Structure
supply-chain-intelligence-dashboard/
│
├── README.md
│
├── Dashboard/
│   └── SupplyChainDWH_Dashboard.pdf
│
├── SQL/
│   ├── Bronze/
│   ├── Silver/
│   └── Gold/
│
├── PowerBI/
│   └── Dashboard files

│[SupplyChainDWH_Dashboard.pdf](https://github.com/user-attachments/files/31106532/SupplyChainDWH_Dashboard.pdf)

├── Documentation/
│
└── Screenshots/
    ├── overview.png
    ├── customers.png
    ├── Orders.png
    ├── products.png
    └── data-warehouse-architecture.png
🚀 Project Goal

The main goal of this project was to build an end-to-end analytical workflow, starting from raw data and data-quality challenges and ending with a business-focused Power BI dashboard.

The project demonstrates how data engineering, data modeling, SQL, DAX, and visualization can work together to transform raw supply-chain data into meaningful business insights.

👤 Author

Mohamed Nashaat

Data Analyst | SQL | Power BI | Excel | Python

LinkedIn https://www.linkedin.com/in/mohamed-nashaat-47b685321/?locale=en
