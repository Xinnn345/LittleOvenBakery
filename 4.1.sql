SELECT
    CASE
        WHEN c.MemberStatus IS NULL
            THEN 'Unspecified'
        WHEN LOWER(TRIM(c.MemberStatus)) = 'none'
            THEN 'None'
        ELSE c.MemberStatus
    END AS membership_group,

    COUNT(DISTINCT c.CustomerID) AS customers_count,

    COUNT(DISTINCT s.SalesID) AS total_sales_count,

    ROUND(SUM(s.TotalAmount), 2) AS total_revenue,

    ROUND(
        SUM(s.TotalAmount) /
        NULLIF(COUNT(DISTINCT s.SalesID), 0),
        2
    ) AS average_sales

FROM customer c

LEFT JOIN sales s
    ON c.CustomerID = s.CustomerID

GROUP BY membership_group

ORDER BY total_revenue DESC NULLS LAST;
