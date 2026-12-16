-- 01_ddl.sql v1.0 | skema minimarket
CREATE EXTENSION IF NOT EXISTS pgcrypto;

CREATE TABLE kategori (
    id_kategori   SERIAL,
    nama_kategori VARCHAR(50) NOT NULL,
    CONSTRAINT pk_kategori PRIMARY KEY (id_kategori),
    CONSTRAINT uq_kategori_nama UNIQUE (nama_kategori)
);

CREATE TABLE cabang (
    id_cabang   SERIAL,
    kode_cabang VARCHAR(10)  NOT NULL,
    nama_cabang VARCHAR(100) NOT NULL,
    alamat      VARCHAR(200) NOT NULL,
    status      VARCHAR(10)  NOT NULL DEFAULT 'aktif',
    CONSTRAINT pk_cabang PRIMARY KEY (id_cabang),
    CONSTRAINT uq_cabang_kode UNIQUE (kode_cabang),
    CONSTRAINT ck_cabang_status CHECK (status IN ('aktif','tutup'))
);

CREATE TABLE pegawai (
    id_pegawai    SERIAL,
    id_cabang     INT          NOT NULL,
    nama_pegawai  VARCHAR(100) NOT NULL,
    username      VARCHAR(30)  NOT NULL,
    password_hash TEXT         NOT NULL,
    jabatan       VARCHAR(10)  NOT NULL DEFAULT 'kasir',
    CONSTRAINT pk_pegawai PRIMARY KEY (id_pegawai),
    CONSTRAINT uq_pegawai_username UNIQUE (username),
    CONSTRAINT ck_pegawai_jabatan CHECK (jabatan IN ('kasir','manajer')),
    CONSTRAINT fk_pegawai_cabang FOREIGN KEY (id_cabang)
        REFERENCES cabang(id_cabang) ON DELETE RESTRICT
);

CREATE TABLE produk (
    id_produk   SERIAL,
    id_kategori INT,
    barcode     VARCHAR(20)   NOT NULL,
    nama_produk VARCHAR(100)  NOT NULL,
    harga_beli  NUMERIC(12,2) NOT NULL,
    harga_jual  NUMERIC(12,2) NOT NULL,
    CONSTRAINT pk_produk PRIMARY KEY (id_produk),
    CONSTRAINT uq_produk_barcode UNIQUE (barcode),
    CONSTRAINT ck_produk_harga_jual CHECK (harga_jual >= harga_beli),
    CONSTRAINT fk_produk_kategori FOREIGN KEY (id_kategori)
        REFERENCES kategori(id_kategori) ON DELETE SET NULL
);

CREATE TABLE stok_cabang (
    id_cabang INT NOT NULL,
    id_produk INT NOT NULL,
    jumlah    INT NOT NULL DEFAULT 0,
    CONSTRAINT pk_stok_cabang PRIMARY KEY (id_cabang, id_produk),
    CONSTRAINT ck_stok_nonnegatif CHECK (jumlah >= 0),
    CONSTRAINT fk_stok_cabang FOREIGN KEY (id_cabang)
        REFERENCES cabang(id_cabang) ON DELETE CASCADE,
    CONSTRAINT fk_stok_produk FOREIGN KEY (id_produk)
        REFERENCES produk(id_produk) ON DELETE RESTRICT
);

CREATE TABLE penjualan (
    id_penjualan    SERIAL,
    id_cabang       INT         NOT NULL,
    id_pegawai      INT         NOT NULL,
    waktu_transaksi TIMESTAMP   NOT NULL DEFAULT now(),
    metode_bayar    VARCHAR(10) NOT NULL DEFAULT 'tunai',
    CONSTRAINT pk_penjualan PRIMARY KEY (id_penjualan),
    CONSTRAINT ck_penjualan_metode CHECK (metode_bayar IN ('tunai','qris','debit')),
    CONSTRAINT fk_penjualan_cabang FOREIGN KEY (id_cabang)
        REFERENCES cabang(id_cabang) ON DELETE RESTRICT,
    CONSTRAINT fk_penjualan_pegawai FOREIGN KEY (id_pegawai)
        REFERENCES pegawai(id_pegawai) ON DELETE RESTRICT
);

CREATE TABLE detail_penjualan (
    id_detail    SERIAL,
    id_penjualan INT           NOT NULL,
    id_produk    INT           NOT NULL,
    jumlah       INT           NOT NULL,
    harga_satuan NUMERIC(12,2) NOT NULL,
    CONSTRAINT pk_detail_penjualan PRIMARY KEY (id_detail),
    CONSTRAINT ck_detail_jumlah_positif CHECK (jumlah > 0),
    CONSTRAINT fk_detail_penjualan FOREIGN KEY (id_penjualan)
        REFERENCES penjualan(id_penjualan) ON DELETE CASCADE,
    CONSTRAINT fk_detail_produk FOREIGN KEY (id_produk)
        REFERENCES produk(id_produk) ON DELETE RESTRICT
);