CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100),
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(4,1)
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Tài xế A', 'OFFLINE', 90, 1.2),
('Tài xế B', 'AVAILABLE', 85, 1.5),
('Tài xế C', 'BUSY', 88, 1.5), 
('Tài xế D', 'AVAILABLE', 30, 0.5),
('Tài xế E', 'AVAILABLE', 50, 0.8),
('Tài xế F', 'BUSY', 95, 0.3),
('Tài xế G', 'OFFLINE', 92, 0.4),
('Tài xế H', 'AVAILABLE', 20, 3.0),
('Tài xế I', 'AVAILABLE', 80, 2.0),
('Tài xế J', 'OFFLINE', 79, 1.0); 

SELECT driver_name, trust_score, distance_km
FROM Drivers
WHERE status ='AVAILABLE' AND trust_score >= 80 
ORDER BY distance_km ASC,
		 trust_score DESC;

-- Nếu min_trust_score nhập số âm thì sẽ lọc sai và mọi tài xế đều thỏa mãn 
-- dẫn tới chất lượng giao hàng kém 
SELECT driver_name, trust_score, distance_km
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 
      CASE 
          WHEN -10 < 0 THEN 80
          ELSE -10
      END
ORDER BY distance_km ASC, trust_score DESC;

-- INPUT nếu min_trust_score = -10 thì điều kiện lọc k đúng và tài xế ké vẫn được book
-- Giá trị âm là sai logic nếu không chặn, điều kiện kiểu >= -10 sẽ cho qua gần như tất cả tài xế