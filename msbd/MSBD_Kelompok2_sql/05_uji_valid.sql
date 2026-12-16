-- 05_uji_valid.sql v1.0 | uji valid; ROLLBACK mengembalikan data

BEGIN;

-- T01, T03: PK dan UNIQUE kode cabang (cabang baru)
INSERT INTO cabang (kode_cabang, nama_cabang, alamat)
VALUES ('MM-004', 'Cabang Bahu', 'Jl. Bahu No. 3, Manado');

-- T04, T06: UNIQUE barcode dan NOT NULL nama_produk
INSERT INTO produk (barcode, nama_produk, harga_beli, harga_jual)
VALUES ('8991011', 'Biskuit', 4000, 5500);

-- T05, T17: UNIQUE username dan DEFAULT jabatan
INSERT INTO pegawai (id_cabang, nama_pegawai, username, password_hash)
VALUES (1, 'Tes Pegawai', 'tes01', crypt('dummy123', gen_salt('bf')));
SELECT username, jabatan FROM pegawai WHERE username = 'tes01';  -- jabatan: kasir

-- T07, T08, T09, T10: CHECK valid
UPDATE cabang SET status = 'tutup' WHERE kode_cabang = 'MM-004';
UPDATE pegawai SET jabatan = 'manajer' WHERE username = 'tes01';
UPDATE produk SET harga_jual = 3600 WHERE id_produk = 1;
UPDATE stok_cabang SET jumlah = 40 WHERE id_cabang = 1 AND id_produk = 1;

-- T11, T13, T17: metode bayar valid, FK valid, DEFAULT metode_bayar
INSERT INTO penjualan (id_cabang, id_pegawai, metode_bayar) VALUES (1, 1, 'qris');
INSERT INTO penjualan (id_cabang, id_pegawai) VALUES (2, 2);
SELECT id_penjualan, metode_bayar
FROM penjualan ORDER BY id_penjualan DESC LIMIT 2;  -- tunai dan qris

-- T12, T18: detail valid + trigger (stok 40 menjadi 38)
INSERT INTO detail_penjualan (id_penjualan, id_produk, jumlah, harga_satuan)
VALUES (1, 1, 2, 3500);
SELECT jumlah FROM stok_cabang WHERE id_cabang = 1 AND id_produk = 1;  -- 38

-- T15: CASCADE penjualan ke detail (2 baris menjadi 0)
SELECT count(*) FROM detail_penjualan WHERE id_penjualan = 1;
DELETE FROM penjualan WHERE id_penjualan = 1;
SELECT count(*) FROM detail_penjualan WHERE id_penjualan = 1;

-- T02, T14, T15: stok cabang baru, CASCADE cabang ke stok, RESTRICT lolos (tanpa anak)
INSERT INTO stok_cabang (id_cabang, id_produk, jumlah)
SELECT id_cabang, 1, 10 FROM cabang WHERE kode_cabang = 'MM-004';
SELECT count(*) FROM stok_cabang;  -- 31
DELETE FROM cabang WHERE kode_cabang = 'MM-004';
SELECT count(*) FROM stok_cabang;  -- 30

-- T16: SET NULL
DELETE FROM kategori WHERE id_kategori = 4;
SELECT nama_produk, id_kategori
FROM produk WHERE nama_produk = 'Sabun Mandi';  -- id_kategori kosong

ROLLBACK;