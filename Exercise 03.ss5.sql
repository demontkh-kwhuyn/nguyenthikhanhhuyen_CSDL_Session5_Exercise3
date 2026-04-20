/*
 Thiết kế I/O & Luồng xử lý (Backend Logic)
Để tránh "bẫy dữ liệu" khi Admin nhập sai cấu hình, tầng Backend cần thực hiện kiểm tra trước khi gửi truy vấn xuống Database.
Dữ liệu đầu vào (Input):
min_trust_score: Điểm tín nhiệm tối thiểu (lấy từ cấu hình hệ thống).
restaurant_location: Tọa độ quán ăn (để tính distance_km).
Logic kiểm tra và chặn lỗi (Validation):
IF min_trust_score < 0:
Gán mặc định min_trust_score = 0 (để đảm bảo không gây lỗi logic lọc).
Hoặc Trả về thông báo lỗi "Cấu hình điểm tín nhiệm không hợp lệ" và yêu cầu Admin kiểm tra lại.
IF min_trust_score > 100:
Gán mặc định min_trust_score = 100 (để tránh việc không tìm thấy bất kỳ tài xế nào).
ELSE: Tiếp tục thực hiện gọi câu lệnh SQL với tham số đã được làm sạch.

*/

SELECT driver_id, driver_name, status, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE' 
  AND trust_score >= 80 -- tham số truyền vào 80
ORDER BY 
    distance_km ASC,     -- Ai gần quán nhất xếp đầu
    trust_score DESC;    -- Nếu cùng khoảng cách, ai điểm cao hơn xếp trên
