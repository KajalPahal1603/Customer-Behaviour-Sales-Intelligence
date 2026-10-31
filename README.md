\# Customer Behaviour \& Sales Intelligence



\## Project Overview



An end-to-end retail data analysis project using Python to explore sales performance, customer purchasing behaviour, and customer segmentation.



The project aims to transform retail transaction data into meaningful business insights that can support sales strategy, customer retention, and data-driven decision-making.



\## Tools \& Technologies



\- Python

\- Pandas

\- NumPy

\- Matplotlib

\- Seaborn

\- Jupyter Notebook



\## Project Objectives



\- Clean and prepare retail transaction data for analysis.

\- Analyse monthly sales revenue trends.

\- Identify top-performing products and countries.

\- Understand customer purchase frequency.

\- Calculate Average Order Value (AOV).

\- Identify high-value customers.

\- Segment customers using Recency, Frequency, and Monetary (RFM) analysis.



\## Analysis Performed



\### 1. Data Understanding and Cleaning



Explored dataset structure, checked missing values, reviewed duplicates, and prepared transaction data for analysis.



\### 2. Exploratory Data Analysis (EDA)



Analysed monthly revenue trends, top-selling products by revenue, and country-wise sales performance.



\### 3. Customer Behaviour Analysis



Investigated purchase frequency, average order value, and top customers by revenue.



\### 4. RFM Customer Segmentation



Calculated Recency, Frequency, and Monetary metrics, assigned RFM scores, and grouped customers into business-oriented segments:



\- Champions

\- Loyal Customers

\- New / Promising

\- Potential Loyalists

\- At Risk

\- Hibernating



\### 5. Customer Segment Revenue Analysis



Compared revenue contribution across customer segments to identify opportunities for customer retention and engagement.



\## Project Structure



```text

Customer-Behaviour-Sales-Intelligence/

├── data/

├── notebooks/

│   ├── 01\_Data\_Understanding.ipynb

│   ├── 02\_Data\_Cleaning.ipynb

│   └── 03\_Exploratory\_Data\_Analysis.ipynb

└── README.md

```



\## Business Value



This project demonstrates how retail transaction data can be used to understand sales performance, identify valuable customer groups, and support targeted customer engagement strategies.



\## Future Improvements



\- Document key numerical findings and business recommendations.

\- Develop an interactive sales and customer segmentation dashboard.

\- Explore additional customer retention and purchasing behaviour metrics.

\## Key Business Insights



The analysis identified several important patterns in retail sales and customer behaviour:



1\. \*\*Peak Sales Period:\*\* November 2011 recorded the highest monthly revenue, indicating a strong sales period before December.



2\. \*\*Revenue Concentration by Country:\*\* The United Kingdom contributed \*\*84.61%\*\* of total revenue, showing that the business is highly dependent on its domestic market.



3\. \*\*Top Revenue Item:\*\* DOTCOM POSTAGE generated the highest revenue among the analysed stock-code and description combinations. As this appears to be a postage-related charge, further product-only analysis is recommended.



4\. \*\*Repeat Purchasing Behaviour:\*\* \*\*65.58%\*\* of identifiable customers had more than one recorded invoice, suggesting substantial repeat purchasing activity.



5\. \*\*Average Order Value:\*\* The preliminary AOV was \*\*£534.40\*\* per invoice. This figure requires validation of cancellation and return treatment before being used as a final business KPI.



6\. \*\*Customer Segmentation:\*\* The \*\*Champions\*\* segment contributed \*\*64.59%\*\* of revenue within the RFM analysis population, highlighting the importance of high-value customers.



\## Business Recommendations



\- \*\*Customer Retention:\*\* Prioritise retention initiatives for Champions and Loyal Customers through relevant rewards and personalised engagement.

\- \*\*Re-engagement:\*\* Test targeted campaigns for At Risk customers to encourage repeat purchases.

\- \*\*Market Diversification:\*\* Explore opportunities in international markets to reduce dependence on UK revenue.

\- \*\*Seasonal Planning:\*\* Investigate the November sales peak and use the findings to inform inventory and promotional planning.

\- \*\*Product Performance:\*\* Separate postage and other non-product charges from merchandise revenue to identify genuine top-performing products.



\## Analysis Limitations



\- December 2010 and December 2011 contain partial-month data, affecting monthly comparisons.

\- Transactions with missing CustomerIDs were excluded from customer-level and RFM analysis.

\- RFM segmentation uses custom rule-based scores.

\- Cancellation and return handling requires final validation for some exploratory KPIs.

\- The recommendations are based on observed patterns and should be tested before implementation.

