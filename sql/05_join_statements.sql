-- Join Statements

-- 1. Tampilkan daftar produk beserta nama kategorinya
SELECT p.id AS product_id, p.name AS product_name,
       c.name AS category_name
FROM products p
INNER JOIN product_categories c ON p.category_id = c.id
ORDER BY p.id;

-- 2. Tampilkan semua kategori meskipun belum memiliki produk
SELECT c.id AS category_id, c.name AS category_name,
       p.id AS product_id, p.name AS product_name
FROM product_categories c
LEFT JOIN products p ON p.category_id = c.id
ORDER BY c.id, p.id;

-- 3. Tampilkan semua user meskipun belum pernah membeli produk
SELECT u.id AS user_id, u.name AS user_name,
       t.id AS transaction_id, t.transaction_date
FROM users u
LEFT JOIN transactions t ON t.buyer_id = u.id
ORDER BY u.id, t.id;

-- 4. Tampilkan daftar transaksi beserta nama buyer
SELECT t.id AS transaction_id, u.name AS buyer_name,
       t.product_id, t.quantity, t.unit_price, t.transaction_date
FROM transactions t
INNER JOIN users u ON t.buyer_id = u.id
ORDER BY t.id;

-- 5. Tampilkan daftar produk beserta nama user yang mengupload produk tersebut
SELECT p.id AS product_id, p.name AS product_name,
       u.name AS uploader_name
FROM products p
INNER JOIN users u ON p.seller_id = u.id
ORDER BY p.id;

-- Query tambahan: Tampilkan semua kategori dengan RIGHT JOIN
SELECT c.id AS category_id, c.name AS category_name,
       p.id AS product_id, p.name AS product_name
FROM products p
RIGHT JOIN product_categories c ON p.category_id = c.id
ORDER BY c.id, p.id;
