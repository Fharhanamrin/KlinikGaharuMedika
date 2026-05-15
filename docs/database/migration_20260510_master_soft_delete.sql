-- ============================================
-- MIGRATION: Master data soft-delete
-- Date: 2026-05-10
-- ============================================
-- Menambahkan kolom status_delete ke semua tabel master.
-- NULL     = data aktif / belum dihapus
-- 'delete' = data disembunyikan dari list dan lookup, tetapi tetap tersimpan
--            untuk menjaga relasi transaksi historis.

USE db_gaharu_medika;

ALTER TABLE users
  ADD COLUMN status_delete ENUM('delete') DEFAULT NULL AFTER is_active,
  ADD INDEX idx_users_status_delete (status_delete);

ALTER TABLE pasien
  ADD COLUMN status_delete ENUM('delete') DEFAULT NULL AFTER no_bpjs,
  ADD INDEX idx_pasien_status_delete (status_delete);

ALTER TABLE dokter
  ADD COLUMN status_delete ENUM('delete') DEFAULT NULL AFTER status,
  ADD INDEX idx_dokter_status_delete (status_delete);

ALTER TABLE jadwal_dokter
  ADD COLUMN status_delete ENUM('delete') DEFAULT NULL AFTER kuota_pasien,
  ADD INDEX idx_jadwal_dokter_status_delete (status_delete);

ALTER TABLE perawat
  ADD COLUMN status_delete ENUM('delete') DEFAULT NULL AFTER status,
  ADD INDEX idx_perawat_status_delete (status_delete);

ALTER TABLE obat
  ADD COLUMN status_delete ENUM('delete') DEFAULT NULL AFTER keterangan,
  ADD INDEX idx_obat_status_delete (status_delete);
