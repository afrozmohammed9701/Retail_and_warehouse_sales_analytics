# Retail and Warehouse Sales Analytics Using Databricks

MADSC102 – Unlocking the Power of Big Data | Individual final assessment

## Project overview

This project uses Databricks Free Edition, PySpark, SQL and an interactive dashboard to explore retail and warehouse sales volumes by product category and month.

## Dataset

Source: Kaggle CSV, `Retail and wherehouse Sale.csv`. The exact Kaggle dataset page should be added here after confirming the original download link.

The dataset contains 30,000 original records and nine columns: year, month, supplier, item code, item description, item type, retail sales, retail transfers and warehouse sales. It covers January, March, July and September 2020 only.

## Data pipeline

CSV file → Unity Catalog volume → PySpark DataFrame → cleaned managed Delta table → PySpark exploration and SQL analysis → dashboard.

- Catalog: `superstore`
- Schema: `retail`
- Volume: `sales_volume`
- Table: `superstore.retail.retail_sales`

## Reproduction instructions

1. Create the catalog, schema and managed volume named above in Databricks (or adjust paths to match your workspace).
2. Obtain the original Kaggle CSV and upload it to `/Volumes/superstore/retail/sales_volume/Retail and wherehouse Sale.csv`.
3. Import and run `01_data_ingestion_and_cleaning.ipynb` in sequence using Python compute. The notebook overwrites the named output table when run.
4. Import and run `02_Pyspark_analysis.ipynb` to explore the cleaned table (the exported notebook filename may differ in capitalization).
5. Run both SQL files using a SQL warehouse.
6. Import the exported dashboard configuration and reconnect its dataset/warehouse as required. The dashboard screenshot illustrates the published result.

## Data cleaning and validation

- Configured the CSV escape character to handle embedded quotation marks correctly.
- Standardised column names to lowercase with underscores.
- Ensured retail sales values use a double data type.
- Replaced missing supplier names with `Unknown`.
- Removed one record with missing retail sales and applied duplicate removal.
- Retained negative sales values rather than assuming they were errors.

| Validation | Result |
|---|---:|
| Original records | 30,000 |
| Cleaned records | 29,999 |
| Missing supplier names after cleaning | 0 |
| Missing retail sales after cleaning | 0 |
| Distinct product codes | 15,667 |
| Distinct supplier labels (including placeholders) | 291 |
| Product categories | 8 |

## SQL analysis and findings

### Sales by product category

| Category | Retail sales | Warehouse sales |
|---|---:|---:|
| LIQUOR | 81,742.85 | 8,796.90 |
| WINE | 59,688.84 | 119,459.93 |
| BEER | 59,538.76 | 697,279.68 |
| NON-ALCOHOL | 6,824.62 | 2,438.42 |
| STR_SUPPLIES | 345.60 | 0 |
| REF | 46.27 | -1,329 |
| KEGS | 0 | 8,400 |
| DUNNAGE | 0 | -12,115 |

Liquor leads retail sales volume, while beer leads warehouse sales volume. Negative warehouse totals may reflect returns or adjustments, but the dataset does not establish their cause.

### Monthly sales

| Month (2020) | Retail sales | Warehouse sales |
|---|---:|---:|
| January | 74,318.77 | 284,114.72 |
| March | 34,523.90 | 113,305.22 |
| July | 94,538.96 | 418,094.42 |
| September | 4,805.31 | 7,416.57 |

July has the highest observed sales volumes. Warehouse sales exceed retail sales in each available month.

## Dashboard

The published Databricks dashboard includes two bar charts (retail sales by product category and monthly warehouse sales) and two global filters (product category and month). The screenshot provides a static view for reviewers without workspace access.

## Limitations

The four available months have unequal record coverage. These totals cannot establish full-year trends, seasonality or overall business performance for missing months. Sales values are volumes, not monetary revenue or profit. The project does not include automation or machine learning.
