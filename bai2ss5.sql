CREATE TABLE Restaurant(
    restaurant_id INT,
    restaurant_name VARCHAR(100),
    district VARCHAR(50),
    rating DECIMAL(2,1),
    created_at DATETIME
);

INSERT INTO Restaurant (restaurant_name, district, rating, created_at) VALUES
('Quán A', 'Quận 1', 4.5, '2024-01-10 10:00:00'),
('Quán B', 'Quận 3', 4.2, '2024-02-15 12:00:00'),
('Quán C', 'Quận 1', 3.9, '2024-03-20 09:30:00'),
('Quán D', 'Quận 3', 4.8, '2025-01-05 18:00:00'),
('Quán E', 'Quận 1', 4.1, '2025-02-10 11:00:00'),
('Quán F', 'Quận 1', 4.9, '2026-04-01 08:00:00'),
('Quán G', 'Quận 1', 4.5, '2026-04-05 12:00:00');

SELECT restaurant_name, created_at 
FROM Restaurants 
LIMIT 5;

-- LIMIT 5 chỉ là lấy ra 5 dòng đầu tiên mà không có order by thì k có ý nghĩa nghiệp vụ
-- vì order by dùng để định nghĩa thứ tự nếu k có thì đang cắt ngẫu nhiên 

SELECT restaurant_name , created_at
FROM Restaurant
ORDER BY created_at DESC
LIMIT 5;