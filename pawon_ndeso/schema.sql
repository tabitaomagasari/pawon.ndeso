CREATE DATABASE IF NOT EXISTS little_kitchen CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE little_kitchen;

CREATE TABLE IF NOT EXISTS users (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  username VARCHAR(50) NOT NULL,
  email VARCHAR(190) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS menu_items (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL,
  description VARCHAR(255) NOT NULL,
  category ENUM('food','drink') NOT NULL,
  price INT UNSIGNED NOT NULL,
  image_url VARCHAR(500) NOT NULL,
  is_active TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS orders (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT UNSIGNED NOT NULL,
  total_amount INT UNSIGNED NOT NULL,
  payment_method VARCHAR(40) NOT NULL,
  payment_status ENUM('pending','paid','failed') NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE IF NOT EXISTS order_items (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  order_id BIGINT UNSIGNED NOT NULL,
  menu_item_id BIGINT UNSIGNED NOT NULL,
  qty INT UNSIGNED NOT NULL,
  price_each INT UNSIGNED NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (menu_item_id) REFERENCES menu_items(id)
);

CREATE TABLE IF NOT EXISTS reservations (
  id BIGINT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
  user_id BIGINT UNSIGNED NOT NULL,
  name VARCHAR(120) NOT NULL,
  phone VARCHAR(40) NOT NULL,
  res_date DATE NOT NULL,
  res_time TIME NOT NULL,
  people INT UNSIGNED NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

SET @food1='https://images.unsplash.com/photo-1562158070-7f3944844ffb?auto=format&fit=crop&w=900&q=80';
SET @food2='https://images.unsplash.com/photo-1553621042-f6e147245754?auto=format&fit=crop&w=900&q=80';
SET @food3='https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=900&q=80';
SET @food4='https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?auto=format&fit=crop&w=900&q=80';
SET @food5='https://images.unsplash.com/photo-1565299624946-b28f40a0ae38?auto=format&fit=crop&w=900&q=80';
SET @food6='https://images.unsplash.com/photo-1555939594-58d7cb561ad1?auto=format&fit=crop&w=900&q=80';
SET @food7='https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=900&q=80';
SET @food8='https://images.unsplash.com/photo-1525755662778-989d0524087e?auto=format&fit=crop&w=900&q=80';

SET @drink1='https://images.unsplash.com/photo-1544145945-f90425340c7e?auto=format&fit=crop&w=900&q=80';
SET @drink2='https://images.unsplash.com/photo-1510626176961-4b57d4fbad03?auto=format&fit=crop&w=900&q=80';
SET @drink3='https://images.unsplash.com/photo-1509042239860-f550ce710b93?auto=format&fit=crop&w=900&q=80';
SET @drink4='https://images.unsplash.com/photo-1542444459-ea3e9f44aa89?auto=format&fit=crop&w=900&q=80';
SET @drink5='https://images.unsplash.com/photo-1547592166-23ac45744acd?auto=format&fit=crop&w=900&q=80';

INSERT INTO menu_items (name, description, category, price, image_url) VALUES
('Sushi Platter','Assorted sushi premium, fresh daily.','food',85000,@food1),
('Tonkotsu Ramen','Rich broth, chashu, ajitama egg.','food',65000,@food2),
('Margherita Pizza','Tomato, mozzarella, basil.','food',78000,@food5),
('Spaghetti Carbonara','Creamy egg sauce, pancetta.','food',72000,@food3),
('Beef Burger','Juicy patty, cheese, house sauce.','food',69000,@food6),
('Steak Frites','Grilled steak with fries.','food',115000,@food6),
('Chicken Caesar Salad','Romaine, parmesan, croutons.','food',55000,@food7),
('Taco Al Pastor','Pineapple pork taco, salsa.','food',52000,@food4);


INSERT INTO menu_items (name, description, category, price, image_url)
SELECT
  CONCAT('International Food ', n),
  'Signature dish with international flavor.',
  'food',
  45000 + (n % 10) * 7000,
  CASE (n % 8)
    WHEN 0 THEN @food1 WHEN 1 THEN @food2 WHEN 2 THEN @food3 WHEN 3 THEN @food4
    WHEN 4 THEN @food5 WHEN 5 THEN @food6 WHEN 6 THEN @food7 ELSE @food8 END
FROM (
  SELECT 9 AS n UNION ALL SELECT 10 UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13
  UNION ALL SELECT 14 UNION ALL SELECT 15 UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18
  UNION ALL SELECT 19 UNION ALL SELECT 20 UNION ALL SELECT 21 UNION ALL SELECT 22 UNION ALL SELECT 23
  UNION ALL SELECT 24 UNION ALL SELECT 25 UNION ALL SELECT 26 UNION ALL SELECT 27 UNION ALL SELECT 28
  UNION ALL SELECT 29 UNION ALL SELECT 30 UNION ALL SELECT 31 UNION ALL SELECT 32 UNION ALL SELECT 33
  UNION ALL SELECT 34 UNION ALL SELECT 35 UNION ALL SELECT 36 UNION ALL SELECT 37 UNION ALL SELECT 38
  UNION ALL SELECT 39 UNION ALL SELECT 40 UNION ALL SELECT 41 UNION ALL SELECT 42 UNION ALL SELECT 43
  UNION ALL SELECT 44 UNION ALL SELECT 45 UNION ALL SELECT 46 UNION ALL SELECT 47 UNION ALL SELECT 48
  UNION ALL SELECT 49 UNION ALL SELECT 50
) t;

-- Drinks (20)
INSERT INTO menu_items (name, description, category, price, image_url) VALUES
('Ice Lemon Tea','Refreshing lemon tea.','drink',20000,@drink1),
('Matcha Latte','Creamy Japanese matcha.','drink',32000,@drink2),
('Americano','Bold black coffee.','drink',28000,@drink3),
('Cold Brew','Smooth cold brew coffee.','drink',34000,@drink3),
('Mango Smoothie','Thick mango blend.','drink',36000,@drink5);

INSERT INTO menu_items (name, description, category, price, image_url)
SELECT
  CONCAT('Signature Drink ', n),
  'Fresh beverage to pair your meal.',
  'drink',
  18000 + (n % 6) * 4000,
  CASE (n % 5)
    WHEN 0 THEN @drink1 WHEN 1 THEN @drink2 WHEN 2 THEN @drink3 WHEN 3 THEN @drink4 ELSE @drink5 END
FROM (
  SELECT 6 AS n UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
  UNION ALL SELECT 11 UNION ALL SELECT 12 UNION ALL SELECT 13 UNION ALL SELECT 14 UNION ALL SELECT 15
  UNION ALL SELECT 16 UNION ALL SELECT 17 UNION ALL SELECT 18 UNION ALL SELECT 19 UNION ALL SELECT 20
) t;
