CREATE DATABASE vip_user;
USE vip_user;

CREATE TABLE `Users` (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    user_name VARCHAR(100) NOT NULL
);

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_name VARCHAR(150),
    star_rating INT
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    hotel_id INT,
    total_amount DECIMAL(18,2),
    status VARCHAR(20),
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES `Users`(user_id),
    FOREIGN KEY (hotel_id) REFERENCES Hotels(hotel_id)
);

INSERT INTO `Users` (user_name) VALUES
('Nguyen Van A'),
('Tran Thi B'),
('Le Van C'),
('Pham Thi D'),
('Hoang Van E');

INSERT INTO Hotels (hotel_name, star_rating) VALUES
('Luxury Da Nang', 5),
('Vinpearl Resort', 5),
('Saigon Hotel', 4),
('Hanoi Center Hotel', 4),
('Budget Inn', 3);

INSERT INTO Bookings (user_id, hotel_id, total_amount, status) VALUES
(1, 1, 20000000, 'COMPLETED'),
(1, 2, 18000000, 'COMPLETED'),
(1, 1, 17000000, 'COMPLETED'),

(2, 3, 25000000, 'COMPLETED'),
(2, 4, 26000000, 'COMPLETED'),

(3, 5, 30000000, 'COMPLETED'),
(3, 5, 25000000, 'COMPLETED'),

(2, 1, 50000000, 'CANCELED'),
(4, 3, 10000000, 'COMPLETED'),
(5, 2, -2000000, 'COMPLETED'); 

SELECT * FROM Users;
SELECT * FROM Hotels;
SELECT * FROM Bookings;

SELECT u.user_name, h.star_rating, SUM(b.total_amount) AS total_spent
FROM `Users` u
JOIN Bookings b ON u.user_id = b.user_id
JOIN Hotels h ON b.hotel_id = h.hotel_id
WHERE b.status = 'COMPLETED' AND b.total_amount > 0  
GROUP BY u.user_id, u.user_name, h.star_rating
HAVING SUM(b.total_amount) > 50000000
ORDER BY h.star_rating DESC, total_spent DESC;