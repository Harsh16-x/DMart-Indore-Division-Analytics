"""
Automated ETL, Data Cleaning & KPI Reporting Pipeline
Project: DMart Indore Division Retail Sales & Profitability Analysis
Author: Data Analyst Portfolio (Fresher Project)
"""

import pandas as pd
import numpy as np
import os

RAW_PATH = "../data/dmart_indore_raw_sales.csv"
CLEAN_PATH = "../data/dmart_indore_cleaned_sales.csv"
SUMMARY_OUT = "../data/automated_kpi_summary.csv"

def run_automated_etl():
    print("[1/4] Loading raw DMart Indore Division dataset...")
    df = pd.read_csv(RAW_PATH)
    initial_rows = len(df)

    print("[2/4] Cleaning duplicates & imputing missing values...")
    df.drop_duplicates(subset=["Order_ID"], keep="first", inplace=True)
    df["Payment_Mode"] = df["Payment_Mode"].fillna(df["Payment_Mode"].mode()[0])
    df["Customer_Rating"] = df["Customer_Rating"].fillna(round(df["Customer_Rating"].median(), 1))

    print("[3/4] Feature engineering & data validation...")
    df["Order_Date"] = pd.to_datetime(df["Order_Date"])
    df["Profit_Margin_Pct"] = round((df["Profit_INR"] / df["Sales_INR"]) * 100, 2)
    df = df[df["Sales_INR"] > 0]

    df.to_csv(CLEAN_PATH, index=False)
    print(f"      Cleaned rows saved: {len(df)} (Removed {initial_rows - len(df)} duplicate/invalid records)")

    print("[4/4] Generating automated store & category KPI summary...")
    kpi_summary = df.groupby(["District", "Store_Name", "Category"], as_index=False).agg(
        Total_Orders=("Order_ID", "count"),
        Total_Units=("Quantity", "sum"),
        Total_Sales_INR=("Sales_INR", "sum"),
        Total_Profit_INR=("Profit_INR", "sum"),
        Avg_Rating=("Customer_Rating", "mean")
    )
    kpi_summary["Margin_Pct"] = round((kpi_summary["Total_Profit_INR"] / kpi_summary["Total_Sales_INR"]) * 100, 2)
    kpi_summary.to_csv(SUMMARY_OUT, index=False)
    print("Pipeline completed successfully! Ready for Power BI auto-refresh.")

if __name__ == "__main__":
    run_automated_etl()
