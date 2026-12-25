# Panduan Uji Coba Minggu 1: Apotek SuperApp

*Terakhir diverifikasi: Minggu 1 Fondasi (Mode Terang · Bento Taktil Farmasi)*  
*Acuan: [rancangan_dan_sop.md](rancangan_dan_sop.md) · [rencana_teknis.md](rencana_teknis.md) · [rencana_pembangunan.md](rencana_pembangunan.md) · [DESIGN.md](../DESIGN.md)*

---

## 1. Apa Saja yang Sudah Siap Dicoba di Minggu 1?

1. **Masuk dengan PIN Pribadi Petugas**: Setiap orang memilih namanya sendiri dan memasukkan PIN masing-masing agar semua pencatatan jelas siapa pelakunya.
2. **Katalog Master Obat & Barang (Mode Terang Bento Taktil)**:
   - Mencari obat dengan cepat lewat nama, lokasi rak, atau kode barcode.
   - Menyaring per golongan obat (**Obat Bebas**, **Bebas Terbatas**, **Obat Keras · Wajib Resep**, **Suplemen**, **Alat Kesehatan**, dan **Barang Belum Ada Barcode**).
   - Melihat panel komposisi katalog dan rincian cepat obat (termasuk konversi `1 box = N strip` dan harga estimasi 1 box) tanpa perlu bolak-balik membuka jendela baru.
3. **Kalkulator Harga Jual Otomatis (Pembulatan Rp500)**:
   - Bisa memasukkan harga beli dari PBF **per Strip** maupun **per Box**.
   - Aplikasi otomatis menghitung margin keuntungan sesuai golongan obat dan membulatkan harga jual ke kelipatan **Rp500 terdekat**.
4. **Pemindai Barcode Ganda + Kode Internal**:
   - Mendukung **Scanner Bluetooth** (langsung tembak barcode obat; bila obat belum terdaftar, formulir tambah obat otomatis terbuka dengan kode barcode terisi).
   - Mendukung **Kamera Tablet/HP** (dilengkapi kolom ketik/tempel kode manual bila sedang mencoba di komputer/emulator tanpa kamera).
   - Tersedia tombol **Kode Internal** (`APT-YYMMDD-NNNN`) sekali ketuk untuk barang apotek atau alat kesehatan yang tidak punya barcode pabrik.
5. **Master Supplier / PBF**: Menyimpan nama distributor, nomor WhatsApp pemesanan, jadwal kirim, serta aturan pembayaran (**Tunai** atau **Tempo N Hari**).
6. **Kontrol Penghapusan Aman (Wajib Izin Pemilik)**:
   - Pegawai biasa **tidak bisa langsung menghapus** data obat atau supplier.
   - Saat pegawai menekan tombol **Hapus**, tersedia dua pilihan: **Kirim Permintaan ke Pemilik** (masuk daftar tunggu persetujuan) atau **meminta Pemilik memasukkan PIN langsung di tablet**.
7. **Tetap Jalan Tanpa Internet (Offline-First)**: Semua data langsung tersimpan aman di perangkat dan masuk ke antrean sinkronisasi lokal.

---

## 2. Akun Contoh untuk Mencoba

Saat aplikasi pertama kali dibuka, sudah tersedia 3 akun contoh beserta 6 obat awal dan 3 PBF contoh:

| Nama Petugas | Peran | PIN Masuk | Hak Akses |
|---|---|---|---|
| **Pak Budi** | Pemilik | `123456` | Akses penuh: kelola obat, PBF, tambah/ubah PIN pegawai, dan menyetujui penghapusan |
| **Rina** | Pegawai | `111111` | Operasional harian: cari, scan, tambah/ubah obat & PBF (hapus wajib izin Pemilik) |
| **Dodi** | Pegawai | `222222` | Operasional harian: cari, scan, tambah/ubah obat & PBF (hapus wajib izin Pemilik) |

---

## 3. Cara Menjalankan di Tablet Android atau Emulator

Buka terminal pada folder proyek `apotek_app`, lalu jalankan:

```powershell
cd apotek_app
flutter run
```

> [!TIP]
> Pastikan tablet Android sudah terhubung dengan kabel USB (mode *Debugging USB* aktif) atau emulator Android sudah menyala.

---

## 4. Urutan Skenario Demo 10 Menit untuk Pemilik

1. **Coba Masuk sebagai Pegawai**: Pilih **Rina**, tekan PIN `111111`, lalu tekan **Masuk**.
2. **Cek Obat Keras**: Klik filter **Obat Keras** dan perhatikan tanda merah tegas **`WAJIB RESEP`** pada *Amoxicillin 500 mg*.
3. **Tambah Obat Baru & Uji Pembulatan Harga**:
   - Tekan **Tambah Obat**.
   - Ketik nama obat (misal `Cefadroxil 500 mg Kapsul`), pilih golongan **Obat Keras** (margin otomatis terisi `20%` dan *Wajib Resep* aktif).
   - Tekan tombol **Kode Internal** bila belum ada kemasan fisik di tangan.
   - Di bagian kalkulator harga, pilih mode **Per Box**, isi `102000` (untuk isi `10` strip/box) — perhatikan aplikasi otomatis menghitung harga per strip dan membulatkan rekomendasi harga jual ke kelipatan Rp500 terdekat. Tekan **Simpan Obat**.
4. **Uji Kontrol Hapus oleh Pegawai**:
   - Pilih obat yang baru dibuat, tekan **Hapus**, lalu pilih **Kirim Permintaan ke Pemilik**.
   - Perhatikan bahwa obat **tidak langsung hilang** dari daftar sebelum disetujui Pemilik.
5. **Masuk sebagai Pemilik & Setujui**:
   - Tekan tombol **Ganti Petugas** di pojok kanan atas, pilih **Pak Budi** (PIN `123456`).
   - Buka menu **Pengguna & PIN** — di panel kanan terlihat permintaan hapus dari Rina, lalu tekan **Setujui & Hapus** atau **Tolak**.
