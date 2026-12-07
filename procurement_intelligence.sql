SELECT
    DATE_FORMAT(po_date, '%Y-%m') AS purchase_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(po_amount), 2) AS monthly_purchase_value
FROM purchase_orders
GROUP BY DATE_FORMAT(po_date, '%Y-%m')
ORDER BY purchase_month;