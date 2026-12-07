SELECT
    pd.PromotionName,

    pr.Category,

    COUNT(DISTINCT s.SalesID) AS total_sales_count,

    SUM(s.Quantity) AS total_quantity_sold,

    ROUND(SUM(s.TotalAmount), 2) AS total_revenue

FROM sales s

JOIN product pr
    ON s.ProductID = pr.ProductID

LEFT JOIN promotion pd
    ON s.PromotionID = pd.PromotionID

GROUP BY
    pd.PromotionName,
    pr.Category

ORDER BY
    pr.Category,
    total_revenue DESC;
