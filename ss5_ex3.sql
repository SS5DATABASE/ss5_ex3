CREATE DATABASE ss5_ex3;
USE ss5_ex3;

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    driver_name VARCHAR(100),
    status VARCHAR(20),
    trust_score INT,
    distance_km DECIMAL(5,2)
);

INSERT INTO Drivers (driver_name, status, trust_score, distance_km) VALUES
('Anh A', 'AVAILABLE', 90, 1.2),
('Anh B', 'AVAILABLE', 85, 1.5),
('Anh C', 'AVAILABLE', 95, 1.5), 
('Anh D', 'AVAILABLE', 60, 0.5),
('Anh E', 'BUSY', 92, 0.8),
('Anh F', 'BLOCKED', 99, 0.3),
('Anh G', 'AVAILABLE', 80, 2.0), 
('Anh H', 'AVAILABLE', 81, 0.5),
('Anh I', 'AVAILABLE', -5, 0.2); 

SELECT * FROM Drivers
WHERE status = 'AVAILABLE' and trust_score >= 80  
ORDER BY distance_km ASC,
trust_score DESC