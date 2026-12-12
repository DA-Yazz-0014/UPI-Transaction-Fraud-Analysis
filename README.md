
# UPI Transaction Analysis Using SQL, Python & Power BI

**Career247 Data Analytics with GenAI — Capstone Project**

An end-to-end data analytics project focused on analyzing UPI transaction performance, identifying fraud patterns, investigating operational bottlenecks, and generating business insights using SQL, Python, Excel, and Power BI.

---

## 📌 Project Overview

This project analyzes **100,000 UPI transaction records** across **7 interconnected relational tables**. It combines database management, exploratory data analysis, statistical testing, and interactive dashboards to understand transaction performance and fraud-related risks.

## 🎯 Business Objectives

- Analyze transaction volume, value, success, and failure rates.
- Identify fraud patterns across regions, merchants, and device types.
- Investigate major transaction failure reasons.
- Analyze customer, merchant, and transaction behavior.
- Perform statistical analysis to evaluate relationships in the data.
- Develop interactive dashboards to support business decision-making.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Excel | Data validation and quality checks |
| MySQL Workbench | Database design, data ingestion, and SQL analysis |
| Python | Data preprocessing, EDA, and statistical analysis |
| Pandas & NumPy | Data manipulation and numerical analysis |
| Matplotlib & Seaborn | Data visualization |
| SciPy | Statistical hypothesis testing |
| Power BI | Interactive dashboards and business reporting |
| Jupyter Notebook | Python analysis environment |

## 📂 Dataset Overview

- 100,000 UPI transaction records
- 7 relational tables
- Customer and account information
- Merchant and device information
- Transaction history
- Fraud alert history
- Customer feedback data

## 🔄 Project Workflow

1. **Business Understanding:** Defined business questions, KPIs, and analytical hypotheses.
2. **Data Validation:** Checked primary keys, foreign keys, missing values, and data consistency.
3. **SQL Analysis:** Designed a relational database and performed business-focused SQL analysis.
4. **Python Analysis:** Conducted exploratory data analysis, correlation analysis, and Chi-Square testing.
5. **Power BI Dashboards:** Developed executive and fraud/operations dashboards.
6. **Business Recommendations:** Translated analytical findings into actionable recommendations.

## 📊 Key Business Findings

| Metric | Result |
|---|---:|
| Total Transactions | 100,000 |
| Successful Transactions | 92,140 |
| Transaction Success Rate | 92.14% |
| Failed Transactions | 5,870 |
| Transaction Failure Rate | 5.87% |
| Fraud Transactions | 2,000 |
| Fraud Rate | 2.00% |
| Fraud Amount | ₹84,713 |

### Statistical Analysis

- **Correlation Analysis:** The correlation coefficient between customer risk score and fraud occurrence was approximately **-0.0016**, indicating negligible linear correlation.
- **Chi-Square Test:** The test between transaction status and device type produced a **p-value of 0.4306**. The null hypothesis was not rejected at the 0.05 significance level.

## 📈 Power BI Dashboards

### 1. Executive Dashboard

Provides an overview of transaction performance, success rate, transaction trends, channel distribution, and fraud indicators.
![Executive Dashboard](Project_Screenshots/01_Executive_Dashboard_View.png)

### 2. Operations & Fraud Analysis Dashboard

Highlights fraud alerts, transaction failure reasons, high-risk merchant categories, and regional fraud distribution.
![Fraud Analysis Dashboard](Project_Screenshots/02_Fraud_Analysis_Dashboard.png)

## 📁 Repository Structure

```text
UPI-Transaction-Fraud-Analysis/
│
├── README.md
│
├── SQL/
│   ├── 01_DDL_Validation.sql
│   └── 02_Business_Analysis.sql
│
├── Python/
│   ├── README.md
│   └── UPI_Transaction_Python_Analysis.ipynb
│
├── Excel/
│   ├── README.md
│   └── Excel_Validation.xlsx
│
├── PowerBI/
│   ├── README.md
│   └── UPI Transaction Analysis - Power BI.pbix
│
├── Project_Screenshots/
│   ├── 01_Executive View.png
│   ├── 02_Fraud Analysis Dashboard.png
│   ├── 03_Monthly_Transaction_Trend.png
│   ├── 04_Monthly_Fraud_Trend_Analysis.png
│   ├── 05_Regional_Fraud_Analysis.png
│   ├── 06_Merchants_Fraud_Ratio.png
│   ├── 07_Transaction_Failure_Analysis.png
│   └── 08_Chi-Square_Transaction_Status_Device_Type.png
│
└── Reports/
    ├── README.md
    ├── Strategic_Insights_Recommendations_Report.pdf
    ├── UPI_Transaction_Analysis_Report.pdf
    └── UPI Transaction Analysis PPT.pptx
```

## 💡 Business Recommendations

- **Strengthen Fraud Monitoring:** Prioritize fraud prevention across higher-risk merchant categories and regions.
- **Improve Customer Awareness:** Educate users regarding secure UPI practices and correct PIN usage.
- **Enhance System Reliability:** Work on reducing network-related transaction failures.
- **Implement Device-Based Risk Controls:** Introduce proactive device monitoring to identify suspicious activities.
- **Monitor Business Performance:** Use interactive dashboards for continuous performance monitoring.

## 📦 Project Deliverables

- SQL database design and business analysis scripts.
- Python Jupyter Notebook containing EDA and statistical analysis.
- Excel data validation workbook.
- Interactive Power BI dashboards.
- Project screenshots.
- Detailed project report.
- Strategic insights and recommendations report.
- Project presentation.

## 👨‍💻 Author

**Yazdan Reyaz**

Data Analytics | SQL | Python | Excel | Power BI

**Programme:** Data Analytics with GenAI

**Training Institute:** Career247

---

*This project was completed as part of the Career247 Data Analytics with GenAI capstone programme.*
