CREATE DATABASE medoiy_magazin
USE medoiy_magazin;
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('admin', 'manager', 'cashier') DEFAULT 'cashier',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    purchase_price DECIMAL(10,2) NOT NULL,
    sale_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);
CREATE TABLE suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);
CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    user_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_per_unit INT NOT NULL,
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE monthly_report (
    id INT AUTO_INCREMENT PRIMARY KEY,
    report_month DATE NOT NULL UNIQUE,
    total_revenue DECIMAL(10,2) DEFAULT 0,
    total_profit DECIMAL(10,2) DEFAULT 0,
    total_orders INT DEFAULT 0
);
INSERT INTO users (full_name, role) VALUES
('Михаил Потапович', 'admin'),
('Заяц Косой', 'cashier'),
('Лиса Патрикеевна', 'manager'),
('Ёжик Колючий', 'cashier'),
('Белка Стрелка', 'cashier'),
('Волк Серый', 'manager'),
('Филин Мудрый', 'admin'),
('Барсук Тихон', 'cashier'),
('Мышь Норушка', 'cashier'),
('Кабан Хряк', 'manager');
INSERT INTO products (name, purchase_price, sale_price, stock_quantity) VALUES
('Липовый мёд 1л', 150.00, 250.50, 120),
('Гречишный мёд 1л', 180.00, 280.00, 80),
('Соты 250г', 200.00, 320.00, 45),
('Прополис 50мл', 80.00, 120.00, 60),
('Акациевый мёд 1л', 170.00, 270.00, 95),
('Мёд с разнотравья 1л', 140.00, 230.50, 150),
('Кедровый мёд 1л', 220.00, 350.00, 30),
('Маточное молочко 30мл', 500.00, 750.00, 20),
('Пыльца цветочная 100г', 120.00, 190.00, 40),
('Заварка "Медовая" 50г', 60.00, 99.90, 70),
('Мёд с малиной 1л', 190.00, 290.50, 55),
('Мёд с облепихой 1л', 200.00, 310.00, 40),
('Свечи восковые 3шт', 100.00, 160.00, 80),
('Крем-мёд для лица 50мл', 250.00, 390.00, 25),
('Пряники медовые 200г', 90.00, 140.00, 100);
INSERT INTO suppliers (name, phone, email) VALUES
('Пасека "Бортник"', '+7-999-123-45-67', 'bortnik@mail.ru'),
('ООО "Сибирский мёд"', '+7-999-987-65-43', 'siberia@mail.ru'),
('ИП Медведев А.П.', '+7-999-111-22-33', 'medvedev@mail.ru'),
('Пасека "Луговые травы"', '+7-999-222-33-44', 'lug@mail.ru'),
('КФХ "Медовый рай"', '+7-999-333-44-55', 'rai@mail.ru'),
('ИП Пчеловодов В.Н.', '+7-999-444-55-66', 'pchelovod@mail.ru'),
('ООО "Таёжный мёд"', '+7-999-555-66-77', 'taiga@mail.ru'),
('Пасека "Цветочная поляна"', '+7-999-666-77-88', 'pole@mail.ru');
INSERT INTO transactions (product_id, user_id, quantity, price_per_unit, sale_date) VALUES
(1, 2, 10, 250.50, '2026-06-01 10:15:00'),
(1, 4, 5, 250.50, '2026-06-02 14:30:00'),
(1, 2, 7, 250.50, '2026-06-05 11:20:00'),
(1, 7, 3, 250.50, '2026-06-10 09:45:00'),
(1, 4, 12, 250.50, '2026-06-15 16:00:00'),
(2, 2, 4, 280.00, '2026-06-01 12:00:00'),
(2, 5, 6, 280.00, '2026-06-03 10:30:00'),
(2, 2, 2, 280.00, '2026-06-08 15:20:00'),
(2, 8, 8, 280.00, '2026-06-12 11:10:00'),
(3, 3, 3, 320.00, '2026-06-02 13:00:00'),
(3, 6, 5, 320.00, '2026-06-06 09:30:00'),
(3, 3, 2, 320.00, '2026-06-11 14:50:00'),
(3, 9, 4, 320.00, '2026-06-18 12:40:00'),
(3, 6, 6, 320.00, '2026-06-22 10:00:00'),
(4, 2, 5, 120.00, '2026-06-03 11:15:00'),
(4, 4, 3, 120.00, '2026-06-07 14:20:00'),
(4, 2, 7, 120.00, '2026-06-14 09:50:00'),
(4, 10, 2, 120.00, '2026-06-20 16:30:00'),
(5, 5, 3, 270.00, '2026-06-04 10:40:00'),
(5, 8, 4, 270.00, '2026-06-09 13:25:00'),
(5, 5, 6, 270.00, '2026-06-16 11:55:00'),
(6, 3, 8, 230.50, '2026-06-05 09:00:00'),
(6, 6, 3, 230.50, '2026-06-12 14:10:00'),
(6, 3, 5, 230.50, '2026-06-19 10:30:00'),
(7, 7, 2, 350.00, '2026-06-06 12:45:00'),
(7, 2, 4, 350.00, '2026-06-13 15:00:00'),
(7, 7, 1, 350.00, '2026-06-21 09:15:00'),
(8, 9, 2, 750.00, '2026-06-08 11:30:00'),
(8, 5, 1, 750.00, '2026-06-17 13:45:00'),
(8, 9, 3, 750.00, '2026-06-24 16:20:00');
