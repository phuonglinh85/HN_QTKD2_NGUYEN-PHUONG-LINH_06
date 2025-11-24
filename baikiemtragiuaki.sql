/*
*/
create database CinemaManagements;
use CinemaManagements;
Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL

1.Movies
CREATE TABLE Movies (
    MovieId VARCHAR(10) PRIMARY KEY,
    MovieTitle VARCHAR(100) NOT NULL,
    Genre VARCHAR(50),
    Duration INT
);
2.Customers
CREATE TABLE Customers (
    CustomerId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    PhoneNumber VARCHAR(15) UNIQUE,
    BirthYear INT
);
3.Tickets
CREATE TABLE Tickets (
    MovieId VARCHAR(10),
    CustomerId VARCHAR(10),
    ShowDate DATE,
    Price DECIMAL(10,2),

    PRIMARY KEY (MovieId, CustomerId),
    FOREIGN KEY (MovieId) REFERENCES Movies(MovieId),
    FOREIGN KEY (CustomerId) REFERENCES Customers(CustomerId)
);

PHẦN 2: THAO TÁC DỮ LIỆU (DML)

Câu 2: Thêm dữ liệu
1. thêm movies:
	INSERT INTO Movies VALUES
	('P01', 'ATicketsngers: Endgame', 'Hanh Dong', 180),
	('P02', 'The Notebook', 'Tinh Cam', 120),
	('P03', 'Spider-Man: No Way Home', 'Hanh Dong', 150);
2. thêm Customers:
	INSERT INTO Customers VALUES
	('KH01', 'Nguyen Van Tuan', '0912345678', 1995),
	('KH02', 'Tran Thi Hoa', '0923456789', 2000),
	('KH03', 'Le Van Nam', '0934567890', 1998),
	('KH04', 'Pham Thi Lan', '0945678901', 2002),
	('KH05', 'Hoang Van Binh', '0956789012', 1990);
3. thêm Tickets:
	INSERT INTO Tickets VALUES
	('P01', 'KH01', '2023-11-01', 100000),
	('P01', 'KH02', '2023-11-01', 100000),
	('P02', 'KH01', '2023-11-02', 80000),
	('P03', 'KH02', '2023-11-03', 90000),
	('P03', 'KH03', '2023-11-03', 90000),
	('P01', 'KH04', '2023-11-05', 100000),
	('P02', 'KH05', '2023-11-06', 80000);


câu 3 Cập nhật dữ liệu
1.Cập nhật thời lượng (Duration) của Movies có mã 'P02' thành 130 phút.
	UPDATE Movies
	SET Duration = 130
	WHERE MovieId = 'P02';
2.Giảm giá vé (Price) xuống còn 50000 cho khách hàng 'KH01' xem phim 'P02'.
	UPDATE Tickets
	SET Price = 50000
	WHERE MovieId = 'P02' AND CustomerId = 'KH01';
3.Xóa vé xem phim của khách hàng 'KH05' xem phim 'P02'.
	DELETE FROM Tickets
	WHERE MovieId = 'P02' AND CustomerId = 'KH05';
    
PHẦN 3: TRUY VẤN DỮ LIỆU 

Câu 4: Truy vấn cơ bản
1.Lấy danh sách các phim (MovieId, MovieTitle) thuộc thể loại 'Hanh Dong'.
	SELECT MovieId, MovieTitle
	FROM Movies
	WHERE Genre = 'Hanh Dong';

2. Khách hàng sinh sau năm 2000
	SELECT FullName, PhoneNumber
	FROM Customers
	WHERE BirthYear > 2000;
3. Các vé có giá ≥ 100000
	SELECT MovieId, CustomerId, ShowDate
	FROM Tickets
	WHERE Price >= 100000;
4. Tìm khách hàng có tên chứa chữ "Van"
	SELECT *
	FROM Customers
	WHERE FullName LIKE '%Van%';
5. Danh sách vé, sắp xếp theo ngày chiếu tăng dần
	SELECT MovieId, CustomerId, ShowDate, Price
	FROM Tickets
	ORDER BY ShowDate ASC;
6. Thông tin phim có thời lượng dài nhất
	SELECT *
	FROM Movies
	WHERE Duration = (SELECT MAX(Duration) FROM Movies);


Câu 5: Truy vấn nâng cao
1. Thống kê tổng doanh thu từng phim
	SELECT MovieId, SUM(Price) AS TongDoanhThu
	FROM Tickets
	GROUP BY MovieId;
2.Đếm số lượng khách hàng đã mua vé theo từng ngày chiếu (ShowDate). Hiển thị: ShowDate, SoLuongKhach.
	SELECT ShowDate 
	FROM Tickets
	GROUP BY ShowDate;
3. Những phim bán được ít nhất 3 vé
	SELECT MovieId
	FROM Tickets


