-- 1. Ý tưởng luồng xử lý:
-- Gom nhóm theo user_id
-- Trong mỗi nhóm:
-- COUNT(*) → tổng số booking
-- SUM(CASE WHEN status = 'CANCELLED' THEN 1 ELSE 0 END) => chỉ đếm booking bị hủy
-- Dùng HAVING để lọc theo điều kiện nghiệp vụ
-- 2. Cốt lõi kỹ thuật 
-- CASE WHEN biến mỗi dòng thành:
-- 1 => nếu là CANCELLED
-- 0 => nếu không phải
-- =>SUM() sẽ chỉ cộng những dòng thỏa điều kiện

SELECT user_id, COUNT(*) AS total_bookings, SUM(IF(status = 'CANCELLED', 1, 0)) AS cancelled_bookings
FROM bookings
GROUP BY user_id
HAVING total_bookings >= 10 AND cancelled_bookings > 5;