# Rencana Teknis: Apotek SuperApp
*Acuan: [rancangan_dan_sop.md](rancangan_dan_sop.md) · [rencana_pembangunan.md](rencana_pembangunan.md)*

## 1. Teknologi

| Lapisan | Pilihan | Paket utama |
|---|---|---|
| Aplikasi | Flutter 3.41 (Android, tablet + HP) | `flutter_riverpod`, `go_router` |
| Database lokal | SQLite | `drift` |
| Cloud | Supabase (Postgres, Auth, Storage, Realtime, Edge Functions) | `supabase_flutter` |
| Scan barcode | Kamera + scanner Bluetooth (mode keyboard HID) | `mobile_scanner` |
| Printer struk | Thermal Bluetooth 58 mm, ESC/POS | `print_bluetooth_thermal`, `esc_pos_utils_plus` |
| Notifikasi | Firebase Cloud Messaging (dikirim lewat Edge Function) | `firebase_messaging` |
| Kirim PO | Share PDF/teks ke WhatsApp | `pdf`, `share_plus` |

Satu aplikasi, tampilannya menyesuaikan peran: **Pegawai** (tablet) dan **Pemilik** (HP, termasuk dashboard dan persetujuan).

## 2. Arsitektur

```mermaid
flowchart LR
    subgraph Tablet["Tablet Apotek"]
        UI["UI Flutter"] --> REPO["Repository"]
        REPO --> DB[("SQLite / drift")]
        REPO --> OUT["Outbox<br/>antrian perubahan"]
    end
    OUT -->|"push saat online"| SB[("Supabase Postgres")]
    SB -->|"pull perubahan sejak waktu terakhir"| DB
    SB --> RT["Realtime + FCM"]
    RT --> HP["HP Pemilik"]
```

### Prinsip data
- **Semua ID memakai UUID** yang dibuat di perangkat, jadi bisa membuat data saat offline tanpa bentrok.
- **Uang disimpan sebagai bilangan bulat rupiah** (`int`), tidak pernah `double`.
- **Stok disimpan dalam satuan dasar** (strip, sesuai pengaturan per produk). Box = `isi_per_box × strip`.
- **Stok tidak pernah diedit langsung.** Saldo = jumlah seluruh `mutasi_stok` (append-only). Ini sekaligus menjadi kartu stok.
- **Transaksi final tidak dihapus.** Pembatalan = transaksi pembalik + persetujuan pemilik.
- Setiap tabel punya `outlet_id`, `created_by`, `created_at`, `updated_at`, `deleted_at` (soft delete).

### Sinkronisasi (offline-first)
1. Setiap perubahan lokal ditulis ke SQLite **dan** ke tabel `outbox` dalam satu transaksi.
2. Worker sinkron mengirim outbox ke Supabase (RPC `sync_push`) saat online, mengulang jika gagal.
3. Pull: ambil baris dengan `updated_at > last_pulled_at` per tabel.
4. Konflik: data transaksi (penjualan, mutasi, kas) tidak pernah konflik karena append-only. Master data memakai *last-write-wins*.

### Persetujuan pemilik
- Pegawai meminta, baris `persetujuan` dibuat (status `menunggu`), lalu pemilik mendapat push notification.
- Pemilik menyetujui/menolak dari HP, status disinkronkan, lalu aksi di tablet dilanjutkan.
- **Offline**: pemilik bisa memasukkan **PIN pemilik** langsung di tablet. Tetap tercatat di log.

## 3. Skema Database

| Tabel | Kolom penting |
|---|---|
| `outlet` | id, nama, alamat |
| `pengguna` | id, outlet_id, nama, peran (`pemilik`/`pegawai`), pin_hash, aktif |
| `pengaturan` | outlet_id, modal_laci_default, batas_diskon_persen, margin_per_golongan (json), peringatan_ed_bulan [6,3] |
| `supplier` | id, nama, no_wa, termin_hari |
| `produk` | id, barcode, nama, golongan, kategori, satuan_dasar (`strip`), isi_per_box, stok_minimum, margin_persen (null = default), harga_jual, wajib_resep, rak |
| `batch` | id, produk_id, no_batch, tgl_ed, harga_beli_per_satuan, penerimaan_id |
| `mutasi_stok` | id, batch_id, jenis (`terima`/`jual`/`retur_jual`/`retur_supplier`/`opname`/`musnah`), qty (±), ref_id, created_by |
| `purchase_order` / `po_item` | supplier_id, status, disetujui_oleh / produk_id, qty_box |
| `penerimaan` / `penerimaan_item` | po_id, no_faktur, tgl_faktur, jenis_bayar (`tunai`/`tempo`), jatuh_tempo, foto_faktur / produk_id, no_batch, tgl_ed, qty, harga |
| `hutang` | penerimaan_id, total, jatuh_tempo, status, tgl_lunas, bukti |
| `shift` | id, pengguna_buka, waktu_buka, modal_awal, pengguna_tutup, waktu_tutup, kas_fisik, kas_seharusnya, selisih, diterima_oleh, keterangan |
| `penjualan` / `penjualan_item` | shift_id, no_struk, subtotal, diskon, total, metode (`tunai`/`qris`), dibayar, kembali, status / batch_id, qty, harga, hpp |
| `resep` | penjualan_id, nama_pasien, nama_dokter, foto_url |
| `pengeluaran` | shift_id (opsional), kategori, jumlah, sumber (`laci`/`rekening`), keterangan, foto_nota |
| `stok_opname` / `opname_item` | status, disetujui_oleh / batch_id, qty_sistem, qty_fisik |
| `persetujuan` | jenis, ref_id, data (json), diminta_oleh, status, diputus_oleh, metode (`hp`/`pin`) |
| `log_aktivitas` | pengguna_id, aksi, tabel, ref_id, sebelum (json), sesudah (json) |
| `outbox` *(lokal saja)* | tabel, op, payload, percobaan |

Keamanan Supabase: **Row Level Security** per `outlet_id`. Tablet login memakai akun perangkat, lalu pegawai memilih nama dan memasukkan PIN.

## 4. Aturan Bisnis Inti (diuji dengan unit test)

| Aturan | Rumus / logika |
|---|---|
| **FEFO** | Ambil batch dengan `tgl_ed` terdekat, `tgl_ed > hari ini`, dan stok > 0. Bila qty melebihi satu batch, pecah ke batch berikutnya |
| **Blokir kedaluwarsa** | Batch `tgl_ed ≤ hari ini` tidak bisa dipilih. Peringatan kuning ≤ 6 bulan, merah ≤ 3 bulan |
| **Harga jual** | `bulatkan_ke_500(harga_beli_terakhir × (1 + margin))`. Kalau harga beli baru > lama, tandai produk "perlu cek harga" |
| **HPP penjualan** | Harga beli batch yang diambil, disimpan per item (laba kotor akurat) |
| **Kas seharusnya** | `modal_awal + penjualan_tunai − pengeluaran_dari_laci − setoran` |
| **Saran belanja** | Produk dengan `stok < stok_minimum`. Usulan qty = `max(stok_minimum × 2 − stok, rata2_jual_harian_30hr × 14 − stok)`, dibulatkan ke atas per box |
| **Butuh persetujuan** | Batal transaksi, ubah harga saat jual, diskon > 5%, hasil opname, hapus master, PO |

## 5. Struktur Proyek

```
apotek_app/
  lib/
    main.dart
    app/             # router, tema, bootstrap
    core/            # db (drift), sync, supabase, printer, scanner, utils (rupiah, tanggal)
    features/
      auth/          # pilih pegawai + PIN
      produk/        # master obat & supplier
      stok/          # batch, kartu stok, peringatan ED, opname
      pembelian/     # saran belanja, PO, penerimaan, hutang
      kasir/         # penjualan, resep, struk
      kas/           # shift, pengeluaran, prive
      persetujuan/
      dashboard/
      pengaturan/
  test/              # unit test aturan bisnis
supabase/
  migrations/        # skema SQL + RLS
  functions/         # kirim notifikasi
```

## 6. Daftar Layar

| Tablet (Pegawai) | HP (Pemilik) |
|---|---|
| Login PIN · Buka shift | Dashboard harian |
| **Kasir** (scan, keranjang, bayar, struk) | **Persetujuan** (daftar + setujui/tolak) |
| Produk & stok (cari, detail, kartu stok) | Laporan selisih kas per shift |
| Saran belanja → PO | Stok menipis / mendekati ED |
| Penerimaan barang | Hutang jatuh tempo |
| Pengeluaran / prive | Pengaturan (margin, batas diskon, pegawai) |
| Stok opname · Tutup shift | |

## 7. Minggu 1: Rincian Tugas

1. Membuat proyek Flutter, struktur folder, tema, router.
2. Skema drift lokal + migrasi SQL Supabase + RLS.
3. Login: akun perangkat, pilih pegawai, PIN (hash).
4. Master produk: daftar, cari, tambah/ubah, scan barcode (kamera + scanner HID).
5. Master supplier.
6. Util rupiah & pembulatan harga + unit test.
7. **Demo**: input dan scan obat di tablet/emulator.

## 8. Prasyarat Lingkungan

| Item | Status |
|---|---|
| Flutter 3.41.6 / Dart 3.11 | ✅ terpasang |
| Android SDK 36 | ✅ (lisensi perlu diterima: `flutter doctor --android-licenses`) |
| Git, Node.js | ✅ |
| Akun Supabase (gratis) | ⏳ perlu dibuat pemilik |
| Proyek Firebase (untuk notifikasi) | ⏳ bisa menyusul di Minggu 5 |
| Tablet Android / emulator untuk uji | ⏳ |
