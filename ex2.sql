CREATE DATABASE TravelDB;

USE TravelDB;

CREATE TABLE Hotels (
hotel_id INT PRIMARY KEY,
hotel_name VARCHAR(100)
);

CREATE TABLE Rooms (
room_id INT PRIMARY KEY,
hotel_id INT,
room_name VARCHAR(100),
price_per_night DECIMAL(18, 2),
FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO Hotels (hotel_id, hotel_name) VALUES
(1, 'Khách sạn Hòa Bình'),
(2, 'Khách sạn Ánh Dương');

INSERT INTO Rooms (room_id, hotel_id, room_name, price_per_night) VALUES
(101, 1, 'Phòng Đơn Tiêu Chuẩn', 500000),
(102, 1, 'Phòng Đôi Sang Trọng', 900000),
(103, 1, 'Phòng Tổng Thống', 2500000),
(201, 2, 'Phòng Gỗ Nhỏ', 450000),
(202, 2, 'Phòng View Biển', 1200000);

SELECT
h.hotel_name,
r.min_price
FROM Hotels h
JOIN (
SELECT
hotel_id,
MIN(price_per_night) AS min_price
FROM Rooms
GROUP BY hotel_id
) r ON h.hotel_id = r.hotel_id;