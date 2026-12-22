![SQL 1](sql-1.png)
![SQL 2](sql-2.png)
![SQL 3](sql-3.png)
![SQL 4](sql-4.png)
![SQL 5](sql-5.png)
![SQL 6](sql-6.png)
![Dashboard](dashboard.png)

![Banner](IMG_5337.jpeg)

# telco-customer-churn-analysis
End-to-end Telco Customer Churn Analysis using MySQL for data cleaning, transformation and exploratory analysis, with an interactive Microsoft Excel dashboard for visualization and business insights.
![Banner](IMG_5337.jpeg)

## Introduction

Customer churn, the loss of clients or subscribers, is a key indicator of the health of a business. In the highly competitive telecommunications market, retaining existing customers is often more cost-effective than acquiring new ones. This project therefore explores customer behavior and identifies which factors are most strongly associated with churn, enabling the company to design targeted retention strategies.

In this dataset, the churn column shows whether a customer has left or stayed with the company, where "Yes" means churned and "No" means stayed. The dataset covers subscribed to, account information such as contract and tenure, and billing information such as monthly and total charges.

## Objectives
- Determine the overall churn rate
- Identify which customer groups have a higher likelihood of churning
- Examine how contract, payment method and services affect churn
- Assess the relationship between tenure and churn
- Examine how monthly charges relate to churn
- Create an Excel dashboard to visualize the findings
- Provide recommendations to reduce churn

##Dataset
-Source: [Telco Customer Churn dataset on kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)
-Rows: 7,043 Customers
-Columns: 21 (demographics, services, account and billing information)
-Target column: Churn (Yes / No)

## Tools Used
_MYSQL- data cleaning, transformation and exploratory analysis
-Microsoft Excel- dashboard, charts and visualization
-GitHub- documentation and version control

## Data Cleaning
-Removed duplicate customer IDs
-Fixed blank values in TotalCharges and converted it to numeric
-Standardized Yes/No values in churn and service columns
-Checked for missing values and inconsistent entries

##Key Findings
-Overall churn rate: 26.5% (1,869 out of7,043 customers churned)
-Month-to-month contract customers churn the most (42.7%)
-New customer with tenure 0-12 months have the highest churn
-Customers without TECH Support and Online Security churn more 
-Electronic check payment has the highest churn among payment methods
-Fiber optic customers churn more than DSL customers
-Higher monthly charges are associated with higer churn

## Recommendations
-Encourage month-to-month customers to switch to 1-year or 2-year contracts with discounts
-Offer onboarding support and welcome offers foe new customers in their first 12 months
-Bundle Tech Support and Online Security with internet plans
-Encourage customers using Electronic check to switch automtic payment methods
-Review pricing for Fiber optic plans and improve service quality
-Create retention offers for high monthly charge customers

## Project Files
- [README.md](README.md) - project documentation
- [Telco-Churn-Dashboard.xlsx](Telco-churn-Dashboard.xlsx) - Excel dashboard with charts and KPIS
-  [telco_churn_analysis.sql](telco_churn_analysis.sql) - SQL queries used for analysis

## Conclusion
This project shows that contract type, tenure, payment method and add-on services are the strongest drivers of churn. By targeting moth-to-month, new and high- paying customers with better support and contact incentives, Telco can significantly reduce churn.
