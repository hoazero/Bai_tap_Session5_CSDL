CREATE DATABASE SS5;
USE SS5;

CREATE TABLE Restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(100),
    address VARCHAR(255),
    district VARCHAR(50),
    rating DECIMAL(2,1)
);

INSERT INTO Restaurants (restaurant_name, address, district, rating) 
VALUES
	('Nhà hàng A', '123 Lê Lợi', 'Quận 1', 4.5),
	('Nhà hàng B', '45 Nguyễn Huệ', 'Quận 1', 3.0),
	('Nhà hàng C', '78 Đồng Khởi', 'Quận 1', 2.5),
	('Nhà hàng D', '12 Võ Văn Tần', 'Quận 3', 4.7),
	('Nhà hàng E', '90 Cách Mạng Tháng 8', 'Quận 3', 3.8),
	('Nhà hàng F', '10 Quang Trung', 'Gò Vấp', 4.2);

SELECT restaurant_name, district, rating
FROM Restaurants
WHERE district = 'Quận 1' 
   OR district = 'Quận 3' AND rating > 4.0;
   --  Vì AND luôn được chạy trước OR mà trong bài viết or trước and
   -- sẽ hiểu thành lấy tất cả kể cả là ratting thấp
   -- khiến cho điều kiện chỉ áp dụng cho ratting > 4.0 
   
   
SELECT restaurant_name, district, rating
FROM Restaurants
WHERE (district = 'Quận 1' OR district = 'Quận 3') AND rating > 4.0;

