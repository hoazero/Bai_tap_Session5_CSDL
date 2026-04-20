CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    total_orders INT
);

INSERT INTO Users (customer_name, total_orders) VALUES
('An Nguyen', 800),
('Bao Tran', 1200),
('Dung Pham', 250),
('Khanh Ho', 0),
('Linh Do', 50),
('Minh Phan', 99),
('Ngoc Vu', NULL),
('Oanh Bui', NULL),
('Phuc Dang', 101),
('Quang Ha', 499);

-- Từ khóa chính: CASE WHEN Tạo cột ảo Xep_Hang
-- Không cần lưu trong database tính trực tiếp khi SELECT
-- NULL :Check NULL trướC sau đó mới so sánh điều kiện số cuối cùng ELSE fallback
SELECT 
    customer_name AS Ten_Khach_Hang,
    CASE
        WHEN total_orders IS NULL THEN 'Khách mới'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;