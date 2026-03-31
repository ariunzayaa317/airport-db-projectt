-- Airport DB Script
CREATE DATABASE airport_db;
USE airport_db;
#Энэ хэсэг нь airport_db нэртэй өгөгдлийн сан үүсгэж, ажиллах орчинг сонгож байна.
CREATE TABLE passengers ( 

    passenger_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20) UNIQUE
);
#Зорчигчийн мэдээлэл хадгална

CREATE TABLE aircrafts (
    aircraft_id INT AUTO_INCREMENT PRIMARY KEY,
    model VARCHAR(50) NOT NULL,
    capacity INT NOT NULL
);
#Онгоцны мэдээлэл

CREATE TABLE flights (
    flight_id INT AUTO_INCREMENT PRIMARY KEY,
    flight_number VARCHAR(20) UNIQUE NOT NULL,
    departure VARCHAR(50) NOT NULL,
    arrival VARCHAR(50) NOT NULL,
    aircraft_id INT,
    FOREIGN KEY (aircraft_id) REFERENCES aircrafts(aircraft_id)
);
#Нислэгийн мэдээлэл

CREATE TABLE tickets (
    ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    passenger_id INT,
    flight_id INT,
    seat_number VARCHAR(10) NOT NULL,
    UNIQUE(passenger_id, flight_id),
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);
#Тасалбар буюу зорчигч + нислэгийг холбож байна

INSERT INTO passengers (full_name, email, phone) VALUES
('Bat Erdene', 'bat@gmail.com', '99112233'),
('Sara Bold', 'sara@gmail.com', '99113344'),
('John Doe', 'john@gmail.com', '99114455');
#Туршилтын өгөгдөл оруулж байна
#3 зорчигч
#2 онгоц
#2 нислэг
#4 тасалбар
#Энэ нь query шалгахад ашиглагдана