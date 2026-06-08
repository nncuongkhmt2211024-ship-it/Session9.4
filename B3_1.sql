CREATE TABLE Sales (
                       sale_id SERIAL PRIMARY KEY,
                       customer_id INT NOT NULL,
                       product_id INT NOT NULL,
                       sale_date DATE NOT NULL,
                       amount NUMERIC(10, 2) NOT NULL
);

-- Chèn 1.000 giao dịch ngẫu nhiên cho 50 khách hàng
INSERT INTO Sales (customer_id, product_id, sale_date, amount)
SELECT
    (random() * 49 + 1)::INT,                    -- customer_id từ 1 đến 50
    (random() * 100 + 1)::INT,                   -- product_id từ 1 đến 100
    CURRENT_DATE - (random() * 30)::INT,         -- ngày trong tháng qua
    (random() * 500 + 50)::NUMERIC(10, 2)        -- số tiền từ 50 đến 550
FROM generate_series(1, 1000);


CREATE VIEW CustomerSales AS
SELECT
    customer_id,
    SUM(amount) AS total_amount
FROM Sales
GROUP BY customer_id;

SELECT * FROM CustomerSales
WHERE total_amount > 1000
ORDER BY total_amount DESC;


UPDATE CustomerSales
SET total_amount = 2000
WHERE customer_id = 1;