# Power BI Setup & Automated DAX Measures Guide (DMart Indore Division)

## 1. How to Apply Official DMart Colors in Power BI Desktop
1. Open **Power BI Desktop** -> Go to **View** tab -> **Themes** dropdown -> **Browse for themes**.
2. Select `powerbi/DMart_Official_Theme.json` from this folder.
3. Insert `dashboard/dmart_official_logo.png` in the top-left header banner (`#0B6F3A` Dark Green background).

## 2. Core DAX Measures (Copy-Paste into Power BI)
```dax
Total Revenue = SUM(dmart_indore_cleaned_sales[Sales_INR])

Total Gross Profit = SUM(dmart_indore_cleaned_sales[Profit_INR])

Profit Margin % = DIVIDE([Total Gross Profit], [Total Revenue], 0)

Total Orders = DISTINCTCOUNT(dmart_indore_cleaned_sales[Order_ID])

Avg Basket Value = DIVIDE([Total Revenue], [Total Orders], 0)

Avg Customer Rating = AVERAGE(dmart_indore_cleaned_sales[Customer_Rating])

Weekend Sales Share % = 
DIVIDE(
    CALCULATE([Total Revenue], dmart_indore_cleaned_sales[Day_Type] = "Weekend"),
    [Total Revenue],
    0
)
```

## 3. Single-Page Dashboard Visual Mapping
- **Top Row:** 5 KPI Cards (Total Revenue, Gross Profit, Total Orders, Avg Basket Value, Avg Rating) + District/Quarter Slicers.
- **Middle Left:** Horizontal Bar Chart (`Store_Name` vs `Total Revenue`).
- **Middle Center:** Filled/Bubble Map (`Latitude`, `Longitude`, `District`, Bubble Size = `Total Revenue`).
- **Middle Right:** Donut/Pie Chart (`Category` vs `Total Revenue`).
- **Bottom Left:** Area/Line Chart (`Month_Name` vs `Total Revenue` & `Total Gross Profit`).
- **Bottom Right:** Clustered Column Chart (`Payment_Mode` vs `Total Revenue`).
