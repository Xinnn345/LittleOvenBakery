SELECT
    CASE
        WHEN PromotionID IS NOT NULL
            THEN 'Promotional Sales'
        ELSE 'Non-Promotional Sales'
    END AS sales_type,

    COUNT(DISTINCT SalesID) AS total_sales_count,

    SUM(Quantity) AS total_quantity_sold,

    ROUND(SUM(TotalAmount), 2) AS total_revenue,

    ROUND(AVG(TotalAmount), 2) AS average_sales

FROM sales

GROUP BY
    CASE
        WHEN PromotionID IS NOT NULL
            THEN 'Promotional Sales'
        ELSE 'Non-Promotional Sales'
    END

ORDER BY total_revenue DESC;
