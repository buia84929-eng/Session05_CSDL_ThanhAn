CREATE DATABASE Admin_Order_Monitoring;
USE Admin_Order_Monitoring;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NULL,
    total_amount DECIMAL(12,2),
    status VARCHAR(20),
    note VARCHAR(255)
);

INSERT INTO Orders (user_id, total_amount, status, note) VALUES
(1, 2500000, 'COMPLETED', 'giao gấp cho khách'),
(2, 4500000, 'COMPLETED', 'đơn bình thường'),
(NULL, 3000000, 'PENDING', 'đơn hệ thống'),
(3, 5000000, 'CANCELLED', 'gấp nhưng đã hủy'),
(4, 10000000, 'COMPLETED', 'giá trị lớn bất thường'),
(NULL, 4200000, 'COMPLETED', 'tạo tự động'),
(5, 2100000, 'COMPLETED', 'gấp xử lý ngay'),
(6, 3900000, 'COMPLETED', 'đơn thường'),
(NULL, 4800000, 'PENDING', 'gấp hệ thống'),
(7, 1500000, 'COMPLETED', 'ngoài phạm vi');

-- Yêu cầu:
-- total_amount từ 2tr → 5tr
-- status KHÔNG phải 'CANCELLED'
-- note có 'gấp' HOẶC user_id IS NULL
-- tạo cột Alert_Level
-- sort giảm dần theo tiền
-- phân trang: trang 3 (20 dòng/trang)

SELECT 
    o.order_id,
    o.user_id,
    o.total_amount,
    o.status,
    o.note,

    CASE 
        WHEN o.total_amount > 4000000 THEN 'Nguy hiểm'
        ELSE 'Bình thường'
    END AS Alert_Level

FROM Orders o

WHERE 
    o.total_amount BETWEEN 2000000 AND 5000000
    AND o.status <> 'CANCELLED'
    AND (
        o.note LIKE '%gấp%' 
        OR o.user_id IS NULL
    )

ORDER BY o.total_amount DESC

LIMIT 20 OFFSET 40;

-- AND
-- Đơn từ 2tr đến 5tr và không bị hủy
SELECT * 
FROM Orders
WHERE total_amount BETWEEN 2000000 AND 5000000
AND status <> 'CANCELLED';

-- OR


-- Đơn có 'gấp' hoặc là đơn hệ thống
SELECT * 
FROM Orders
WHERE note LIKE '%gấp%'
OR user_id IS NULL;

-- ALIAS (AS)

SELECT 
    order_id AS 'Mã đơn',
    total_amount AS 'Giá trị',
    status AS 'Trạng thái'
FROM Orders;

--  Sai: thiếu ngoặc → lọt dữ liệu
SELECT * 
FROM Orders
WHERE 
    total_amount BETWEEN 2000000 AND 5000000
    AND status <> 'CANCELLED'
    AND note LIKE '%gấp%'
    OR user_id IS NULL;
-- ((A AND B AND C) OR D)
-- => user_id NULL sẽ lọt hết, phá logic