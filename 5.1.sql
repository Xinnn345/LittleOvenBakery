WITH product_performance AS (
    SELECT
        p.ProductID,
        p.ProductName,
        p.Category,
        p.Price,
        SUM(s.Quantity) AS total_quantity_sold,
        ROUND(SUM(s.TotalAmount), 2) AS total_revenue
    FROM sales s
    JOIN product p
        ON s.ProductID = p.ProductID
    WHERE p.Category IN ('Desserts', 'Beverage')
    GROUP BY
        p.ProductID,
        p.ProductName,
        p.Category,
        p.Price
),
ranked_products AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY Category
            ORDER BY total_quantity_sold DESC,
                     total_revenue DESC
        ) AS product_rank
    FROM product_performance
),
top_desserts AS (
    SELECT *
    FROM ranked_products
    WHERE Category = 'Desserts'
      AND product_rank <= 3
),
top_beverages AS (
    SELECT *
    FROM ranked_products
    WHERE Category = 'Beverage'
      AND product_rank <= 3
)
SELECT
    d.ProductName AS dessert,
    b.ProductName AS beverage,
    d.total_quantity_sold AS dessert_quantity,
    b.total_quantity_sold AS beverage_quantity,
    ROUND(d.Price + b.Price, 2) AS original_bundle_price,
    ROUND((d.Price + b.Price) * 0.90, 2)
        AS hypothetical_10_percent_bundle_price
FROM top_desserts d
CROSS JOIN top_beverages b
ORDER BY
    original_bundle_price DESC;