# Panduan Lengkap Penggunaan Apotek SuperApp (Minggu 1 s.d. Minggu 6)

Dokumen ini menjelaskan cara memakai **Apotek SuperApp** versi lengkap (Minggu 1 sampai Minggu 6) untuk **Tablet Kasir Android** dan **HP Pemilik Apotek**, baik ketika internet menyala maupun saat internet apotek sedang mati (*offline-first*).

---

## 1. Akun PIN Bawaan (Siap Dicoba)

| Nama Petugas | Peran | PIN Masuk | Kegunaan |
| :--- | :--- | :--- | :--- |
| **Pak Budi** | Pemilik Apotek | `123456` | Melihat Dashboard Harian, menyetujui PO/diskon/batal struk/opname/hapus master, mengatur margin & PIN petugas |
| **Rina** | Pegawai | `111111` | Buka/tutup shift, melayani kasir, cek stok & kedaluwarsa, input penerimaan PBF, hitung stok opname |
| **Dodi** | Pegawai | `222222` | Petugas shift berikutnya (termasuk konfirmasi serah terima uang laci) |

---

## 2. Modul Lengkap yang Sudah Tersedia

### Minggu 1: Katalog Obat, Supplier PBF & PIN Petugas
- **Katalog (`/obat`)**: Tambah dan ubah data obat per golongan warna (**Obat Bebas**, **Bebas Terbatas**, **Obat Keras Wajib Resep**, **Suplemen**, **Alkes**, **Kosmetik**), kalkulator harga jual otomatis kelipatan `Rp500`, kode internal `APT-...` untuk barang tanpa barcode, serta pemindai kamera dan scanner Bluetooth.
- **Supplier / PBF (`/supplier`)**: Daftar PBF resmi lengkap dengan nomor WhatsApp sales dan termin jatuh tempo (`Tunai` atau `Tempo 14/30 Hari`).
- **Pengguna & PIN (`/pengguna`)**: Kelola PIN petugas jaga agar setiap transaksi tercatat atas nama pelaku sebenarnya.

### Minggu 2: Stok per Batch, Peringatan Kedaluwarsa & Kartu Stok
- **Stok & ED (`/stok`)**: Melihat saldo stok dalam satuan dasar (`strip`) beserta ringkasan kemasan (`box + strip`). Batch dengan masa kedaluwarsa `<= 6 bulan` diberi tanda kuning, `<= 3 bulan` diberi tanda merah, dan yang sudah kedaluwarsa diberi tanda **KEDALUWARSA · DIBLOKIR**.
- **Kartu Stok**: Menampilkan riwayat masuk/keluar kronologis lengkap dengan saldo berjalan dan nama petugas. Saldo stok tidak pernah bisa diedit sembarangan di luar transaksi resmi.
- **Pemusnahan / Retur PBF (`SOP-07`)**: Mencatat pengurangan stok resmi untuk obat rusak atau kedaluwarsa yang dipisahkan ke kotak karantina.

### Minggu 3: Saran Belanja, PO WhatsApp, Penerimaan Faktur & Hutang PBF
- **Saran Belanja & PO (`/pembelian`)**: Obat yang stok layak jualnya turun di bawah batas minimum otomatis diusulkan jumlah belanjanya (dalam satuan `box`). Setelah disetujui Pemilik, teks Surat Pesanan (PO) siap disalin/dikirim ke WhatsApp PBF.
- **Penerimaan Faktur (`SOP-05`)**: Saat barang datang, input nomor faktur, batch, tanggal ED, jumlah box, dan harga beli. Bila harga beli naik dibanding pembelian sebelumnya, obat otomatis diberi penanda **CEK HARGA**.
- **Hutang PBF**: Faktur bertempo otomatis masuk ke daftar hutang lengkap dengan hitung mundur jatuh tempo. Saat dilunasi, pengeluaran otomatis tercatat.

### Minggu 4: Meja Kasir Offline-First (FEFO, Wajib Resep & Struk 58mm)
- **Meja Kasir (`/kasir`)**:
  - Sistem otomatis memilih batch **FEFO** (kedaluwarsa paling dekat yang masih aman) dan memblokir obat yang sudah kedaluwarsa.
  - Bila keranjang berisi **Obat Keras**, muncul kolom wajib isi **Nama Pasien** dan **Nama Dokter** (`SOP-03`).
  - Diskon di atas `5%` atau perubahan harga jual membutuhkan **PIN Pemilik di Tablet** atau **Permintaan ke HP Pemilik**.
  - Mendukung pembayaran **Tunai** (hitung kembalian otomatis) dan **QRIS**, serta pratinjau struk thermal `58mm` (siap cetak ESC/POS atau salin ke WhatsApp).
- **Pembatalan Transaksi**: Struk yang sudah selesai tidak pernah dihapus; pembatalan wajib disetujui Pemilik dan mengembalikan stok ke batch asal melalui mutasi pembalik.

### Minggu 5: Buka/Tutup Shift Kasir, Pengeluaran, Prive & Pusat Persetujuan
- **Kas & Shift (`/kas`)**:
  - **Buka Shift (`SOP-01`)**: Input modal awal uang tunai di laci (standar `Rp300.000`).
  - **Tutup Shift**: Hitung uang fisik di laci. Aplikasi membandingkan dengan `Kas Seharusnya = Modal Awal + Penjualan Tunai - Pengeluaran Laci - Setoran`. Selisih di atas `Rp5.000` wajib diisi alasan, lalu dikonfirmasi serah terima oleh petugas shift berikutnya.
  - **Pengeluaran & Prive (`SOP-06`)**: Mencatat seluruh biaya operasional serta uang yang diambil pemilik untuk keperluan pribadi (**Prive Pemilik**).
- **Persetujuan & Log Aktivitas (`/persetujuan`)**: Satu pintu bagi Pemilik untuk menyetujui/menolak seluruh aksi sensitif sekaligus memeriksa jejak audit lengkap.

### Minggu 6: Dashboard Harian Pemilik, Stok Opname & Pengaturan
- **Dashboard Harian (`/dashboard`)**: Menampilkan **Omzet Hari Ini**, **Laba Kotor Akurat** (dihitung dari harga beli batch FEFO yang terjual), biaya operasional & prive hari ini, selisih kas per shift, serta **4 Kotak Peringatan** (Persetujuan Tertunda, Stok Menipis, Peringatan ED, dan Hutang Jatuh Tempo `<= 7 Hari`).
- **Stok Opname (`/stok` -> tab Stok Opname, `SOP-08`)**: Mendukung hitung fisik parsial per rak maupun opname penuh, menampilkan selisih jumlah dan rupiah, lalu menyesuaikan kartu stok setelah disetujui Pemilik.
- **Pengaturan (`/pengaturan`)**: Pemilik dapat mengubah modal laci standar, batas diskon, margin default tiap golongan obat, batas bulan peringatan ED, dan kebijakan foto resep kapan saja.
