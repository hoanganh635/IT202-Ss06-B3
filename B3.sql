SELECT user_id
FROM orders
GROUP BY user_id
HAVING 
    COUNT(*) >= 10
    AND SUM(statuss = 'CANCELLED') > 5;
    
-- Trong MySQL:

-- statuss = 'CANCELLED' → trả về:
-- TRUE → 1
-- FALSE → 0

-- nên : SUM(status = 'CANCELLED') 
-- = tổng số lần điều kiện đúng
-- = số đơn bị hủy 
