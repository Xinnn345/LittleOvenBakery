SELECT
    p.Category,
    COUNT(DISTINCT s.SalesID) AS sales_count,
    SUM(s.Quantity) AS total_quantity_sold,
    ROUND(SUM(s.TotalAmount), 2) AS total_revenue

FROM sales s

JOIN product p
    ON s.ProductID = p.ProductID

GROUP BY p.Category

ORDER BY total_revenue DESC;
