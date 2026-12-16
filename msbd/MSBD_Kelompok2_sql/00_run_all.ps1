# Reset & setup database minimarket
$env:PGPASSWORD = Read-Host "Password postgres lokal"

$pgUser = "postgres"
$dbName = "minimarket"

# Buat ulang database
psql -U $pgUser -d postgres -c "DROP DATABASE IF EXISTS $dbName WITH (FORCE);"
psql -U $pgUser -d postgres -c "CREATE DATABASE $dbName;"

# Jalankan file SQL secara berurutan, berhenti kalau ada error
foreach ($f in "01_ddl.sql", "02_trigger.sql", "03_data.sql", "04_security.sql") {
    Write-Host "Menjalankan $f ..." -ForegroundColor Cyan
    psql -U $pgUser -d $dbName -v ON_ERROR_STOP=1 -f $f
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Gagal di $f, proses dihentikan." -ForegroundColor Red
        break
    }
}

# Verifikasi hasil
psql -U $pgUser -d $dbName -c "
SELECT
    (SELECT count(*)    FROM penjualan)        AS penjualan,
    (SELECT count(*)    FROM detail_penjualan) AS detail,
    (SELECT sum(jumlah) FROM stok_cabang)      AS total_stok;"