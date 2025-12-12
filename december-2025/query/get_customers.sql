SELECT DISTINCT customer_id
FROM ksk_pay_later_transactions
WHERE vendor_id = '5ed13854c703830b3df5502a'
    AND customer_id IN ({customer_ids})
