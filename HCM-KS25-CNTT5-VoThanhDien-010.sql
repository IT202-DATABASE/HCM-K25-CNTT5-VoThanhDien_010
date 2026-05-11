CREATE DATABASE hackathon_db;

USE hackathon_db;

-- 1. Tạo bảng Movies
CREATE TABLE Movies (
	movie_id VARCHAR(5) PRIMARY KEY NOT NULL,
    title VARCHAR(100) UNIQUE NOT NULL,
    duration INT NOT NULL,
    category VARCHAR(50) NOT NULL
);

-- Tạo bảng Showtimes
CREATE TABLE Showtimes (
	show_id VARCHAR(5) PRIMARY KEY NOT NULL,
    movie_id VARCHAR(5) NOT NULL,
    room_name VARCHAR(50) NOT NULL,
    start_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id)
);

-- Tạo bảng Customers
CREATE TABLE Customers (
	customer_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL 
);

-- Tạo bảng Tickets
CREATE TABLE Tickets (
	ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    show_id VARCHAR(5) NOT NULL,
    customer_id VARCHAR(5) NOT NULL,
	seat_number VARCHAR(10) NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (show_id) REFERENCES Showtimes(show_id),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- 2. Thêm dữ liệu vào bảng Movies
INSERT INTO Movies(movie_id, title, duration, category) VALUES
('M01', 'Avatar 2', 190, 'Hành động'), 
('M02', 'Joker', 120, 'Tâm lý'), 
('M03', 'Toy Story 4', 100, 'Hoạt hình'), 
('M04', 'Interstella', 169, 'Khoa học');

-- Thêm dữ liệu vào bảng Showtimes
INSERT INTO Showtimes(show_id, movie_id, room_name, start_time, ticket_price) VALUES
('S01', 'M01', 'Cinema 01', '2025-10-01 19:00:00', 120000.00),
('S02', 'M02', 'Cinema 02', '2025-10-01 20:00:00', 90000.00),
('S03', 'M03', 'Cinema 01', '2025-10-02 9:00:00', 80000.00),
('S04', 'M04', 'Cinema 03', '2025-10-02 14:00:00', 150000.00);

-- Thêm dữ liệu vào bảng Customers
INSERT INTO Customers(customer_id, full_name, email, phone) VALUES
('C01', 'Nguyễn Văn An', 'an.nv@gmail.com', '0911111111'),
('C02', 'Nguyễn Thị Mai', 'mai.nt@gmail.com', '0922222222'),
('C03', 'Trần Quang Hải', 'hai.tq@gmail.com', '0933333333');

-- Thêm dữ liệu vào bảng Tickets
INSERT INTO Tickets(ticket_id, show_id, customer_id, seat_number, status) VALUES
(1, 'S01', 'C01', 'A01', 'Booked'), 
(2, 'S02', 'C02', 'B05', 'Booked'), 
(3, 'S01', 'C03', 'A02', 'Cancelled'), 
(4, 'S04', 'C01', 'C10', 'Booked'), 
(5, 'S03', 'C02', 'D01', 'Booked');

-- 3. Suất chiếu 'S01' đang rất hot, tăng giá vé lên 10%
UPDATE Showtimes
SET ticket_price = ticket_price * 1.1
WHERE show_id = 'S01';

-- 4. Cập nhật số điện thoại khách hàng 'Nguyễn Văn An' thành '0988888888' 
UPDATE Customers
SET phone = '0988888888'
WHERE full_name = 'Nguyễn Văn An';

-- 5. Xóa tất cả vé trong bảng có trạng thái Cancelled
DELETE FROM Tickets
WHERE status = 'Cancelled';

-- 6. Liệt kê danh sách các phim có thời lượng trên 120 phút
SELECT * FROM Movies 
WHERE duration > 120;

-- 7. Lấy thông tin full_name, email của những khách hàng có tên chứa từ 'Mai'
SELECT full_name, email FROM Customers
WHERE full_name LIKE('%MAI%');

-- 8. Hiển thị danh sách các suất chiếu gồm show_id, room_name, start_time, sắp xếp start_time giảm dần
SELECT show_id, room_name, start_time FROM Showtimes
ORDER BY start_time DESC;

-- 9. Lấy ra 3 suất chiếu có giá vé cao nhất trong rạp
SELECT * FROM Showtimes
ORDER BY ticket_price DESC
LIMIT 3;

-- 10. Hiển thị title, duration từ bảng Movies, bỏ qua 1 phim đầu tiên và lấy 2 phim tiếp theo 
SELECT title, duration FROM Movies
LIMIT 2 OFFSET 1;

-- 11. Hiển thị danh sách gồm: ticket_id, full_name, title, seat_number. Chỉ lấy các vé có trạng thái 'Booked'
SELECT t.ticket_id, c.full_name, m.title, t.seat_number FROM Tickets t
JOIN Customers c ON c.customer_id = t.customer_id
JOIN Movies m ON m.show_id = t.show_id;

-- 13. Tính tổng số vé đã bán theo từng trạng thái . Kết quả gồm status và Total_Tickets
SELECT status, COUNT(ticket_id) Total_Tickets FROM Tickets
WHERE status = 'Booked';

-- 15. Lấy thông tin các suất chiếu (show_id, room_name, ticket_price) có giá vé thấp hơn giá vé trung bình của tất cả các suất chiếu
SELECT s.room_name, s.ticket_price, t.show_id FROM Showtimes s
JOIN Tickets t ON t.show_id = s.show_id
HAVING ticket_price < (SELECT AVG(ticket_price) avg_price FROM Showtimes);
