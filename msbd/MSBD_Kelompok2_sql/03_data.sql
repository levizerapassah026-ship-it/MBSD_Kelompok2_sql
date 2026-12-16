-- 03_data.sql v1.0 | data dummy

INSERT INTO kategori (nama_kategori) VALUES
    ('Makanan Instan'),
    ('Minuman'),
    ('Sembako'),
    ('Kebutuhan Rumah');

INSERT INTO cabang (kode_cabang, nama_cabang, alamat) VALUES
    ('MM-001', 'Cabang Sario',      'Jl. Sario No. 1, Manado'),
    ('MM-002', 'Cabang Malalayang', 'Jl. Malalayang No. 5, Manado'),
    ('MM-003', 'Cabang Tomohon',    'Jl. Raya Tomohon No. 9');

INSERT INTO pegawai (id_cabang, nama_pegawai, username, password_hash, jabatan) VALUES
    (1, 'Dewi Lumentut', 'dewi',  crypt('dummy123', gen_salt('bf')), 'kasir'),
    (2, 'Rizky Tampi',   'rizky', crypt('dummy123', gen_salt('bf')), 'kasir'),
    (3, 'Maria Kawulur', 'maria', crypt('dummy123', gen_salt('bf')), 'manajer');

INSERT INTO produk (id_kategori, barcode, nama_produk, harga_beli, harga_jual) VALUES
    (1, '8991001', 'Indomie Goreng',    2800,  3500),
    (2, '8991002', 'Air Mineral 600ml', 2200,  3000),
    (2, '8991003', 'Teh Botol',         3500,  5000),
    (3, '8991004', 'Beras 5kg',         62000, 70000),
    (3, '8991005', 'Minyak Goreng 1L',  15000, 18000),
    (3, '8991006', 'Gula 1kg',          14000, 17000),
    (2, '8991007', 'Kopi Sachet',       1200,  1500),
    (1, '8991008', 'Roti Tawar',        12000, 15000),
    (4, '8991009', 'Sabun Mandi',       3000,  4500),
    (3, '8991010', 'Telur 10 butir',    20000, 24000);

-- stok awal 50 untuk semua produk di semua cabang
INSERT INTO stok_cabang (id_cabang, id_produk, jumlah)
SELECT c.id_cabang, p.id_produk, 50
FROM cabang c CROSS JOIN produk p;

-- 12 transaksi di cabang 1 (kasir dewi); trigger mengurangi stok otomatis
INSERT INTO penjualan (id_cabang, id_pegawai)
SELECT 1, 1 FROM generate_series(1, 12);

INSERT INTO detail_penjualan (id_penjualan, id_produk, jumlah, harga_satuan)
SELECT id_penjualan, 1, 2, 3500 FROM penjualan;