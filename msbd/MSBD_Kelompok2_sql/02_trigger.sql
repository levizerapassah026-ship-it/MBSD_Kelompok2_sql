-- 02_trigger.sql
-- versi: v1.0
-- pembuat: Gloria Missionary Tumundo (P2)
-- tanggal: 2026-12-16
-- BR8: kurangi stok saat barang terjual

CREATE OR REPLACE FUNCTION fn_kurangi_stok() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path = public AS $$
DECLARE v_cabang INT;
BEGIN
  SELECT id_cabang INTO v_cabang
    FROM penjualan WHERE id_penjualan = NEW.id_penjualan;

  IF v_cabang IS NULL THEN
    RAISE EXCEPTION 'Penjualan % tidak ditemukan', NEW.id_penjualan;
  END IF;

  UPDATE stok_cabang
     SET jumlah = jumlah - NEW.jumlah
   WHERE id_cabang = v_cabang
     AND id_produk = NEW.id_produk
     AND jumlah >= NEW.jumlah;

  IF NOT FOUND THEN
    RAISE EXCEPTION 'Stok produk % di cabang % tidak cukup untuk % item',
                    NEW.id_produk, v_cabang, NEW.jumlah;
  END IF;
  RETURN NEW;
END $$;

CREATE TRIGGER trg_detail_kurangi_stok
  BEFORE INSERT ON detail_penjualan
  FOR EACH ROW EXECUTE FUNCTION fn_kurangi_stok();