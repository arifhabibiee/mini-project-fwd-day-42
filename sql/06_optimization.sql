-- Sebelum optimasi
SHOW INDEX FROM products;

EXPLAIN
SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY id;

SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY id;

-- Pembuatan indeks harga
CREATE INDEX idx_products_price ON products (price);

-- Setelah optimasi
SHOW INDEX FROM products;

EXPLAIN
SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY id;

SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY id;
