SELECT
    COALESCE(
        p.PromotionName,
        'No Promotion Recorded'
    ) AS promotion_name,

    COALESCE(
        p.DiscountPercent,
        0
    ) AS discount_percent,

    COUNT(DISTINCT s.SalesID) AS total_sales_count,

    SUM(s.Quantity) AS total_quantity_sold,

    ROUND(SUM(s.TotalAmount), 2) AS total_revenue

FROM sales s

LEFT JOIN promotion p
    ON s.PromotionID = p.PromotionID

GROUP BY
    p.PromotionName,
    p.DiscountPercent

ORDER BY total_revenue DESC;
