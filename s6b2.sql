-- PHÂN TÍCH 
-- Vấn đề cốt lõi: Khi đã GROUP BY hotel_id, mỗi nhóm sẽ có nhiều dòng (nhiều room). MIN(price_per_night) thì hợp lệ (hàm tổng hợp).
-- Nhưng room_name không nằm trong GROUP BY và cũng không được aggregate.

SELECT hotel_id, MIN(price_per_night) AS min_price
FROM rooms
GROUP BY hotel_id;