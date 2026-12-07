SELECT
    year,
    month,
    ROUND(SUM(retail_sales), 2) AS total_retail_sales,
    ROUND(SUM(warehouse_sales), 2) AS total_warehouse_sales
FROM superstore.retail.retail_sales
GROUP BY year, month
ORDER BY year, month;
