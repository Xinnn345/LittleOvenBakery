SELECT
    EXTRACT(MONTH FROM s.DatePurchased) AS sales_month,
    d.DayofWeek,
    EXTRACT(ISODOW FROM s.DatePurchased) AS weekday_number,

    COUNT(DISTINCT s.SalesID) AS sales_count,
    SUM(s.Quantity) AS total_quantity_sold,
    ROUND(SUM(s.TotalAmount), 2) AS total_revenue,
    ROUND(AVG(s.TotalAmount), 2) AS average_sales

FROM sales s

JOIN date d
    ON s.DatePurchased = d.DatePurchased

WHERE s.DatePurchased >= '2025-01-01'
  AND s.DatePurchased < '2025-03-01'

GROUP BY
    EXTRACT(MONTH FROM s.DatePurchased),
    d.DayofWeek,
    EXTRACT(ISODOW FROM s.DatePurchased)

ORDER BY
    sales_month,
    total_revenue DESC;
