# DMart Indore Division Analytics — KPI Summary & Interview Q&A Guide

## 1. Project KPIs & Actual Numbers (From Dataset)
* **Total Revenue:** ₹9,730,281.95 (₹97.30 Lakhs) across 3,500 orders.
* **Total Gross Profit:** ₹1,954,932.11 (₹19.55 Lakhs) with an average blended profit margin of **20.09%**.
* **Average Basket Value (AOV):** ₹2,780.08 per order.
* **Top Performing Store:** **DMart Rajendra Nagar (Indore)** contributes ~20% of total division revenue, followed by **DMart Kanadia Road** and **DMart Nipania**.
* **Top Revenue Category:** **Grocery & Staples** leads overall volume (~42% share), while **Apparel & Footwear** yields the highest profit margin (~31%).
* **Dominant Payment Mode:** **UPI** accounts for ~48% of transactions, confirming strong digital payment adoption across Indore Division.

---

## 2. Top 12 Data Analyst Interview Questions & Answers (Based on This Project)

### Q1. Tell me about your DMart Indore Division Data Analytics project.
**Answer:** I built an end-to-end automated retail analytics project analyzing 3,500+ transactions across 10 DMart stores in the Indore Division (Indore, Dhar/Pithampur, Burhanpur, Khargone, and Khandwa). I used **Python** to automate data cleaning, **SQL** to create reporting views and calculate Month-over-Month growth, **Excel** for dynamic `SUMIFS` validation, and **Power BI** to design an executive single-page dashboard using DMart's official green-and-yellow brand palette.

### Q2. What automation features did you implement in this project?
**Answer:** I implemented three layers of automation:
1. **Python ETL Script (`automated_etl_pipeline.py`):** Automatically removes duplicate Order IDs, imputes missing payment modes and ratings, recalculates profit margins, and exports clean CSVs in one click.
2. **SQL Reporting View (`vw_indore_division_kpis`):** Pre-aggregates store, category, and monthly KPIs so Power BI refreshes cleanly without heavy transformations.
3. **Excel Dynamic Formulas:** Used `SUMIFS`, `COUNTIF`, and `AVERAGE` formulas so updating the raw data sheet automatically updates all KPIs.

### Q3. Why did you choose DMart's official green and yellow colors for the dashboard?
**Answer:** In business intelligence, aligning dashboards with corporate brand identity improves stakeholder trust and readability. I used DMart's signature deep green (`#0B6F3A`) for primary headers and top-performing bars, fresh green (`#25A541`) for secondary trends, and warm yellow/orange-red accents (`#FFE589` / `#EE4224`) to highlight alerts, profit lines, and geo-map bubbles.

### Q4. Which store in Indore Division generates the highest revenue, and why?
**Answer:** **DMart Rajendra Nagar (Indore)** generates the highest revenue (~20% share) due to dense residential catchment, higher bulk family purchases, and early establishment in Indore, followed by Kanadia Road and Nipania.

### Q5. Which product category has the highest sales vs. highest profit margin?
**Answer:** **Grocery & Staples** drives the highest revenue (~42% share) because it brings repeat weekly footfall, whereas **Apparel & Footwear** and **Home Utilities** deliver the highest gross profit margins (25%–38%). This reflects DMart's classic EDLC/EDLP (Everyday Low Cost / Everyday Low Price) retail model.

### Q6. How did you handle missing values and duplicate records during data cleaning?
**Answer:** In Python (`Pandas`), I used `drop_duplicates(subset=['Order_ID'])` to eliminate duplicate billing entries. For missing categorical values (`Payment_Mode`), I imputed the mode (`UPI`), and for numerical ratings (`Customer_Rating`), I used the median (`4.3`) so outliers wouldn't skew store performance.

### Q7. How do you calculate Month-over-Month (MoM) sales growth in SQL?
**Answer:** I used a Common Table Expression (CTE) combined with the `LAG()` window function ordered by `Month_Num` to compare each month's revenue against the previous month, avoiding division-by-zero errors with `NULLIF()`.

### Q8. What business insights did you uncover from the Monthly Trend & Day-Type analysis?
**Answer:** Sales peak sharply during **October–November** (festive season) and on **weekends** (Saturday–Sunday), where Average Basket Value is significantly higher than weekdays. Management can optimize billing counter staffing and inventory replenishment ahead of weekends and festive months.

### Q9. Why did you include a Geo-Map visual for Indore Division?
**Answer:** Indore Division spans both urban hubs (Indore city) and industrial/tier-2 towns (Pithampur, Mhow, Khandwa, Khargone, Burhanpur). A geo-bubble map immediately highlights regional revenue concentration and helps leadership identify expansion opportunities in growing industrial belts like Pithampur.

### Q10. What is the difference between a Calculated Column and a DAX Measure in Power BI?
**Answer:** A Calculated Column is computed row-by-row during data refresh and consumes RAM (e.g., `Profit_Margin_Pct`), whereas a DAX Measure (e.g., `DIVIDE([Total Gross Profit], [Total Revenue])`) is evaluated dynamically on the fly based on user slicer selections without increasing file size.

### Q11. What business recommendations would you give to DMart's Indore Regional Manager?
**Answer:**
1. **Cross-Merchandising:** Place high-margin Home & Kitchen items near high-footfall Grocery aisles to lift overall basket margin.
2. **Fast-Track UPI Lanes:** Since UPI accounts for ~48% of checkouts, dedicated express UPI self-checkout counters on weekends can reduce queue wait times.
3. **Pithampur Inventory Expansion:** Increase bulk-pack stock at DMart Pithampur and Mhow to serve industrial worker households.

### Q12. How did you structure this project for GitHub so recruiters can easily review it?
**Answer:** I organized the repository into clean modular folders (`data/`, `python/`, `sql/`, `excel/`, `powerbi/`, `dashboard/`, `docs/`), included a `.gitignore` file to prevent temporary clutter, embedded the high-resolution dashboard PNG directly in `README.md`, and documented step-by-step setup instructions.
