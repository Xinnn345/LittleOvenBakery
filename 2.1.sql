SELECT
    TO_CHAR(s.DatePurchased, 'YYYY-MM') AS sales_month,
    COUNT(DISTINCT s.SalesID) AS total_sales,
    SUM(s.Quantity) AS total_quantity_sold,
    ROUND(SUM(s.TotalAmount), 2) AS total_revenue

FROM sales s

GROUP BY TO_CHAR(s.DatePurchased, 'YYYY-MM')

ORDER BY sales_month;