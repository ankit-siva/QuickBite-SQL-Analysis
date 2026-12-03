# QuickBite – Food Delivery Operations Analysis

## Project Overview
This project analyses QuickBite's food delivery operations using MySQL. The objective is to extract business insights from order, customer, restaurant and delivery-agent data to support better business and operational decisions.

## Business Objectives
The analysis focuses on four key areas:

- **Geographic & Revenue Performance:** Compare order volumes and revenue across cities.
- **Restaurant & Cuisine Intelligence:** Identify top-performing restaurants and cuisine categories.
- **Customer Behaviour:** Analyse customer spending, loyalty and purchasing trends.
- **Delivery Operations:** Examine delivery-agent performance and operational efficiency.

## Database Structure
The database follows a Star Schema consisting of one fact table and three dimension tables.

| Table | Description |
|---|---|
| FACT_ORDERS | Order and delivery transaction records |
| DIM_CUSTOMER | Customer profile information |
| DIM_RESTAURANT | Restaurant, city and cuisine details |
| DIM_DELIVERY_AGENT | Delivery-agent information |

## Analysis Performed
Solved 21 SQL questions, comprising:
- 15 business analysis queries.
- 6 data anomaly detection queries.

SQL concepts used:
- JOIN operations
- GROUP BY and aggregate functions
- Subqueries
- Window functions
- Date-based analysis
- Data validation and anomaly detection

## Key Findings
- Analysed 24,665 food delivery orders across 50 restaurants, 505 customers and 100 delivery agents.
- Identified Meghna Sweets as the highest-revenue restaurant, generating approximately ₹6.24 lakh.
- Japanese cuisine generated approximately ₹34.40 lakh across 2,962 orders.
- Examined city-wise revenue, customer spending patterns and delivery performance.

## Tools & Technologies
- MySQL
- SQL
- MySQL Workbench

## Project Outcome
Developed practical SQL skills by solving business-oriented analytical problems, identifying revenue patterns and examining data quality issues in a food delivery operations database.
