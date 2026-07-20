# High-Performance In-Memory Data Wrangling using data.table

## Project Objective

This project demonstrates high-performance data manipulation in R using
the **data.table** package. It focuses on processing a large synthetic
sales transaction dataset with efficient memory usage through
pointer-level reference updates (`:=`) and indexing using `setkey()`.

## Software Used

-   R
-   RStudio
-   data.table
-   Git & GitHub

## Dataset Description

-   Synthetic enterprise sales dataset
-   500,000 transaction records
-   Includes customer, product, sales, payment, and location
    information.

## Project Tasks

1.  Generate dataset
2.  Import dataset using `fread()`
3.  Explore dataset
4.  Data cleaning
5.  High-speed data manipulation
6.  In-place column updates (`:=`)
7.  Indexing using `setkey()`
8.  Grouping and aggregation
9.  Business analysis
10. Export reports and visualizations

## Output Files

    Output/
    ├── city_transactions.png
    ├── category_revenue.png
    ├── top_customers.png
    ├── payment_distribution.png
    ├── customer_summary.csv
    ├── product_summary.csv
    ├── city_summary.csv
    └── category_summary.csv

## Generated Visualizations

-   Transactions by City
-   Revenue by Category
-   Top 20 Customers
-   Payment Method Distribution

## Business Questions Solved

-   Highest revenue city
-   Highest selling product
-   Customer with most orders
-   Most-used payment method
-   Average transaction value
-   Highest revenue category
-   Top 20 customers by revenue
-   Top 20 products by quantity sold

## Steps to Run

1.  Install `data.table`.
2.  Open `high_performance_data_wrangling.R` in RStudio.
3.  Run the script.
4.  View CSV reports in the `Output` folder.
5.  View generated charts in the `Output` folder.

## Learning Outcomes

-   Efficient processing of large datasets
-   Reference semantics using `:=`
-   Fast indexing with `setkey()`
-   Aggregation and business reporting
-   Base R visualization

## Repository Structure

    High-Performance-DataWrangling-Week2/
    │── README.md
    │── high_performance_data_wrangling.R
    │── sales_transactions.csv
    │── Output/
