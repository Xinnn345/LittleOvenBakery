SELECT
    COUNT(DISTINCT SalesID) AS sales_count,

    COUNT(DISTINCT CustomerID) AS customers_count,

    SUM(Quantity) AS total_quantity_sold,

    ROUND(SUM(TotalAmount), 2) AS total_revenue,

    ROUND(
        SUM(TotalAmount) /
        NULLIF(COUNT(DISTINCT SalesID), 0),
        2
    ) AS average_sales_value

FROM sales;
