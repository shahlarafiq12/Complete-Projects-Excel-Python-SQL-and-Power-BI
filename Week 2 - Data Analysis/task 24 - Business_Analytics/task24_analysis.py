
import pandas as pd
import mysql.connector

# STEP 1: CONNECT TO MYSQL DATABASE

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="pss",
    database="retail_business_analytics"
)

# STEP 2: RETRIEVE CORRECT DATA FROM SQL

query = """
SELECT
    o.order_id,
    o.order_date,
    o.customer_id,
    c.customer_name,
    c.segment,
    o.region,
    o.city,
    p.product_name,
    p.category,
    p.sub_category,
    od.sales,
    od.quantity,
    od.discount,
    od.profit
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_details od
    ON o.order_id = od.order_id
JOIN products p
    ON od.product_id = p.product_id
"""

df = pd.read_sql(query, connection)
connection.close()

print("SQL DATA LOADED SUCCESSFULLY!")
print("Original Dataset Shape:", df.shape)

# STEP 3: DATA CLEANING

df["order_date"] = pd.to_datetime(
    df["order_date"], errors="coerce"
)

numeric_columns = [
    "sales", "quantity", "discount", "profit"
]

for col in numeric_columns:
    df[col] = pd.to_numeric(df[col], errors="coerce")

# Remove duplicate records
df.drop_duplicates(inplace=True)

# Fill missing numeric values
for col in numeric_columns:
    df[col] = df[col].fillna(df[col].median())

# Remove extra spaces from text columns
text_columns = df.select_dtypes(include="object").columns

for col in text_columns:
    df[col] = df[col].str.strip()

# STEP 4: VALIDATE CATEGORIES

print("\n--- CATEGORY VALUES ---")
print(df["category"].value_counts())

# STEP 5: SAVE CLEANED DATASET

df.to_csv(
    "Task_24_Retail_Sales_Cleaned.csv",
    index=False,
    encoding="utf-8-sig"
)

print("\nCLEANED DATASET SAVED SUCCESSFULLY!")

# STEP 6: DATASET INFORMATION

print("\n--- FIRST 5 ROWS ---")
print(df.head())

print("\n--- DATASET INFORMATION ---")
print(df.info())

print("\n--- DATASET SHAPE ---")
print(df.shape)

print("\n--- MISSING VALUES ---")
print(df.isnull().sum())

# STEP 7: BUSINESS KPIs

print("\n--- BUSINESS KPIs ---")

print("Total Sales:", round(df["sales"].sum(), 2))
print("Total Profit:", round(df["profit"].sum(), 2))
print("Total Quantity:", df["quantity"].sum())
print("Total Orders:", df["order_id"].nunique())

# STEP 8: CATEGORY ANALYSIS

print("\n--- CATEGORY ANALYSIS ---")

category_analysis = df.groupby("category")[
    ["sales", "profit"]
].sum()

print(category_analysis.round(2))

# STEP 9: REGION ANALYSIS

print("\n--- REGION ANALYSIS ---")

region_analysis = df.groupby("region")[
    ["sales", "profit"]
].sum()

print(region_analysis.round(2))

# STEP 10: TOP 10 PRODUCTS

print("\n--- TOP 10 PRODUCTS ---")

top_products = (
    df.groupby("product_name")["sales"]
    .sum()
    .sort_values(ascending=False)
    .head(10)
)

print(top_products.round(2))
