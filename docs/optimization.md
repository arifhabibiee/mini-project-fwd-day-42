# Optimasi Query

## Tujuan

Mengoptimalkan query pencarian produk dengan harga antara Rp50.000 dan Rp200.000 menggunakan indeks pada kolom `price`. Untuk mengetahui pengaruh penambahan indeks, dilakukan perbandingan rencana eksekusi query sebelum dan sesudah pembuatan indeks menggunakan EXPLAIN. Pengujian menggunakan dataset, kondisi WHERE, kolom yang ditampilkan, dan ORDER BY yang sama agar hasilnya dapat dibandingkan secara konsisten.

Query yang digunakan:

```sql
SELECT id, name, price
FROM products
WHERE price BETWEEN 50000 AND 200000
ORDER BY id;
```

Indeks ditambahkan setelah pengujian EXPLAIN awal:

```sql
CREATE INDEX idx_products_price ON products (price);
```

## Hasil EXPLAIN

Pengujian dilakukan pada 23 Desember 2026 menggunakan MySQL 8.4.13 melalui DBeaver 26.3.0 dengan dataset yang terdiri dari 15 produk.

| Parameter                   | Sebelum indeks harga | Setelah indeks harga                  |
| --------------------------- | -------------------- | ------------------------------------- |
| Jumlah indeks pada products | 3                    | 4                                     |
| `type`                      | index                | range                                 |
| `possible_keys`             | NULL                 | idx_products_price                    |
| `key`                       | PRIMARY              | idx_products_price                    |
| `key_len`                   | 4                    | 6                                     |
| `rows`                      | 15                   | 7                                     |
| `filtered` (%)              | 11,11                | 100                                   |
| `Extra`                     | Using where          | Using index condition; Using filesort |

### Sebelum Penambahan Indeks

![EXPLAIN sebelum indeks](evidence/before-explain.png)

### Setelah Penambahan Indeks

![EXPLAIN setelah indeks](evidence/after-explain.png)

Hasil query sebelum dan sesudah penambahan indeks tetap sama, yaitu tujuh produk dengan ID 1, 2, 4, 7, 9, 10, dan 13.

## Analisis dan Interpretasi

Sebelum indeks harga ditambahkan, MySQL menggunakan pemindaian indeks primary key (`type=index`) dan menerapkan filter harga pada data yang dipindai.

Setelah indeks ditambahkan, MySQL menggunakan `idx_products_price` dengan tipe akses `range`. Dengan indeks tersebut, MySQL dapat mencari produk berdasarkan rentang harga yang ditentukan tanpa harus memindai seluruh indeks primary key.

Estimasi jumlah baris yang diperiksa berkurang dari 15 menjadi 7, atau sekitar 53,33%. Nilai `rows` pada EXPLAIN merupakan estimasi dari optimizer MySQL, bukan jumlah baris yang diperiksa secara aktual.

Keterangan `Using filesort` menunjukkan bahwa MySQL masih memerlukan proses pengurutan tambahan berdasarkan ID. Artinya, indeks harga membantu proses penyaringan data, tetapi tidak otomatis menghilangkan kebutuhan pengurutan.

Penggunaan indeks juga memiliki konsekuensi berupa tambahan ruang penyimpanan dan biaya pemeliharaan ketika data ditambahkan, diperbarui, atau dihapus.

## Kesimpulan

Penambahan indeks pada kolom `price` membuat pencarian produk berdasarkan rentang harga lebih selektif, dengan penurunan estimasi jumlah baris yang diperiksa dari 15 menjadi 7 atau sekitar 53,33%. Hasil query tetap sama sebelum dan sesudah penambahan indeks, sehingga perubahan rencana eksekusi tidak mengubah data yang ditampilkan. Pengujian ini hanya membandingkan rencana eksekusi, bukan kecepatan eksekusi, sehingga efektivitas indeks dapat berbeda tergantung jumlah data, distribusi data, dan kondisi query.
