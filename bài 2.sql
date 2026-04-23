-- 1. Cầu trúc bảng ban đầu
USE STORE;
-- 2. DÒNG LỆNH LÔI 1: Hệ thông báo "Syntax Error"
-- Hãy tìm xem dâu nháy đơn đang bị thiếu ở đâu?

-- INSERT INTO SHIPPERS (ShipperName, Phone)
-- VALUES ('Giao Hang Nhanh, '0901234567' );

-- -- 3. DÒNG LỆNH LÔI 2: Hệ thông chạy được nhưng dữ liệu bị
-- -- - "Kẹt" (Thieu thông tin)
-- -- Tại sao cột Phone lại bị NULL trong trường hợp này? 
-- INSERT INTO SHIPPERS
-- VALUES ('Viettel Post' );

-- Trả lời:
-- - Ở dòng lệnh lỗi 1: Khi thêm thông tin vào bảng thì trong Value khi thêm Giao hàng nhanh thiếu 1 nhánh đơn đóng lại. Cách sửa là thêm nhánh đơn vào cuối như này ('Giao Hang Nhanh')
-- - Ở dòng lệnh lỗi 2: Bảng SHIPPERS có 3 cột nhưng khi khai báo thì không chỉ định cột nào nên mặc định là chọn cả 3 cột mà trong VALUES chỉ có 1 giá trị là 'Viettel Post' nên dữ liệu sẽ được thêm vào cột đầu là ShipperID, còn 2 cột kia không được thêm nên sẽ có giá trị là NULL

-- Viết lại 
CREATE TABLE SHIPPERS (
	ShipperID INT PRIMARY KEY AUTO_INCREMENT,
	ShipperName VARCHAR(255),
	Phone VARCHAR(20)
);

INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hang Nhanh', '0901234567' );

INSERT INTO SHIPPERS(ShipperName)
VALUES ('Viettel Post' );