-- 06_uji_melanggar.sql v1.0 -- T01 
INSERT INTO cabang (id_cabang,kode_cabang,nama_cabang,alamat) VALUES (1,'MM
099','X','Y'); -- T02 
INSERT INTO stok_cabang (id_cabang,id_produk,jumlah) VALUES (1,1,5); -- T03 
INSERT INTO cabang (kode_cabang,nama_cabang,alamat) VALUES ('MM
001','X','Y'); -- T04 
INSERT INTO produk (barcode,nama_produk,harga_beli,harga_jual) VALUES 
('8991001','Duplikat',1000,2000); -- T05 
INSERT INTO pegawai (id_cabang,nama_pegawai,username,password_hash) VALUES 
(1,'Duplikat','dewi','x'); -- T06 
INSERT INTO produk (barcode,nama_produk,harga_beli,harga_jual) VALUES 
('999',NULL,1000,2000); -- T07 
INSERT INTO cabang (kode_cabang,nama_cabang,alamat,status) VALUES ('MM
006','X','Y','libur'); -- T08 
UPDATE pegawai SET jabatan = 'direktur' WHERE username = 'dewi'; -- T09 
UPDATE produk SET harga_jual = 1000 WHERE id_produk = 1; -- T10 
UPDATE stok_cabang SET jumlah = -5 WHERE id_cabang = 1 AND id_produk = 1; -- T11 
INSERT INTO penjualan (id_cabang,id_pegawai,metode_bayar) VALUES 
(1,1,'kredit'); -- T12 
INSERT INTO detail_penjualan (id_penjualan,id_produk,jumlah,harga_satuan) 
VALUES (1,1,0,3500); -- T13 
INSERT INTO penjualan (id_cabang,id_pegawai) VALUES (99,1); -- T14 
DELETE FROM produk WHERE id_produk = 1; -- T18 
20 / 31
INSERT INTO detail_penjualan (id_penjualan,id_produk,jumlah,harga_satuan) 
VALUES (1,1,9999,3500); -- T18b 
INSERT INTO detail_penjualan (id_penjualan,id_produk,jumlah,harga_satuan) 
VALUES (9999,1,1,3500)