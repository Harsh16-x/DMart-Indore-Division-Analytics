# 🛒 DMart Indore Division — Automated Retail Sales & Profitability Analytics

![DMart Indore Division Dashboard](dashboard/DMart_Indore_SinglePage_Dashboard.png)

## 📌 Project Overview
An end-to-end **Data Analyst Portfolio Project** analyzing retail sales, profitability, customer segments, and store performance across **10 DMart stores in the Indore Division** (Indore, Mhow, Pithampur, Burhanpur, Khargone, and Khandwa) for **FY 2025–26**.

Designed using **DMart's official brand color palette** (`#0B6F3A` Deep Green, `#25A541` Fresh Green, `#FFE589` Warm Yellow, and `#EE4224` Accent Red), this project demonstrates automated data pipelines across **Python, SQL, Excel, and Power BI**.

---

## 🎯 Business Objectives
1. Track division-wide **Revenue (₹97.30 Lakhs)**, **Gross Profit (₹19.55 Lakhs)**, **Order Volume (3,500)**, and **Profit Margin (20.1%)**.
2. Compare store performance across urban Indore and tier-2 industrial towns (Pithampur, Khandwa, Khargone, Burhanpur).
3. Identify high-margin vs. high-volume product categories and festive/weekend demand surges.
4. Automate data cleaning, SQL view generation, and KPI reporting for zero-touch dashboard refreshes.

---

## ⚙️ Automation Architecture
* **Python ETL (`python/automated_etl_pipeline.py`):** Automates deduplication, missing-value imputation, feature engineering, and summary generation.
* **SQL Views & Window Queries (`sql/dmart_indore_analysis.sql`):** Creates automated reporting views (`vw_indore_division_kpis`) and computes Month-over-Month (MoM) growth using `LAG()`.
* **Dynamic Excel Model (`excel/DMart_Indore_Division_Analysis.xlsx`):** Uses live `SUMIFS`, `COUNTIF`, and `AVERAGE` formulas linked to cleaned sales records.
* **Power BI Theme & DAX (`powerbi/`):** Custom JSON brand theme + reusable DAX measures for single-page interactive reporting.

---

## 📂 Repository Folder Structure
```text
DMart_Indore_Division_Analytics/
├── data/
│   ├── dmart_indore_raw_sales.csv          # Raw dataset (with duplicates/nulls for ETL demo)
│   └── dmart_indore_cleaned_sales.csv      # Cleaned dataset ready for BI & SQL
├── python/
│   └── automated_etl_pipeline.py           # One-click automated data cleaning & KPI script
├── sql/
│   └── dmart_indore_analysis.sql           # DDL schema, automated view & business queries
├── excel/
│   └── DMart_Indore_Division_Analysis.xlsx # Formula-driven KPI workbook
├── powerbi/
│   ├── DMart_Official_Theme.json           # Official DMart color theme for Power BI
│   └── PowerBI_DAX_and_Build_Guide.md      # Step-by-step Power BI build & DAX formulas
├── dashboard/
│   ├── DMart_Indore_SinglePage_Dashboard.png # High-res single-page executive dashboard
│   └── dmart_official_logo.png             # Custom DMart brand header logo
├── docs/
│   └── KPI_and_Interview_QA.md             # KPI breakdown + 12 Interview Q&As
├── .gitignore                              # Prevents temporary/cache files on GitHub
└── README.md                               # Complete project documentation
```

---

## 📊 Key Insights & Recommendations
* **Store Dominance:** **DMart Rajendra Nagar** leads division revenue (~20%), followed by **Kanadia Road** and **Nipania**.
* **Volume vs. Margin Strategy:** **Grocery & Staples** drives 42% of revenue, while **Apparel & Footwear** yields the highest profit margin (~31%). Cross-merchandising near grocery aisles can boost overall margin.
* **Digital Payment Adoption:** **UPI** accounts for ~48% of transactions—introducing dedicated UPI express counters on weekends will reduce checkout queues.
* **Festive & Weekend Surge:** Sales peak in **October–November** and on **weekends**, guiding proactive inventory stocking.

---

## 🚀 How to Run This Project
1. **Clone the Repository:**
   ```bash
   git clone https://github.com/<your-username>/DMart-Indore-Division-Analytics.git
   cd DMart-Indore-Division-Analytics
   ```
2. **Run Python Automation Script:**
   ```bash
   cd python
   python automated_etl_pipeline.py
   ```
3. **Run SQL Analysis:** Import `data/dmart_indore_cleaned_sales.csv` into MySQL/PostgreSQL and execute `sql/dmart_indore_analysis.sql`.
4. **Open Excel / Power BI:** Open `excel/DMart_Indore_Division_Analysis.xlsx` or load the cleaned CSV into Power BI Desktop using `powerbi/DMart_Official_Theme.json`.
