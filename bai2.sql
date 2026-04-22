-- Derived Table (bảng dẫn xuất) là kết quả tạm thời của một subquery đặt trong mệnh đề FROM, được SQL coi như một bảng ảo trong phạm vi của câu lệnh hiện tại.
-- Chuẩn SQL bắt buộc alias trong FROM vì:
-- FROM = nơi định nghĩa nguồn dữ liệu
-- Derived table = một bảng mới
-- Mọi bảng phải có tên
-- Không có alias nguồn dữ liệu vô danh không thể tham chiếu  không thể tối ưu  

SELECT SUM(total_spent)
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;