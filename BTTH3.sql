DROP DATABASE cinemaManagement;
CREATE DATABASE cinemaManagement;
USE cinemaManagement;

CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_name VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    age_limit INT DEFAULT 0
);

CREATE TABLE rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_name VARCHAR(50),
    status ENUM('available', 'maintenance') DEFAULT 'available'
);

CREATE TABLE showtimes (
    showtime_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

CREATE TABLE tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(100),
    phone VARCHAR(15),
    seat_number VARCHAR(10),
    FOREIGN KEY (showtime_id) REFERENCES showtimes(showtime_id)
);

INSERT INTO movies (movie_name, genre, age_limit) VALUES
('Avengers: Secret Wars', 'Action', 13),
('Fast & Furious 11', 'Action', 13),
('The Nun 2', 'Horror', 18), 
('Kung Fu Panda 4', 'Animation', 0);

INSERT INTO rooms (room_name, status) VALUES
('Room 1', 'available'),
('Room 2', 'available'),
('Room 3', 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time) VALUES
(1, 1, '2026-05-01 10:00:00'),
(2, 2, '2026-05-01 13:00:00'),
(3, 1, '2026-05-01 16:00:00'),
(4, 2, '2026-05-01 18:00:00'),
(1, 1, '2026-05-01 20:00:00');

INSERT INTO tickets (showtime_id, customer_name, phone, seat_number) VALUES
(1, 'Nguyen Van A', '0123456789', 'A1'),
(1, 'Tran Thi B', '0987654321', 'A2'),
(2, 'Le Van C', '0111111111', 'B1'),
(2, 'Pham Thi D', '0222222222', 'B2'),
(3, 'Hoang Van E', '0987654321', 'C1'),
(3, 'Nguyen Thi F', '0333333333', 'C2'),
(4, 'Tran Van G', '0444444444', 'D1'),
(4, 'Le Thi H', '0555555555', 'D2'),
(5, 'Pham Van I', '0666666666', 'E1'),
(5, 'Hoang Thi K', '0777777777', 'E2');

UPDATE rooms
SET status = 'maintenance'
WHERE room_id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM tickets
WHERE phone = '0987654321';

DELETE FROM tickets
WHERE showtime_id IN (
    SELECT showtime_id FROM showtimes WHERE movie_id = 3
);

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE movie_id = 3;

SELECT * FROM rooms;
SELECT * FROM showtimes;
SELECT * FROM tickets;
SELECT * FROM movies;