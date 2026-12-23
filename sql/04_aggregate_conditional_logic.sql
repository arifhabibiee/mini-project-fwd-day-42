-- Aggregate & Conditional Logic

-- 1. Hitung total user yang terdaftar
SELECT COUNT(*) AS total_users
FROM users;

-- 2. Hitung total produk yang tersedia (stok lebih dari 0)
SELECT COUNT(*) AS total_available_products
FROM products
WHERE stock > 0;

-- 3. Hitung jumlah Produk per kategori
SELECT c.id AS category_id, c.name AS category_name,
       COUNT(p.id) AS product_count
FROM product_categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY c.id;

-- 4. Hitung rata-rata harga produk per kategori
SELECT c.id AS category_id, c.name AS category_name,
       ROUND(AVG(p.price), 2) AS average_price
FROM product_categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
ORDER BY c.id;

-- 5. Tampilkan kategori yang memiliki lebih dari 3 produk
SELECT c.id AS category_id, c.name AS category_name,
       COUNT(p.id) AS product_count
FROM product_categories c
INNER JOIN products p ON p.category_id = c.id
GROUP BY c.id, c.name
HAVING COUNT(p.id) > 3
ORDER BY c.id;

-- Query tambahan: Hitung total nilai transaksi
SELECT SUM(quantity * unit_price) AS total_transaction_value
FROM transactions;

-- Query tambahan: Tampilkan status ketersediaan produk
SELECT id, name, stock,
       CASE
           WHEN stock = 0 THEN 'Out of stock'
           ELSE 'Available'
       END AS availability
FROM products
ORDER BY id;
