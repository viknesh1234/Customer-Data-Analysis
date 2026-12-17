# 🛒 Customer Data Analysis – Istanbul Shopping Mall

## 📌 Project Overview
This project analyzes customer purchasing behavior using **99,457 transactions** from 10 shopping malls in Istanbul, covering January 2021 to March 2023.

The objective is to understand customer shopping patterns, identify popular product categories, analyze payment preferences, and generate business insights using data analytics tools.

## 🎯 Project Objectives
- Analyze shopping patterns based on gender.
- Identify which gender purchases more products and generates higher revenue.
- Analyze customer behavior across different age groups.
- Understand product category performance.
- Examine payment method preferences and their relationship with other variables.
- Build interactive dashboards to visualize key findings.

## 📂 Dataset Information
- **Dataset:** Istanbul Shopping Mall Customer Transactions
- **Total Records:** 99,457
- **Total Columns (Cleaned):** 14
- **Shopping Malls:** 10
- **Product Categories:** 8
- **Payment Methods:** 3
- **Date Range:** January 2021 – March 2023

### Key Columns
`invoice_no`, `customer_id`, `gender`, `age`, `category`, `quantity`, `price`, `payment_method`, `invoice_date`, `shopping_mall`

## 🛠️ Tools & Technologies
- **Python:** Data cleaning and exploratory data analysis
- **Pandas & NumPy:** Data manipulation and processing
- **Matplotlib & Seaborn:** Data visualization
- **MySQL:** SQL queries and data analysis
- **Power BI:** Interactive dashboards and business insights
- **Jupyter Notebook:** Python development environment

## 🔄 Project Workflow
1. Data loading and understanding
2. Data cleaning and preprocessing using Python
3. Data quality validation
4. Exploratory Data Analysis (EDA)
5. SQL analysis using MySQL
6. Dashboard development using Power BI
7. Business insights and recommendations

## 📊 Key Analysis & Findings

### 1. Gender Analysis
- Female customers contributed approximately 59.81% of transactions.
- Female customers generated higher total revenue than male customers.

### 2. Age Group Analysis
- Customers aged 56–69 recorded the highest transactions, product sales, and revenue.
- Customers aged 36–45 had the highest average transaction value.

### 3. Product Category Analysis
- Clothing recorded the highest transaction volume and revenue.
- Shoes and Technology were also major revenue contributors.

### 4. Payment Method Analysis
- Cash was the most frequently used payment method.
- Credit Card and Debit Card were also widely used.

## 📈 Power BI Dashboard
The project includes interactive dashboards covering:
- Sales Overview
- Customer & Category Analysis
- Payment & Mall Analysis

Dashboard screenshots are available in the `06_Screenshots` folder.

## 💡 Business Recommendations
- Focus on customer engagement strategies for high-performing age groups.
- Maintain sufficient inventory for popular categories such as Clothing.
- Improve marketing strategies to attract different customer segments.
- Continue supporting multiple payment methods.
- Use customer purchasing patterns to improve product planning and sales strategies.

## 🤖 Machine Learning Models
No machine learning models were developed in this project. The project focuses on **Descriptive Analytics and Exploratory Data Analysis (EDA)**.

## 📁 Project Structure
```text
Customer_Data_Analysis/
│
├── 01_Raw_Data/
├── 02_Cleaned_Data/
├── 03_Python_Notebooks/
│   └── 01_Customer_Data_Analysis.ipynb
├── 04_SQL_Queries/
│   └── Customer_Data_Analysis_Queries.sql
├── 05_PowerBI_Dashboard/
│   └── Customer_Data_Analysis_Dashboard.pbix
├── 06_Screenshots/
├── 07_Reports/
├── 08_Presentation/
└── README.md
```

## 👨‍💻 Author
**Viknesh R**

Aspiring Data Analyst

**Skills:** Python | SQL | Excel | Power BI | Pandas | NumPy | Data Visualization

---

⭐ If you find this project useful, feel free to explore the repository!