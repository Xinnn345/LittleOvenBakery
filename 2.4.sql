WITH daily_sales AS (
    SELECT
        DatePurchased,
        SUM(TotalAmount) AS daily_revenue
    FROM sales
    GROUP BY DatePurchased
)

SELECT
    DatePurchased,
    ROUND(daily_revenue, 2) AS daily_revenue,
    ROUND(
        LAG(daily_revenue) OVER (
            ORDER BY DatePurchased
        ),
        2
    ) AS previous_day_revenue,
    ROUND(
        daily_revenue -
        LAG(daily_revenue) OVER (
            ORDER BY DatePurchased
        ),
        2
    ) AS revenue_difference

FROM daily_sales

ORDER BY DatePurchased;
