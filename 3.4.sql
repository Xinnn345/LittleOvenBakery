WITH product_sales AS (
    SELECT
        p.ProductID,
        p.ProductName,
        p.Category,
        SUM(s.Quantity) AS total_quantity_sold,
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
    total_quantity_sold,
    ROUND(total_revenue, 2) AS total_revenue,

    DENSE_RANK() OVER (
        PARTITION BY Category
        ORDER BY total_revenue DESC
    ) AS category_revenue_rank

FROM product_sales

ORDER BY Category, category_revenue_rank;
