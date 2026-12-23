-- SQL Fundamentals

-- 1. Tampilkan seluruh Produk dari tabel
SELECT *
FROM products
ORDER BY id;

-- 2. Tampilkan nama dan harga produk saja
SELECT name, price
FROM products
ORDER BY id;

-- 3. Tampilkan produk dengan harga antara 50.000 sampai 200.000
SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY id;

-- 4. Tampilkan produk yang memiliki stok 0 ATAU harga di atas 500.000
SELECT id, name, price, stock
FROM products
WHERE stock = 0 OR price > 500000
ORDER BY id;

-- 5. Tampilkan 5 produk dengan harga tertinggi
SELECT id, name, price
FROM products
ORDER BY price DESC, id
LIMIT 5;

-- Query tambahan: Cari produk dengan nama yang mengandung Template
SELECT id, name, price
FROM products
WHERE name LIKE '%Template%'
ORDER BY id;
