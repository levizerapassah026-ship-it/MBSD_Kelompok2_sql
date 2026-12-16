-- 04_security.sql v1.0 | view, role, hak akses

-- C2: view penyembunyi harga_beli (HARUS dibuat sebelum GRANT)
CREATE OR REPLACE VIEW v_produk_kasir AS
SELECT id_produk, barcode, nama_produk, harga_jual
FROM produk;

-- C1: role (aman dijalankan ulang)
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'admin_mm') THEN
        CREATE ROLE admin_mm LOGIN PASSWORD 'Admin#2026';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'petugas_kasir') THEN
        CREATE ROLE petugas_kasir LOGIN PASSWORD 'Petugas#2026';
    END IF;
END $$;

-- tutup akses default PUBLIC
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
REVOKE CONNECT ON DATABASE minimarket FROM PUBLIC;

GRANT CONNECT ON DATABASE minimarket TO admin_mm, petugas_kasir;
GRANT USAGE ON SCHEMA public TO admin_mm, petugas_kasir;

-- admin: kelola semua tabel
GRANT ALL ON ALL TABLES IN SCHEMA public TO admin_mm;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO admin_mm;

-- petugas: hanya yang dibutuhkan (least privilege)
GRANT SELECT ON cabang, kategori, stok_cabang TO petugas_kasir;
GRANT SELECT ON v_produk_kasir TO petugas_kasir;
GRANT SELECT, INSERT ON penjualan, detail_penjualan TO petugas_kasir;
GRANT USAGE ON SEQUENCE penjualan_id_penjualan_seq,
                        detail_penjualan_id_detail_seq TO petugas_kasir;