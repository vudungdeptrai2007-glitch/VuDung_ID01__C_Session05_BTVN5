
-- Sử dụng CASE WHEN trong SQL
-- Rẽ nhánh logic như if/else
-- Tạo cột ảo (Xep_Hang) ngay trong câu lệnh SELECT
-- Xử lý ngoại lệ (NULL)
-- Vấn đề total_orders = NULL → không so sánh được (>, <)


SELECT 
    full_name AS Ten_Khach_Hang,
    CASE 
        WHEN COALESCE(total_orders, 0) > 500 THEN 'Kim Cương'
        WHEN COALESCE(total_orders, 0) >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;