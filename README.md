# International Debt SQL Analysis

Analyze international debt data using SQL to answer key questions about country-level debt, repayments, and global financial patterns. This repository demonstrates how to use SQL queries to extract insights from a real-world dataset provided by The World Bank.

---

## Table of Contents

- [Introduction](#introduction)
- [Scenario and Problem Statement](#scenario-and-problem-statement)
- [Dataset Description](#dataset-description)
- [Actions and Approach](#actions-and-approach)
- [Screenshots and Examples](#screenshots-and-examples)
- [Technologies Used](#technologies-used)
- [Project Structure](#project-structure)
- [Results and Insights](#results-and-insights)
- [Future Work](#future-work)
- [Acknowledgement](#acknowledgement)
- [Contact Information](#contact-information)

---

## Introduction

This repository contains a SQL-based analysis of international debt data. The project explores debt indicators for developing countries, focusing on total debt, repayments, and country-level comparisons. The analysis is performed using SQL queries on a dataset sourced from The World Bank.

---

## Scenario and Problem Statement

**Scenario:**  
Countries often take on debt to fund infrastructure and development. Understanding the distribution and repayment of this debt is crucial for economic planning and policy-making.

**Problem Statement:**  
Given a dataset of international debt indicators, answer the following:

- How many distinct countries are present in the database?
- Which country has the highest total debt?
- Which country has the lowest principal repayments?

---

## Dataset Description

The dataset (`data/international_debt.csv`) contains the following columns:

| Column         | Description                                                | Data Type |
| -------------- | ---------------------------------------------------------- | --------- |
| country_name   | Name of the country                                        | varchar   |
| country_code   | ISO code representing the country                          | varchar   |
| indicator_name | Description of the debt indicator                          | varchar   |
| indicator_code | Code representing the debt indicator                       | varchar   |
| debt           | Value of the debt indicator for the given country (in USD) | float     |

---

## Actions and Approach

1. **Data Exploration:**  
   Previewed the dataset and understood the schema.

2. **SQL Query Development:**

   - Counted distinct countries.
   - Calculated total debt per country to find the highest.
   - Filtered for principal repayments to find the lowest.

3. **Result Interpretation:**  
   Analyzed query outputs to derive insights.

---

## Screenshots and Examples

### Example Query: Number of Distinct Countries

```sql
SELECT COUNT(DISTINCT country_name) AS total_distinct_countries
FROM public.international_debt;
```

**Result:**

| total_distinct_countries |
| ------------------------ |
| 124                      |

### Example Query: Country with Highest Debt

```sql
SELECT country_name, SUM(debt) AS total_debt
FROM public.international_debt
GROUP BY country_name
ORDER BY total_debt DESC
LIMIT 1;
```

**Result:**

| country_name | total_debt        |
| ------------ | ----------------- |
| China        | 285,793,494,734.2 |

### Example Query: Country with Lowest Principal Repayment

```sql
SELECT country_name, indicator_name, MIN(debt) AS lowest_repayment
FROM public.international_debt
WHERE indicator_code = 'DT.AMT.DLXF.CD'
GROUP BY country_name, indicator_name
ORDER BY lowest_repayment
LIMIT 1;
```

**Result:**

| country_name | indicatory_name                                             | lowest_repayment |
| ------------ | ----------------------------------------------------------- | ---------------- |
| Timor-Leste  | Principal repayments on external debt, long-term (AMT, USD) | 825,000          |

---

## Technologies Used

- **SQL** (PostgreSQL syntax)
- **Jupyter Notebook** (for interactive analysis)
- **CSV** (data storage)
- **Python** (for notebook execution)

---

## Project Structure

**international-debt-sql-analysis/**

- **data/**
  - international_debt.csv
- **images/**
  - image.jpg
- **notebooks/**
  - notebook.ipynb
- **queries/**
  - highest_debt_country.sql
  - lowest_principal_repayment.sql
  - num_distinct_countries.sql
- README.md

---

## Results and Insights

- **124** distinct countries are present in the dataset.
- **China** has the highest total debt among all countries analyzed.
- **Timor-Leste** has the lowest principal repayments on long-term external debt.

---

## Future Work

- Expand analysis to include trends over time.
- Visualize debt indicators using Python or BI tools.
- Integrate additional economic indicators for deeper insights.
- Automate data updates and reporting.

---

## Acknowledgement

- Dataset sourced from [The World Bank](https://databankfiles.worldbank.org/)
- Problem statements and/or datasets in this project were sourced from [DataCamp](https://www.datacamp.com/) real-world projects.

---

## Contact Information

For questions or collaboration opportunities, please contact:

**Reynaldo III Castillo**

- **Email:** reynaldoiii.castillo@gmail.com
- **LinkedIn:** [linked.com/reynaldo-iii-castillo](https://www.linkedin.com/in/reynaldo-iii-castillo-975120303)

---
