# Digital Product Marketplace

Mini Project Day 42 — Full Stack Web Development Bootcamp Batch 13.

Digital Product Marketplace merupakan proyek database relasional untuk mengelola pengguna, kategori produk, katalog produk digital, dan transaksi pembelian.

Proyek ini bertujuan menerapkan konsep perancangan database, pengelolaan data, SQL Fundamentals, Join Statements, Aggregate & Conditional Logic, serta optimasi query menggunakan indeks pada MySQL.

## Teknologi yang Digunakan

- MySQL 8.4.13 — Relational Database Management System (RDBMS).
- DBeaver 26.3.0 — Pengelolaan database dan pengujian query SQL.
- dbdiagram.io — Perancangan dan visualisasi ERD.
- Visual Studio Code — Penulisan kode SQL dan dokumentasi.
- Git dan GitHub — Version control dan pengelolaan repository.

## Entity Relationship Diagram (ERD)

![ERD Digital Product Marketplace](erd/marketplace.png)

### Struktur Tabel

| Tabel                | Keterangan                                                         |
| -------------------- | ------------------------------------------------------------------ |
| `users`              | Menyimpan data pengguna yang dapat membeli atau mengunggah produk. |
| `product_categories` | Menyimpan kategori produk digital.                                 |
| `products`           | Menyimpan informasi produk, harga, stok, kategori, dan pengunggah. |
| `transactions`       | Menyimpan riwayat transaksi pembelian produk oleh pengguna.        |

Setiap tabel menggunakan kolom `id` sebagai primary key. Hubungan antartabel dibentuk menggunakan foreign key untuk menjaga integritas dan konsistensi data.

### Relasi Antartabel

| Tabel Induk          | Tabel Anak     | Relasi      |
| -------------------- | -------------- | ----------- |
| `users`              | `products`     | One-to-Many |
| `users`              | `transactions` | One-to-Many |
| `product_categories` | `products`     | One-to-Many |
| `products`           | `transactions` | One-to-Many |

Satu pengguna dapat mengunggah banyak produk dan melakukan banyak transaksi pembelian. Satu kategori dapat memiliki banyak produk, sedangkan satu produk dapat tercatat dalam banyak transaksi.

Setiap data pada tabel anak harus memiliki satu data induk yang valid, sementara data induk dapat memiliki nol atau lebih data anak.

File [DBML](erd/marketplace.dbml) dapat dibuka melalui dbdiagram.io untuk melihat dan mengembangkan desain database.

## Data dan Aturan Bisnis

Database menggunakan data contoh fiktif yang terdiri dari 15 baris pada setiap tabel, dengan total 60 baris data. Seluruh harga produk dan transaksi menggunakan mata uang rupiah (IDR).

Kolom `price` menyimpan harga produk saat ini, sedangkan `unit_price` menyimpan harga produk pada saat transaksi dilakukan. Pemisahan ini bertujuan menjaga riwayat harga pembelian apabila harga produk berubah.

Stok merepresentasikan jumlah unit atau lisensi produk digital yang tersedia. Pada proyek ini, stok tidak berkurang secara otomatis ketika transaksi pembelian dicatat.

Kolom `created_at` dan `updated_at` digunakan untuk mencatat waktu pembuatan dan perubahan data pada tabel pengguna, kategori, dan produk. Sementara itu, `transaction_date` digunakan untuk mencatat waktu terjadinya transaksi pembelian.

## Struktur Repository

```text
mini-project-fwd-day-42/
├── docs/
│   ├── evidence/
│   │   ├── before-explain.png
│   │   └── after-explain.png
│   └── optimization.md
├── erd/
│   ├── marketplace.dbml
│   └── marketplace.png
├── sql/
│   ├── 01_schema.sql
│   ├── 02_sample_data.sql
│   ├── 03_sql_fundamentals.sql
│   ├── 04_aggregate_conditional_logic.sql
│   ├── 05_join_statements.sql
│   └── 06_optimization.sql
└── README.md
```

## Cara Menjalankan

Pastikan MySQL Server sudah terpasang dan berjalan. Gunakan DBeaver atau MySQL Workbench untuk menjalankan file SQL.

### Daftar File SQL

| File                                                                         | Fungsi                                                                       |
| ---------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| [01_schema.sql](sql/01_schema.sql)                                           | Membuat database, tabel, primary key, foreign key, dan constraint.           |
| [02_sample_data.sql](sql/02_sample_data.sql)                                 | Mengisi data contoh pada setiap tabel.                                       |
| [03_sql_fundamentals.sql](sql/03_sql_fundamentals.sql)                       | Menerapkan SELECT, WHERE, BETWEEN, OR, ORDER BY, LIMIT, dan LIKE.            |
| [04_aggregate_conditional_logic.sql](sql/04_aggregate_conditional_logic.sql) | Menerapkan COUNT, AVG, SUM, GROUP BY, HAVING, dan CASE WHEN.                 |
| [05_join_statements.sql](sql/05_join_statements.sql)                         | Menerapkan INNER JOIN, LEFT JOIN, dan RIGHT JOIN.                            |
| [06_optimization.sql](sql/06_optimization.sql)                               | Membuat indeks dan membandingkan hasil EXPLAIN sebelum dan sesudah optimasi. |

### Langkah Menjalankan Database

1. Clone atau unduh repository ini.
2. Buka koneksi MySQL melalui DBeaver atau MySQL Workbench.
3. Pastikan database `digital_product_marketplace` belum tersedia agar tidak terjadi konflik dengan database yang sudah ada.
4. Jalankan `01_schema.sql` untuk membuat database dan struktur tabel.
5. Pastikan database aktif sudah sesuai, kemudian jalankan `02_sample_data.sql` satu kali untuk mengisi data contoh.
6. Jalankan file `03_sql_fundamentals.sql` hingga `05_join_statements.sql` untuk melihat hasil query.
7. Jalankan `06_optimization.sql` secara berurutan untuk membandingkan rencana eksekusi sebelum dan sesudah penambahan indeks.

Gunakan query berikut untuk memilih database dan memeriksa tabel yang telah dibuat:

```sql
USE digital_product_marketplace;

SELECT DATABASE();

SHOW TABLES;
```

File schema menggunakan konfigurasi character set dan collation bawaan MySQL Server. Lingkungan pengujian menggunakan `utf8mb4` dan `utf8mb4_0900_ai_ci`.

File schema dan sample data ditujukan untuk database baru. File optimasi dijalankan satu kali untuk menghindari duplikasi indeks. Jika terjadi error, hentikan eksekusi dan periksa penyebabnya sebelum melanjutkan.

## Hasil Pengujian dan Optimasi

Proyek ini mencakup 19 query SQL yang terdiri dari 15 query utama dan empat query tambahan untuk menerapkan berbagai teknik pengolahan data.

Pengujian query dilakukan secara lokal menggunakan MySQL 8.4.13 melalui DBeaver 26.3.0.

Optimasi dilakukan dengan menambahkan indeks `idx_products_price` pada kolom `price` di tabel `products`. Hasil EXPLAIN menunjukkan perubahan sebagai berikut:

| Parameter             | Sebelum indeks | Setelah indeks     |
| --------------------- | -------------- | ------------------ |
| Tipe akses            | index          | range              |
| Indeks yang digunakan | PRIMARY        | idx_products_price |
| Estimasi jumlah baris | 15             | 7                  |

Estimasi jumlah baris yang diperiksa berkurang sekitar 53,33%, dengan hasil query yang tetap sama sebelum dan sesudah penambahan indeks.

Persentase tersebut menunjukkan perubahan estimasi jumlah baris berdasarkan EXPLAIN, bukan peningkatan kecepatan eksekusi yang diukur secara langsung.

Hasil pengujian, screenshot EXPLAIN, dan analisis lebih lengkap tersedia pada [Dokumentasi Optimasi Query](docs/optimization.md).
