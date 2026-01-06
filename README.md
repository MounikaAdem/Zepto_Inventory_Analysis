# Zepto_Inventory_Analysis

📦 Zepto Inventory Analysis (SQL Project)
🧠 Project Overview

This project analyzes Zepto’s e-commerce inventory data to uncover stock availability issues, pricing inefficiencies, discount misuse, and revenue leakage.
Using PostgreSQL, the analysis converts raw inventory data into actionable business insights that support inventory optimization and pricing strategy decisions.
#🎯 Business Objectives

Identify out-of-stock and low-stock products

Detect categories requiring urgent replenishment

Analyze pricing and discount effectiveness

Uncover revenue loss due to mispricing

Recommend categories for inventory expansion

📂 Dataset Description

The dataset represents Zepto’s inventory snapshot and includes:

| Column Name            | Description          |
| ---------------------- | -------------------- |
| category               | Product category     |
| name                   | Product name         |
| mrp                    | Maximum Retail Price |
| discountpercent        | Discount applied (%) |
| discountedsellingprice | Final selling price  |
| availablequantity      | Available inventory  |
| outofstock             | Stock status         |
| weightingms            | Product weight       |
| quantity               | Pack quantity        |

🛠️ **Tools & Technologies**

PostgreSQL

SQL (CTEs, CASE, Aggregations, Window Functions)

pgAdmin

Excel (data validation)

🔍** Key Business Questions Answered**

Which products are frequently out of stock?

Which categories have the most products?

Which categories have the highest average selling price?

Does higher discount always mean higher availability?

Which categories need urgent replenishment?

Where is Zepto losing revenue due to mispricing?

Which categories should be prioritized for inventory expansion?

📊 Core Analysis Performed
✅ Data Quality & Validation

Verified NULL values and pricing consistency

Ensured selling price never exceeds MRP

Validated discount calculations

✅ Inventory Risk Analysis

Identified out-of-stock and low-stock products

Measured category-wise stock risk

✅ Pricing & Discount Analysis

Analyzed discount buckets vs availability

Detected over-discounted products

Measured MRP vs selling price gaps

✅ Revenue Leakage Detection

Found products discounted despite being out of stock

Quantified category-level revenue loss

Highlighted misaligned pricing strategies

✅ Strategic Insights

Identified categories for inventory expansion

Highlighted pricing correction opportunities

💡 Key Insights & Findings

High discounts do not always guarantee availability

Several categories suffer from stock-discount misalignment

Certain categories show consistent revenue leakage

High-value categories with stock pressure should be expanded first
