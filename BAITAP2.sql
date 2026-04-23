USE Supermarket_db;
DROP TABLE IF EXISTS SHIPPERS;

CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);

-- Giao Hàng Nhanh
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');

-- Viettel Post
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0987654321');

-- Lỗi 1: Syntax Error (thiếu dấu nháy đơn)
-- VALUES ('Giao Hàng Nhanh, '0901234567');
-- Sai ở chỗ:
-- Chuỗi 'Giao Hàng Nhanh chưa đóng dấu '
-- Làm SQL hiểu sai cấu trúc → báo Syntax Error
-- Đúng phải là:
-- 'Giao Hàng Nhanh'
-- Lỗi 2: Thiếu dữ liệu nhưng không chỉ định cột
-- INSERT INTO SHIPPERS
-- VALUES ('Viettel Post');
-- Vấn đề:
-- Bảng có 2 cột: ShipperName, Phone
-- Nhưng chỉ truyền 1 giá trị
-- SQL sẽ:
-- Gán 'Viettel Post' cho cột đầu
-- Cột Phone → NULL
-- Gây dữ liệu bị thiếu (rất nguy hiểm nếu dùng thật)