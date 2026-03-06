# XYZ RETAIL STORE SALES ANALYSIS

**Full Stack Data Analysis Project:**
**End-to-End Retail Sales Analysis Using Python, SQL, and Power BI**

## Project Overview

This project demonstrates a complete data analysis workflow using multiple industry tools. The goal was to simulate how a data analyst receives raw business data, processes it, answers key business questions, and presents insights through a dashboard.

The dataset used in this project represents a retail store sales data, consisting of two related tables:

- **List of Orders** – Contains high-level information about each order such as customer details, order date, region, and sales.

- **Order Details** – Contains detailed information about the individual items purchased in each order.

By cleaning and combining these two datasets, the project explores sales performance, customer behavior, and business insights that could help management make informed decisions.

## Project Objective

The objective of this project is to simulate a real-world data analysis scenario by performing the following tasks:

- Understand the dataset structure and business context

- Generate realistic business questions (as if provided by management)

- Clean and prepare the dataset for analysis

- Store the data in a relational database

- Use SQL to answer business questions

- Present insights through an interactive dashboard

This project serves as a portfolio demonstration of the complete data analysis pipeline.

## Tools & Technologies Used
### Dataset Source

- **Kaggle** – Used to obtain the retail sales dataset.

### Data Understanding & Business Context

- **ChatGPT** – Used to review the dataset structure and simulate a management perspective by generating realistic business questions that the analysis should answer.

### Data Cleaning

**Python** – Used to clean and prepare the dataset before analysis.

Tasks performed in Python included:

- Handling missing values

- Standardizing column formats

- Preparing the data for database storage

### Database & Querying

**SQL** – Used to:

- Create the relational database

- Import cleaned data

- Perform analytical queries

- Answer business questions provided by management

### Data Visualization

**Power BI** – Used to build a dashboard that visually communicates the key insights discovered during the analysis.

## Analysis Workflow

The project followed a structured data analysis pipeline:

1. **Dataset Acquisition**

- Retail sales dataset downloaded from Kaggle.

2. **Data Understanding**

- Examined the columns and structure of both tables.

- Identified relationships between the tables.

3. **Business Question Generation**

Simulated a management scenario where business stakeholders asked analytical questions about sales performance.

4. **Data Cleaning**

- Cleaned and prepared the dataset using Python.

5. **Database Creation**

- Created tables in SQL to store the cleaned data.

6. **SQL Analysis**

- Wrote SQL queries to answer business questions and extract insights from the dataset.

7. **Dashboard Development**

- Built a Power BI dashboard to visualize key findings and business metrics.

## Example Business Questions

Some of the questions explored in this analysis include:

- Which regions generate the highest sales?

- Which product categories perform the best?

- What are the most profitable products?

- How do sales trends change over time?

- Which customers contribute the most revenue?

These questions mimic the types of insights **business managers and decision makers typically request from data analysts.**

## Dashboard

The final stage of the project was creating a Power BI dashboard to present the insights in a clear and interactive format.

The dashboard highlights:

- Sales performance

- Regional sales distribution

- Product category performance

- Key business metrics

*(Dashboard preview included in the repository)*

Full-Stack-Data-Analysis-Project/
│
├── data/
│   ├── list_of_orders.csv
│   └── order_details.csv
│
├── python/
│   └── data_cleaning.ipynb
│
├── sql/
│   └── analysis_queries.sql
│
├── dashboard/
│   └── powerbi_dashboard.png
│
└── README.md

## Key Skills Demonstrated

This project showcases the ability to:

- Work with structured datasets

- Perform data cleaning using Python

- Design and query relational databases with SQL

- Translate business problems into analytical queries

- Build data visualizations and dashboards

- Execute a full end-to-end data analysis workflow

## Conclusion

This project demonstrates how multiple tools in the data analytics ecosystem can be integrated to transform raw data into actionable insights.

By combining Python, SQL, and Power BI, the project replicates the workflow of a real-world data analyst — from raw data exploration to business insight delivery.

## Future Improvements

This project represents the first complete version of the analysis. Future updates will focus on improving both the analytical depth and the presentation of insights.

Planned improvements include:

- Add business recommendations based on the analysis findings

- Build a full, interactive, PowerBI report

- Expand the SQL analysis with more advanced queries and deeper business insights

- Add a Key Insights section to clearly document important findings from the analysis

- Implement data validation checks to improve data quality handling

- Explore automation of the analysis workflow to make the pipeline more reproducible

**These anticipated improvements are to gradually transform the project from a demonstration of tools into a more complete business intelligence solution.**
