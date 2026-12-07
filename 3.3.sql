WITH product_revenue AS (

    SELECT
        p.ProductID,
        p.ProductName,
        p.Category,
        SUM(s.TotalAmount) AS total_revenue
    FROM sales s
    JOIN product p
        ON s.ProductID = p.ProductID
    GROUP BY
        p.ProductID,
        p.ProductName,
        p.Category
)

SELECT
    ProductID,
    ProductName,
    Category,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        total_revenue * 100.0 /
        NULLIF(SUM(total_revenue) OVER (), 0),
        2
    ) AS revenue_percentage

FROM product_revenue
ORDER BY total_revenue DESC;
