# База данных "Медовый магазин"

Этот проект был создан для статьи на Habr про ошибку с типами данных в MySQL.

## Ошибка 

В таблице 'transactions' поле 'price_per_unit' имеет тип 'Int'. Из-за этого цена с копейками округляется вверх. 

Например: '250.50' превращается в '251'.

## Кака исправить 

CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    user_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_per_unit INT NOT NULL,  <- здесь должен быть тип данных DECIMAL(10,2) вместо INT
    sale_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
