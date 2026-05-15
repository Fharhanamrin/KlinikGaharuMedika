# CRUD Master Data

Dokumen ini menjadi acuan implementasi CRUD master data `Pasien`, `Dokter`, `Obat`, dan `Perawat` setelah database memakai soft-delete.

## Prinsip Utama

- Master data tidak dihapus permanen karena masih bisa dipakai oleh transaksi lama seperti `kunjungan`, `resep_obat`, `pembayaran`, dan `stok_log`.
- Delete di UI berarti arsipkan data: update `status_delete='delete'`.
- Data aktif adalah row dengan `status_delete IS NULL`.
- List master dan lookup form hanya menampilkan data aktif.
- Detail historis tetap boleh membaca data yang sudah diarsipkan melalui `findById` atau query khusus include-deleted.

## Flow Per Modul

### Pasien

- List mengambil data dari `PasienRepository.findAll(...)` dengan filter `status_delete IS NULL`.
- Tambah pasien membuat `no_rm` baru dan insert row aktif dengan `status_delete = NULL`.
- Edit pasien membuka `PasienFormPanel` dari kolom `Aksi`.
- Delete pasien dari kolom `Aksi` menjalankan `UPDATE pasien SET status_delete='delete' WHERE id=?`.
- Setelah arsip berhasil, tabel reload dan pasien tidak tampil lagi.

Bug yang diperbaiki:
- `PasienPanel` sudah punya method `tblDataMouseClicked(...)`, tapi event klik tabel belum terdaftar di `.form`.
- Solusinya: tambahkan event `mouseClicked` untuk `tblData` di `PasienPanel.form` dan sinkronkan generated Java agar `tblData.addMouseListener(...)` memanggil handler tersebut.

### Dokter

- List mengambil data dari `DokterRepository.findAll(...)` dengan filter `status_delete IS NULL`.
- Lookup dokter kunjungan memakai `status='aktif' AND status_delete IS NULL`.
- Delete dokter menjalankan `UPDATE dokter SET status_delete='delete' WHERE id=?`.
- Jadwal dokter yang diedit ulang boleh diarsipkan dengan `UPDATE jadwal_dokter SET status_delete='delete' WHERE dokter_id=?`, lalu jadwal baru diinsert.
- Detail transaksi lama tetap bisa membaca dokter lewat `findById`.

### Obat

- List mengambil data dari `ObatRepository.findAll(...)` dengan filter `status_delete IS NULL`.
- Lookup resep saat tambah kunjungan hanya memakai obat aktif.
- Lookup resep saat edit kunjungan memakai jalur include-deleted agar obat lama yang sudah diarsipkan tetap terseleksi dan tidak berubah menjadi kosong.
- Detail pembayaran/resep historis memakai jalur include-deleted agar obat lama tetap bisa ditampilkan.
- Delete obat menjalankan `UPDATE obat SET status_delete='delete' WHERE id=?`.

### Perawat

- List mengambil data dari `PerawatRepository.findAll(...)` dengan filter `status_delete IS NULL`.
- Delete perawat menjalankan `UPDATE perawat SET status_delete='delete' WHERE id=?`.
- Status operasional `aktif`, `nonaktif`, dan `cuti` tetap terpisah dari `status_delete`.

## UI Behavior

- Kolom `Aksi` tetap memakai teks `Edit | Hapus`.
- Klik area kiri kolom aksi membuka form edit.
- Klik area kanan kolom aksi mengarsipkan data setelah konfirmasi.
- Dialog delete memakai wording arsip, bukan hapus permanen:
  - Konfirmasi: `Arsipkan data ...?`
  - Sukses: `Data ... berhasil diarsipkan.`
  - Gagal: `Gagal mengarsipkan ...`

## Database Contract

Kolom soft-delete:

```sql
status_delete ENUM('delete') DEFAULT NULL
```

Makna nilai:

| Nilai | Arti |
| --- | --- |
| `NULL` | Data aktif dan tampil |
| `'delete'` | Data diarsipkan dan disembunyikan |

Unique key tidak berubah. Kode seperti `no_rm`, `nik`, `kode_dokter`, `kode_obat`, dan `kode_perawat` tidak boleh dipakai ulang walaupun row sudah diarsipkan.

Migration `migration_20260510_master_soft_delete.sql` hanya perlu dijalankan untuk database lama yang belum punya kolom `status_delete`. Database baru yang dibuat dari `docs/database/database.sql` sudah menyertakan kolom soft-delete, sehingga migration ini tidak perlu dijalankan ulang.

## Test Scenario

1. Buka menu `Pasien`, klik `Edit`, ubah data, simpan, pastikan kembali ke list dan data berubah.
2. Buka menu `Pasien`, klik `Hapus`, confirm, pastikan row hilang dari list dan database berisi `status_delete='delete'`.
3. Ulangi flow edit dan arsip untuk `Dokter`, `Obat`, dan `Perawat`.
4. Buka form kunjungan/resep, pastikan data yang diarsipkan tidak muncul di lookup.
5. Buka detail pembayaran/resep lama, pastikan data historis tetap bisa tampil walaupun master terkait sudah diarsipkan.
6. Buka edit kunjungan lama yang memakai obat archived, pastikan baris resep tetap memilih obat lama dan tidak kosong.
7. Jalankan compile/build untuk memastikan perubahan panel dan repository valid.
