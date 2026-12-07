# Akun Login — Klinik Gaharu Medika

Data dummy buat development & demo KKP, **bukan akun asli klinik**.
Sumber: `docs/database/data-dummy.sql` (repo klinikGaharuMedika). Udah dicocokkan sama tabel `users` di database lokal `db_gaharu_medika` per 1 November 2026.

## Admin

| Username | Password | Nama |
|----------|----------|------|
| `admin` | `admin123` | Siti Rahmawati |

Admin cuma ada 1 akun ini.

## Petugas

| Username | Password | Nama |
|----------|----------|------|
| `loket` | `loket123` | Rian Saputra |
| `farmasi` | `farmasi123` | Dewi Anggraini |
| `kasir` | `kasir123` | Bima Prakoso |
| `auditor` | `auditor123` | Farhan Maulana |

Petugas lainnya pakai pola **`petugasNN` / `petugasNN123`** untuk NN = 06 sampai 30.
Contoh: `petugas06` / `petugas06123`, `petugas30` / `petugas30123`.

## Akun yang sengaja nggak bisa login

Berguna buat screenshot alur error waktu login.

| Username | Password | Kondisi | Pesan yang muncul |
|----------|----------|---------|-------------------|
| `petugas18` | `petugas18123` | akun nonaktif (`is_active = 0`) | *Akun nonaktif. Hubungi admin.* |
| `petugas27` | `petugas27123` | akun nonaktif (`is_active = 0`) | *Akun nonaktif. Hubungi admin.* |
| `petugas29` | `petugas29123` | akun dihapus (`status_delete = 'delete'`) | *Username tidak ditemukan.* |

Selain itu, username kosong, password kosong, atau password salah juga menampilkan pesan error sendiri.

## Menu yang bisa dibuka

| Role | Menu |
|------|------|
| Admin | Dashboard, Pasien, Dokter, Perawat, Obat, Kunjungan, Pembayaran, Laporan |
| Petugas | Dashboard, Pasien, Kunjungan, Pembayaran |

## Catatan

- Password disimpan sebagai teks biasa (plain text) di kolom `password_hash`, belum di-hash.
- Kalau database di-reset pakai `data-dummy.sql`, akun-akun di atas bakal kebuat lagi dengan password yang sama.
