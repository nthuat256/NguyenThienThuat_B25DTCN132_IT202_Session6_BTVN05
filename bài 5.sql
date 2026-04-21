-- 1. Lấy toàn bộ phòng từ bảng Rooms
-- 2. LEFT JOIN sang Bookings theo room_id
-- 3. Nếu phòng chưa từng được đặt  không có bản ghi match
--    các cột từ Bookings sẽ là NULL
-- 4. Lọc những dòng có b.room_id IS NULL chính là "phòng chết"
SELECT 
r.room_id,
r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
ON r.room_id = b.room_id
WHERE b.room_id IS NULL;