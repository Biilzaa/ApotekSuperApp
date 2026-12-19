# Rencana Pembangunan: Apotek SuperApp (Custom)

## Gambaran Tahapan

```mermaid
flowchart LR
    T1["1. Finalisasi<br/>keputusan"] --> T2["2. Pilih<br/>teknologi"] --> T3["3. Rencana<br/>teknis"] --> T4["4. Pembangunan<br/>6 minggu"] --> T5["5. Uji coba"] --> T6["6. Persiapan<br/>go-live"] --> T7["7. Peralihan &<br/>pendampingan"]
```

| Tahap | Durasi | Yang Saya Kerjakan | Yang Saya Butuhkan dari Anda |
|---|---|---|---|
| **1. Finalisasi keputusan** | 1 hari | Memasukkan jawaban ke dokumen rancangan | Menjawab 6 hal terbuka (margin, batas diskon, modal laci, jam shift, hari pesan PBF, wajib foto resep) |
| **2. Pilih teknologi** | 1 hari | Menetapkan teknologi dan menyiapkan proyek | Persetujuan |
| **3. Rencana teknis** | 1–2 hari | Merinci struktur database, layar, dan urutan pengerjaan | Melihat contoh tampilan (mockup) dan memberi masukan |
| **4. Pembangunan** | ±6 minggu | Membangun per modul, **demo setiap minggu** | 30 menit/minggu untuk mencoba dan memberi masukan |
| **5. Uji coba** | 1 minggu | Memperbaiki bug, uji dalam kondisi internet mati | Mencoba bersama pegawai dengan data contoh |
| **6. Persiapan go-live** | 1 minggu | Pemasangan di tablet & server, pelatihan | Membeli perangkat, input data obat, stok opname awal |
| **7. Peralihan** | 2–4 minggu | Pendampingan, perbaikan cepat | Menjalankan aplikasi paralel dengan buku |

**Total sampai aplikasi dipakai penuh: ±10–12 minggu.**

---

## Tahap 2: Usulan Teknologi

| Bagian | Pilihan | Alasan |
|---|---|---|
| Aplikasi tablet & HP pemilik | **Flutter (Android)** | Satu aplikasi untuk tablet & HP, mendukung printer/scanner Bluetooth dengan baik |
| Database di perangkat | **SQLite** (lokal) | Kasir tetap jalan saat internet mati |
| Server & database cloud | **Supabase** (PostgreSQL) | Ada paket gratis, sudah termasuk login, penyimpanan foto (resep/nota), dan notifikasi |
| Sinkronisasi | Sinkron otomatis lokal ↔ cloud | Data aman di cloud, tablet tetap jalan offline |
| Notifikasi persetujuan | Push notification ke HP pemilik | Untuk batal transaksi, diskon, opname |
| Struk | Printer thermal Bluetooth 58 mm (ESC/POS) | Murah dan umum dipakai |

> [!NOTE]
> Perkiraan biaya server: **gratis** selama data masih kecil (paket gratis Supabase), lalu sekitar **US\$25/bln (±Rp400 rb)** kalau sudah besar atau butuh backup harian otomatis.

---

## Tahap 4: Urutan Pembangunan (Sprint Mingguan)

| Minggu | Modul | Hasil yang Bisa Anda Coba |
|---|---|---|
| **1** | Fondasi: login PIN, pengguna, master obat, supplier, scan barcode | Input dan scan data obat di tablet |
| **2** | Stok: batch, kedaluwarsa, kartu stok, konversi box/strip | Melihat stok per batch dan peringatan kedaluwarsa |
| **3** | Pembelian: saran belanja, PO via WhatsApp, penerimaan barang, hutang | Alur pesan sampai terima barang |
| **4** | Kasir: FEFO, blokir kedaluwarsa, resep, tunai/QRIS, cetak struk, **mode offline** | Simulasi jualan, termasuk saat WiFi dimatikan |
| **5** | Kas & kontrol: buka/tutup shift, pengeluaran, prive, **persetujuan pemilik via HP**, log aktivitas | Tutup kasir dan menyetujui diskon dari HP Anda |
| **6** | Dashboard pemilik, stok opname, penyempurnaan | Aplikasi lengkap versi awal |

> [!TIP]
> Urutan ini sengaja dimulai dari **data & stok**, karena kasir dan keuangan bergantung pada data stok yang benar.

---

## Yang Bisa Anda Siapkan Sekarang (paralel)

1. **Jalankan SOP** dengan buku, terutama tutup kasir per shift dan pencatatan prive.
2. **Kumpulkan daftar supplier/PBF** beserta nomor WhatsApp dan termin pembayaran.
3. **Rapikan rak** per kategori supaya stok opname awal nanti lebih cepat.
4. **Siapkan anggaran perangkat**: tablet, scanner Bluetooth, printer struk (±Rp3–4,5 jt).
5. Kumpulkan beberapa **faktur PBF dan contoh resep** sebagai bahan uji.

---

## Langkah Pertama
1. Jawab **6 hal terbuka** (bisa memakai usulan saya).
2. Setujui teknologinya.
3. Saya buat **rencana teknis + mockup layar**, lalu mulai Minggu 1.
