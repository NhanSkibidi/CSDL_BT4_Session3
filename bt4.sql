/*
2 giải pháp
1
Xóa hẳn các đơn hàng bị hủy khỏi bảng ORDERS
Trước khi xóa, chuyển dữ liệu sang bảng ORDERS_HISTORY để phục vụ kiểm toán
2
Giữ nguyên dữ liệu trong bảng ORDERS
Đánh dấu đơn hàng bị hủy bằng IsDeleted = 1
Các truy vấn nghiệp vụ chỉ lấy dữ liệu với IsDeleted = 0
giải pháp 2 so với 1 thì :
bảng chính nhẹ hơn vì loại bỏ dữ liệu hủy , trong khi Soft Delete vẫn giữ toàn bộ dữ liệu trong bảng nên không giải phóng dung lượng
Trong bối cảnh siêu thị cần lưu trữ lịch sử kiểm toán, giải pháp Soft Delete là phù hợp nhất:
Không mất dữ liệu gốc
Đảm bảo tính toàn vẹn cho kiểm toán cuối năm
Truy vấn nghiệp vụ vẫn nhanh nếu có chỉ mục (index) trên IsDeleted và Status

*/
CREATE TABLE ORDERS_ARCHIVE (
    OrderID INT,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    Status VARCHAR(20)
);
INSERT INTO ORDERS_ARCHIVE
SELECT *
FROM ORDERS
WHERE Status = 'Canceled';
DELETE FROM ORDERS
WHERE Status = 'Canceled';
SELECT * 
FROM ORDERS
WHERE Status = 'Completed';