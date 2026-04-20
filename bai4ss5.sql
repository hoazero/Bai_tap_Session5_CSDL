CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100),
    status VARCHAR(20),
    cancel_reason VARCHAR(50),
    total_amount DECIMAL(10,2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Orders (customer_name, status, cancel_reason, total_amount) VALUES
('An', 'FAILED', 'KHACH_HUY', 150000),
('Binh', 'FAILED', 'QUAN_DONG_CUA', 200000),
('Cuong', 'FAILED', 'KHONG_CO_TAI_XE', 180000),
('Dung', 'FAILED', 'BOM_HANG', 220000),
('Hanh', 'FAILED', 'SAI_DIA_CHI', 170000),
('Khanh', 'FAILED', 'KHACH_DOI_Y', 190000),
('Lan', 'SUCCESS', 'KHACH_HUY', 250000),
('Minh', 'FAILED', NULL, 210000),
('Nam', 'PENDING', NULL, 300000),
('Oanh', 'FAILED', 'KHACH_HUY', 120000),
('Phuc', 'FAILED', 'BOM_HANG', 175000),
('Uyen', 'FAILED', 'QUAN_DONG_CUA', 145000);

-- Dùng IN : xem như là 1 tập hợp rồi kiểm tra thuộc tập
SELECT customer_name, status, cancel_reason,total_amount, created_at
FROM Orders
WHERE status = 'FAILED'
AND cancel_reason IN (
    'KHACH_HUY',
    'QUAN_DONG_CUA',
    'KHONG_CO_TAI_XE',
    'BOM_HANG'
);

-- Dùng OR : so sánh riêng lẻ 
SELECT *
FROM Orders
WHERE status = 'FAILED'
AND (
    cancel_reason = 'KHACH_HUY'
    OR cancel_reason = 'QUAN_DONG_CUA'
    OR cancel_reason = 'KHONG_CO_TAI_XE'
    OR cancel_reason = 'BOM_HANG'
);

-- Câu lệnh truy vấn giải pháp 
SELECT *
FROM Orders
WHERE 1 = 0;