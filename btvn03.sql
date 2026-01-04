USE  session08_DB;

CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY, -- mã nhân viên
    full_name VARCHAR(255) NOT NULL,             -- họ tên
    salary DECIMAL(12,2) NOT NULL                -- lương
);

INSERT INTO employees (full_name, salary)
VALUES
('Nguyễn Văn An', 12000000.00),
('Trần Thị Bình', 15000000.00),
('Lê Minh Hoàng', 18000000.00);

DELIMITER $$
CREATE procedure sp_get_avg_salary()
begin
      -- tạo biến 
      declare avg_salary DECIMAL(12,2);
      -- gán giá trị cho kết quả truy vấn 
      SELECT AVG(salary) INTO avg_salary 
      FROM employees;
      SELECT avg_salary;
end $$
DELIMITER ;

CALL sp_get_avg_salary();
