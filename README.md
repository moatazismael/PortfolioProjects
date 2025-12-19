
---

## 🧰 Tools & Technologies

- **SQL Server / T-SQL**  
- **Window Functions** (`SUM() OVER (PARTITION BY ...)`)  
- **CTE (Common Table Expressions)**  
- Data cleaning and transformation using SQL queries  

---

## 📝 Key Analysis

- Cleaned COVID-19 dataset to handle missing continents and convert columns to proper datatypes.
- Calculated total cases and deaths using **window functions**.
- Calculated **death percentage** and **infection percentage** for countries.
- Joined vaccination data to calculate **daily and total vaccinations** per country.
- Used CTEs to structure queries for easier analysis.
- Analysis includes:
  - Total cases vs deaths globally and per country
  - Death likelihood in Egypt
  - Countries with highest infection rates
  - Continent-wise aggregation
  - Vaccination progress percentage

---

## 🔑 Key SQL Concepts Used

- `PARTITION BY` (for running totals per country)
- `JOIN` (merging deaths and vaccinations data)
- `CTE` (Common Table Expressions)
- `CAST` & `CONVERT` (data type conversions)
- Handling nulls with `ISNULL` or `NULLIF`
- Aggregations (`SUM`, `MAX`) and ordering

---

## 📊 Learning Outcomes

- Practice with **real-world COVID-19 datasets**.
- Strengthened SQL skills for **data cleaning, transformation, and analysis**.
- Learned to use **window functions** and **CTEs** effectively.
- Prepared data insights that can be visualized in Power BI or Python.

---

## 💾 How to Run

1. Open your SQL Server / database tool.
2. Run `CovidDeaths.sql` and `CovidVaccinations.sql` to load datasets.
3. Execute the queries in the scripts to reproduce analysis.
4. Optionally, export query results for visualization.

---

## 📂 Author

**Moatazbellah Emad Ismael**  
Data Analyst | SQL Enthusiast | Portfolio Projects  

[GitHub](https://github.com/moatazismael) | [LinkedIn](www.linkedin.com/in/moataz-ismael)
