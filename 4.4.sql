WITH customer_rfm AS (

    SELECT
        CustomerID,

        MAX(DatePurchased) AS last_purchase_date,

        COUNT(DISTINCT SalesID) AS frequency,

        SUM(TotalAmount) AS monetary

    FROM sales

    GROUP BY CustomerID

),

rfm_scores AS (

    SELECT
        CustomerID,

        (SELECT MAX(DatePurchased) FROM sales)
            - last_purchase_date AS recency_days,

        frequency,

        monetary

    FROM customer_rfm

),

rfm_segments AS (

    SELECT
        CustomerID,
        recency_days,
        frequency,
        monetary,

        NTILE(4) OVER (
            ORDER BY recency_days DESC
        ) AS recency_score,

        NTILE(4) OVER (
            ORDER BY frequency ASC
        ) AS frequency_score,

        NTILE(4) OVER (
            ORDER BY monetary ASC
        ) AS monetary_score

    FROM rfm_scores

)

SELECT
    CustomerID,
    recency_days,
    frequency,
    ROUND(monetary, 2) AS monetary,

    recency_score,
    frequency_score,
    monetary_score,

    CASE
        WHEN recency_score >= 3
             AND frequency_score >= 3
             AND monetary_score >= 3
            THEN 'High Value Customers'

        WHEN recency_score >= 3
             AND frequency_score >= 3
            THEN 'Loyal Customers'

        WHEN recency_score <= 2
             AND frequency_score >= 3
            THEN 'At Risk Customers'

        ELSE 'Other Customers'
    END AS customer_segment

FROM rfm_segments

ORDER BY monetary DESC;
