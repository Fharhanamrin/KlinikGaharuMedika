-- ============================================
-- AKUN LOGIN PETUGAS: db_gaharu_medika
-- Akun belum ada  -> dibuat
-- Akun sudah ada  -> password, nama, role, dan status aktif di-reset
-- Aman dijalankan berulang kali.
-- ============================================

USE db_gaharu_medika;

INSERT INTO users (username, password_hash, nama_lengkap, role, is_active)
VALUES
  ('loket',   'loket123',   'Rian Saputra',   'petugas', 1),
  ('farmasi', 'farmasi123', 'Dewi Anggraini', 'petugas', 1),
  ('kasir',   'kasir123',   'Bima Prakoso',   'petugas', 1),
  ('auditor', 'auditor123', 'Farhan Maulana', 'petugas', 1)
ON DUPLICATE KEY UPDATE
  password_hash = VALUES(password_hash),
  nama_lengkap  = VALUES(nama_lengkap),
  role          = VALUES(role),
  is_active     = VALUES(is_active);

-- Khusus database versi baru (punya kolom status_delete):
-- pastikan akun di atas tidak dalam status terhapus.
-- Kalau muncul error "Unknown column 'status_delete'", abaikan saja.
UPDATE users SET status_delete = NULL
WHERE username IN ('loket', 'farmasi', 'kasir', 'auditor');
