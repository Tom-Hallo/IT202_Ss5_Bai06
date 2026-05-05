SELECT total_amounts , 
	CASE
		WHEN total_amount > 4000000 THEN 'Dangerous'
        ELSE 'Normal'
	END AS "Alert_Level"
    ,status
FROM Orders
WHERE total_amounts BETWEEN 2000000 AND 5000000 AND status != 'CANCELLED' AND (note LIKE '%gấp%' OR user_id IS NULL)
ORDER BY total_amounts DESC
LIMIT 20 OFFSET 40;

-- Lý do không nên sử dụng OR cho yêu cầu số 3 là chỉ cần thỏa mãn 1 trong 2 điều kiện là nó sẽ xuất hiện liền (Ví dụ đơn hàng 3000000 nhưng lại cancelled vẫn thỏa mãn 1 trong 2 --> hiện lên bảng)
-- Về phần backend chỉ dùng if(page <= 0) page = 1; ( cho mặc định trang là 1)