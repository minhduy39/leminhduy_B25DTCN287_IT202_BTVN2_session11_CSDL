CREATE DATABASE btvn2_ss11;
USE btvn2_ss11;

-- Tạo bảng Kho vật tư
CREATE TABLE IF NOT EXISTS Inventory (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT DEFAULT 0
);

-- Chèn dữ liệu mẫu ban đầu
INSERT INTO Inventory (item_name, stock_quantity) VALUES
('Kim tiêm 5ml', 1000),
('Băng gạc cá nhân', 500),
('Cồn sát trùng', 200),
('Khẩu trang y tế', 1500);

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
UPDATE Inventory
SET stock_quantity = stock_quantity + p_quantity
WHERE item_id = p_item_id;
END //

DELIMITER ;

-- Câu lệnh tái hiện lỗi
-- Giả sử vật tư ID = 10 đang có 1000 đơn vị. 
-- Nhân viên nhập nhầm số âm, hệ thống sẽ thực hiện phép tính: 1000 + (-500) = 500.
CALL AddInventory(10, -500);

-- Xóa thủ tục cũ 
DROP PROCEDURE AddInventory;

-- Tạo lại thủ tục
DELIMITER //

CREATE PROCEDURE AddInventory(
    IN p_item_id INT, 
    IN p_quantity INT
)
BEGIN
    -- Kiểm tra quy tắc: Số lượng nhập phải là số dương
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        
        SELECT 'Thành công' AS Message;
    ELSE
        -- Chặn đứng trường hợp nhập số âm hoặc bằng 0
        SELECT 'Lỗi: Số lượng nhập kho phải lớn hơn 0.' AS Message;
    END IF;
END //

CALL AddInventory(1, 200);

DELIMITER ;