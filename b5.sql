CREATE DATABASE hotel_inventory;
USE hotel_inventory;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_name VARCHAR(100)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    room_id INT
);

INSERT INTO Rooms (room_id, room_name) VALUES
(1, 'Standard Room'),
(2, 'Deluxe Room'),
(3, 'Suite Room'),
(4, 'Single Room');

INSERT INTO Bookings (room_id) VALUES
(1), (2), (NULL); -- bẫy NULL

SELECT r.room_id, r.room_name, b.booking_id
FROM Rooms r
LEFT JOIN Bookings b 
    ON r.room_id = b.room_id
WHERE b.room_id IS NULL;