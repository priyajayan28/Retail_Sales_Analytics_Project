# Retail Sales Analytics Project

## 1. Project Overview
This project focuses on analyzing retail sales data using SQL, Microsoft Excel and Power BI. The objective is to explore sales performance, customer information and product performance to identify useful business insights.

## 2. Business Problem
A retail business needs to understand its sales performance across different products, categories, countries and time periods.

This project uses data analysis to answer important business questions and support better business decisions.

## 3. Tools Used
- SQL Server – Data exploration and advanced analysis
- Microsoft Excel – Data quality checks, pivot tables, KPIs and charts
- Power BI – Interactive dashboard and data visualization

## 4. Dataset
The project uses three datasets:

- Customers
- Products
- Sales

The Excel workbook contains approximately:
- 18,484 customer records
- 60,398 sales records
- 295 product records

## 5. SQL Analysis

### Exploratory Data Analysis
- Explored database tables and columns.
- Identified customer countries and product categories.
- Analyzed first and last order dates.
- Calculated total sales, quantity and average price.
- Analyzed customers by country and gender.
- Identified top and lowest revenue-generating products.
- Analyzed category and customer revenue.

### Advanced Data Analysis
- Monthly and yearly sales performance.
- Running total of sales using window functions.
- Product performance comparisons.
- Year-over-year sales comparisons using LAG().
- Category contribution to total sales.
- Product cost segmentation.
- Customer spending segmentation.

## 6. Excel Analysis
### Excel Dashboard

![Excel Dashboard](Excel%20Dashboard.png)
The Excel workbook includes:
- Data quality checks.
- Customer, sales and product datasets.
- Pivot table analysis.
- Top product sales analysis.
- Category and country sales analysis.
- Monthly sales analysis.
- Charts and dashboard elements.

### Data Quality Findings
- 19 missing order dates identified in the sales data.
- No exact duplicate sales records found.
- No missing customer values found.
- No duplicate customer keys found.
- 7 blank product maintenance values identified.
- 2 zero product cost values identified for verification.

## 7. Power BI Dashboard
![Power BI Dashboard](Powerbi%20dashboard.png)
An interactive Power BI dashboard was developed to present important sales metrics and business performance.

The dashboard includes KPI cards, sales trends, category and country analysis, and top product analysis.

The Power BI file and dashboard screenshot are included in this repository.

## 8. Key Business Insights

Based on the sales analysis, the following insights were identified:

1. **Total Sales:** The business generated total sales of 29,356,250.

2. **Category Performance:** Bikes generated 28,316,272 in sales, making them the highest-performing category. Accessories generated 700,262, while Clothing generated 339,716.

3. **Country Performance:** The United States recorded the highest sales at 9,162,327, followed closely by Australia at 9,060,172.

4. **Top Product:** Mountain-200 Black-46 was the highest-revenue product in the Top Products analysis, generating 1,373,454.

5. **Monthly Sales:** December 2013 recorded the highest monthly sales in the Excel analysis, reaching 1,874,128.

6. **Data Quality:** The analysis identified 19 missing order dates, 7 blank product maintenance values and 2 products with zero cost values.



## 9. Business Recommendations
- Continue monitoring the performance of the Bikes category.
- Explore opportunities to improve Accessories and Clothing sales.
- Study sales performance across countries to identify growth opportunities.
- Monitor top-performing and low-performing products.
- Regularly check data quality to improve reporting accuracy.

## 10. Project Files
- SQL Exploratory Data Analysis
- Advanced Data Analytics SQL
- Excel Sales Analysis Workbook
- Power BI Retail Sales Dashboard
- Dashboard Screenshot

## 11. Conclusion
This project demonstrates the use of SQL, Excel and Power BI together in a retail sales analysis workflow, from data exploration and quality checks to business analysis and dashboard reporting.
