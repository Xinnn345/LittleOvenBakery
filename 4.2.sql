SELECT
    s.CustomerID,
	c.Gender,
	c.MemberStatus,

    COUNT(DISTINCT s.SalesID) AS total_sales_count,

    SUM(s.Quantity) AS total_quantity_purchased,

    ROUND(SUM(s.TotalAmount), 2) AS total_revenue,

    MIN(s.DatePurchased) AS first_purchase_date,

    MAX(s.DatePurchased) AS last_purchase_date

FROM sales s

JOIN customer c
	ON c.CustomerID = s.CustomerID

GROUP BY s.CustomerID, c.Gender, c.MemberStatus

HAVING COUNT(DISTINCT s.SalesID) > 1

ORDER BY total_sales_count DESC;
