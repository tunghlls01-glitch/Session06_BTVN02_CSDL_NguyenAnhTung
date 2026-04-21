/*
SELECT hotel_id, room_name, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;
Nỗi đau: Trên môi trường MySQL 8.0 (chế độ Strict Mode), câu lệnh này văng lỗi ONLY_FULL_GROUP_BY.
Giải: 
Khi sử dụng GROUP BY, mỗi nhóm chỉ chả về 1 dòng kết quả. Do đó, mọi cột của SELECT là khóa nhóm, kết quả hàm tổng hợp
Việc truy vấn room_name không nằm trong GROUP BY và cũng không được tổng hợp vì 1 khách sạn có nhiều phòng
Điều này dẫn đến việc không thể xác định giá trị duy nhất cho room_name trong mỗi nhóm
gây vi phạm quy tắc của phép gom nhóm và bị từ chối trong chế độ ONLY_FULL_GROUP_BY
*/
-- sửa
SELECT hotel_id, MIN(price_per_night)
FROM Rooms
GROUP BY hotel_id;
