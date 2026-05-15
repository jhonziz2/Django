BEGIN;

TRUNCATE api_orderdetail, api_order, api_product, api_customer, api_category RESTART IDENTITY CASCADE;

INSERT INTO api_category (id, name, description) VALUES
  (1, 'Laptops', 'Equipos portátiles de alto rendimiento'),
  (2, 'Accesorios', 'Accesorios tecnológicos y periféricos'),
  (3, 'Componentes', 'Componentes internos para computadoras'),
  (4, 'Monitores', 'Pantallas y monitores gamer'),
  (5, 'Audio', 'Equipos de sonido y audio');

INSERT INTO api_product (id, category_id, name, description, price, stock, created_at) VALUES
  (1, 1, 'Lenovo Legion 5', 'Laptop Gamer Ryzen 7 RTX 4060', 1450.00, 10, NOW()),
  (2, 1, 'ASUS ROG Strix G16', 'Laptop Intel i9 RTX 4070', 1899.99, 5, NOW()),
  (3, 1, 'HP Victus 15', 'Laptop Gamer Intel i7 RTX 3050', 1200.50, 8, NOW()),
  (4, 2, 'Mouse Logitech G502', 'Mouse Gamer RGB 11 botones', 59.99, 30, NOW()),
  (5, 2, 'Teclado Redragon K552', 'Teclado mecánico RGB', 75.50, 20, NOW()),
  (6, 2, 'Mousepad HyperX XL', 'Mousepad extra grande gamer', 25.99, 40, NOW()),
  (7, 3, 'RTX 4070', 'Tarjeta gráfica NVIDIA 12GB', 799.99, 8, NOW()),
  (8, 3, 'Memoria RAM Corsair 16GB', 'DDR5 5600MHz', 110.00, 25, NOW()),
  (9, 3, 'SSD Samsung 1TB', 'Disco sólido NVMe Gen4', 130.00, 15, NOW()),
  (10, 4, 'Monitor ASUS TUF 27"', 'Monitor 165Hz IPS', 320.00, 12, NOW()),
  (11, 4, 'Monitor Samsung Odyssey', 'Monitor Curvo Gamer 240Hz', 499.99, 6, NOW()),
  (12, 5, 'Audífonos HyperX Cloud II', 'Headset Gamer 7.1', 95.99, 18, NOW()),
  (13, 5, 'Parlantes Logitech Z407', 'Sistema de sonido Bluetooth', 120.00, 9, NOW());

INSERT INTO api_customer (id, first_name, last_name, email, phone, address, created_at) VALUES
  (1, 'Juan', 'Pérez', 'juan.perez@gmail.com', '0991111111', 'Quito, Ecuador', NOW()),
  (2, 'María', 'López', 'maria.lopez@gmail.com', '0982222222', 'Guayaquil, Ecuador', NOW()),
  (3, 'Carlos', 'Sánchez', 'carlos.sanchez@gmail.com', '0973333333', 'Cuenca, Ecuador', NOW()),
  (4, 'Ana', 'Torres', 'ana.torres@gmail.com', '0964444444', 'Manta, Ecuador', NOW()),
  (5, 'Luis', 'Mendoza', 'luis.mendoza@gmail.com', '0955555555', 'Ambato, Ecuador', NOW());

INSERT INTO api_order (id, customer_id, total, status, created_at) VALUES
  (1, 1, 1510.00, 'Pendiente', NOW()),
  (2, 2, 1899.99, 'Completado', NOW()),
  (3, 3, 225.49, 'Enviado', NOW()),
  (4, 4, 930.00, 'Completado', NOW()),
  (5, 5, 120.00, 'Pendiente', NOW());

INSERT INTO api_orderdetail (id, order_id, product_id, quantity, subtotal) VALUES
  (1, 1, 1, 1, 1450.00),
  (2, 1, 4, 1, 59.99),
  (3, 2, 2, 1, 1899.99),
  (4, 3, 5, 1, 75.50),
  (5, 3, 6, 2, 51.98),
  (6, 3, 8, 1, 110.00),
  (7, 4, 7, 1, 799.99),
  (8, 4, 12, 1, 95.99),
  (9, 5, 13, 1, 120.00);

SELECT setval(pg_get_serial_sequence('api_category', 'id'), COALESCE((SELECT MAX(id) FROM api_category), 1));
SELECT setval(pg_get_serial_sequence('api_product', 'id'), COALESCE((SELECT MAX(id) FROM api_product), 1));
SELECT setval(pg_get_serial_sequence('api_customer', 'id'), COALESCE((SELECT MAX(id) FROM api_customer), 1));
SELECT setval(pg_get_serial_sequence('api_order', 'id'), COALESCE((SELECT MAX(id) FROM api_order), 1));
SELECT setval(pg_get_serial_sequence('api_orderdetail', 'id'), COALESCE((SELECT MAX(id) FROM api_orderdetail), 1));

COMMIT;
