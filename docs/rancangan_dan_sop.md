# Rancangan & SOP: Apotek SuperApp
*Hasil sesi wawancara, 16 Desember 2026. Status: **Parameter final, teknologi sedang dipilih***

---

## 1. Ringkasan Keputusan

| # | Topik | Keputusan |
|---|---|---|
| 1 | Skala | 1 outlet, sistem siap untuk multi-cabang |
| 2 | Pengguna | Pemilik + pegawai serba bisa (semua tugas) |
| 3–4 | Kas | Ada shift, **wajib tutup kasir per shift**, login per orang |
| 5 | Kondisi awal | Buku tulis/nota manual, data dibangun dari nol |
| 6 | Jumlah barang | 300–1.000 jenis |
| 7 | Identifikasi barang | Barcode (scan), barang tanpa barcode diberi label cetak sendiri |
| 8 | Satuan | Box lalu **strip** (satuan jual terkecil) |
| 9 | Kedaluwarsa | Per batch, FEFO, peringatan 6 dan 3 bulan, obat kedaluwarsa diblokir |
| 10 | Belanja | Saran belanja otomatis, disetujui pemilik, lalu jadi PO (WhatsApp/cetak) |
| 11 | Penerimaan | Dicocokkan dengan PO dan faktur, hutang tempo + pengingat |
| 12 | Penjualan | Mayoritas bebas, resep sesekali (sederhana + foto resep) |
| 13 | Pembayaran | Tunai + QRIS |
| 14 | Harga | Harga beli terakhir + margin % per golongan, peringatan kalau harga beli naik |
| 15 | Keuangan | Semua uang keluar dicatat berkategori, termasuk **prive** (uang yang diambil pemilik) |
| 16 | Laporan | Dashboard harian di HP pemilik |
| 17–18 | Platform | **Android tablet/HP, tanpa PC**, cloud, bisa dipakai saat internet mati |
| 19 | Regulasi | Tidak menjual narkotika/psikotropika, SIPNAP di fase lanjut |
| 20 | Peralihan | Bertahap: stok opname, lalu jalan paralel dengan buku, lalu buku ditinggalkan |
| 21 | Kontrol | Aksi sensitif butuh **persetujuan pemilik via HP**, semua tercatat di log |
| 22 | Arah | **Rancangan + SOP dulu**, pembangunan setelah disetujui |

---

## 2. Gambaran Sistem

```mermaid
flowchart LR
    T["Tablet Android Apotek<br/>Kasir, Stok, Pembelian"] <-->|"Sinkron otomatis<br/>(tetap jalan offline)"| C[("Cloud<br/>Database")]
    P["HP Pemilik<br/>Dashboard & Persetujuan"] <--> C
    S["Scanner Bluetooth /<br/>Kamera HP"] --> T
    T --> R["Printer Struk<br/>Bluetooth 58mm"]
    T -->|"PO via WhatsApp"| PBF["Supplier/PBF"]
```

**Prinsip desain:**
- **Offline-first**: kasir tetap bisa berjualan tanpa internet, data dikirim otomatis saat sinyal kembali.
- **Setiap aksi punya pelaku**: tidak ada transaksi tanpa nama pegawai.
- **Stok hanya berubah lewat transaksi resmi** (jual, terima, retur, opname, musnah), tidak bisa diedit langsung.
- **Siap untuk cabang**: setiap data diberi kode outlet.

---

## 3. Alur Bisnis Baru (To-Be)

```mermaid
flowchart TD
    A["Stok di bawah minimum"] --> B["Sistem buat Saran Belanja"]
    B --> C{"Pemilik setujui<br/>di HP"}
    C -->|"Ya"| D["PO dikirim ke PBF via WA"]
    D --> E["Barang datang: scan,<br/>cocokkan PO + faktur"]
    E --> F["Stok bertambah per batch & expired"]
    E --> G["Faktur tempo masuk Daftar Hutang"]
    G --> H["Pengingat jatuh tempo, bayar,<br/>catat pengeluaran"]
    F --> I["Penjualan: scan,<br/>sistem pilih batch FEFO"]
    I --> J["Bayar Tunai / QRIS"]
    J --> K["Tutup Kasir per Shift"]
    K --> L["Dashboard Pemilik"]
    H --> L
```

---

## 4. Modul MVP

### 4.1 Master Data
- **Obat/barang**: kode/barcode, nama, golongan (bebas, bebas terbatas, keras, alkes, suplemen, kosmetik, lainnya), satuan (box ke strip + isi per box), stok minimum, rak/lokasi, margin.
- **Supplier/PBF**: nama, kontak WhatsApp, termin pembayaran default.
- **Pengguna**: nama, PIN login, peran (Pemilik / Pegawai).
- **Kategori pengeluaran**: Belanja PBF, Gaji, Listrik/Air, Sewa, ATK, Perawatan, **Prive**, Lain-lain.

### 4.2 Stok
- Stok disimpan **per batch** (nomor batch + tanggal kedaluwarsa + harga beli).
- Satuan dasar = **strip**. Pembelian per box dikonversi otomatis.
- **Kartu stok** otomatis untuk setiap barang (tanggal, jenis transaksi, masuk/keluar, saldo, pegawai).
- Peringatan: stok di bawah minimum, kedaluwarsa ≤ 6 bulan (kuning) dan ≤ 3 bulan (merah).
- **Stok opname**: hitung fisik, selisih ditampilkan, disetujui pemilik, lalu penyesuaian tercatat.
- Pemusnahan/retur barang kedaluwarsa atau rusak, dicatat sebagai kerugian.

### 4.3 Pembelian
- **Saran belanja** = barang dengan stok < minimum, jumlah disarankan dari rata-rata penjualan 30 hari.
- Pemilik menyetujui dan mengubah jumlah, lalu **PO** dibuat dan dikirim ke PBF (WhatsApp/PDF).
- **Penerimaan**: scan barang, isi batch, kedaluwarsa, harga, dan jumlah, lalu dicocokkan dengan PO. Selisih dicatat.
- Faktur **tunai** langsung menjadi pengeluaran. Faktur **tempo** masuk daftar hutang dengan tanggal jatuh tempo.

### 4.4 Penjualan (Kasir)
- Scan atau cari nama, sistem otomatis mengambil batch **FEFO**.
- Obat kedaluwarsa **tidak bisa dijual**.
- Obat **keras**: muncul tanda "Wajib Resep", lalu isi nama pasien, dokter, dan foto resep (opsional/wajib sesuai kebijakan).
- Pembayaran: **Tunai** (hitung kembalian) atau **QRIS** (tandai lunas).
- Struk dicetak lewat printer Bluetooth atau dikirim via WhatsApp.

### 4.5 Kas & Shift
- **Buka shift**: login PIN, input modal awal laci.
- **Tutup shift**: hitung uang tunai fisik. Sistem menampilkan *Seharusnya = Modal + Penjualan Tunai − Pengeluaran dari laci*, lalu selisihnya. Serah terima dikonfirmasi oleh pegawai shift berikutnya.
- QRIS dicocokkan dengan mutasi QRIS harian.
- **Pengeluaran**: setiap uang keluar (laci/rekening) dicatat dengan kategori + foto nota.

### 4.6 Harga
- Harga jual = harga beli terakhir × (1 + margin golongan), dibulatkan ke Rp500 terdekat.
- Margin default per golongan diatur pemilik, dan bisa diubah per obat.
- Kalau harga beli baru > harga lama, muncul **peringatan** untuk menyesuaikan harga jual.

### 4.7 Persetujuan Pemilik (Kontrol)
Aksi berikut **membutuhkan persetujuan pemilik** (notifikasi HP atau PIN pemilik di tablet):

| Aksi | Alasan |
|---|---|
| Batal/hapus transaksi | Mencegah penjualan "dihilangkan" |
| Ubah harga saat menjual | Mencegah manipulasi harga |
| Diskon di atas batas (mis. > 10%) | Mengontrol margin |
| Penyesuaian stok / hasil opname | Mencegah stok "hilang" tanpa jejak |
| Hapus master data | Menjaga integritas data |
| Persetujuan PO | Mengontrol belanja |

Semua aksi tercatat di **log aktivitas** (siapa, kapan, apa, nilai sebelum dan sesudah).

### 4.8 Dashboard Pemilik (HP)
- Omzet hari ini, **laba kotor**, jumlah transaksi
- **Selisih kas per shift** (dan siapa yang bertugas)
- Kotak peringatan: persetujuan tertunda, stok menipis, mendekati kedaluwarsa, hutang jatuh tempo ≤ 7 hari

---

## 5. Struktur Data Inti (ringkas)

```mermaid
erDiagram
    OUTLET ||--o{ PRODUK_STOK : memiliki
    PRODUK ||--o{ BATCH : "punya"
    BATCH ||--o{ MUTASI_STOK : tercatat
    SUPPLIER ||--o{ PO : menerima
    PO ||--o{ PENERIMAAN : dipenuhi
    PENERIMAAN ||--o{ BATCH : membuat
    PENERIMAAN ||--o| HUTANG : menimbulkan
    SHIFT ||--o{ PENJUALAN : berisi
    PENJUALAN ||--o{ ITEM_JUAL : terdiri
    ITEM_JUAL }o--|| BATCH : mengambil
    SHIFT ||--o{ PENGELUARAN : berisi
    PENGGUNA ||--o{ SHIFT : menjalankan
    PENGGUNA ||--o{ LOG_AKTIVITAS : melakukan
```

---

## 6. SOP Operasional

> [!TIP]
> SOP ini **bisa mulai dijalankan sekarang dengan buku**, sebelum aplikasi jadi. Kebiasaannya terbentuk lebih dulu, jadi peralihan ke aplikasi nanti lebih mulus.

### SOP-01 · Buka & Tutup Shift
1. Pegawai login dengan PIN masing-masing (tidak boleh memakai akun orang lain).
2. **Buka**: hitung uang di laci, catat sebagai modal awal (standar modal: **Rp300.000**). Jam shift tidak dipatok, shift dimulai dan diakhiri saat pegawai buka/tutup di aplikasi.
3. Selama shift, semua penjualan dan pengeluaran dari laci dicatat di aplikasi.
4. **Tutup**: hitung uang tunai fisik dan input ke aplikasi. Sistem menampilkan selisihnya.
5. Selisih > Rp5.000 wajib diberi keterangan. Selisih berulang dievaluasi pemilik.
6. Pegawai shift berikutnya menghitung ulang dan mengonfirmasi serah terima.
7. Uang di atas modal standar dimasukkan ke brankas/disetor, dicatat sebagai "setoran".

### SOP-02 · Penjualan Obat Bebas
1. Scan barcode (atau cari nama) dan masukkan jumlah strip/box.
2. Periksa fisik kedaluwarsa barang yang diambil sesuai batch yang ditunjukkan sistem (FEFO).
3. Terima pembayaran (Tunai/QRIS), cetak atau kirim struk.
4. **Dilarang** menjual tanpa input ke aplikasi, sekecil apa pun nilainya.

### SOP-03 · Penjualan Obat Keras / Resep
1. Kalau sistem menampilkan "Wajib Resep", minta resep dokter.
2. Isi nama pasien dan dokter. Foto resep **opsional** (disarankan bila memungkinkan).
3. Tanpa resep: tolak dengan sopan dan sarankan konsultasi dokter.
4. Resep fisik diarsipkan per bulan.

### SOP-04 · Pemesanan ke PBF
1. Pemesanan **sesuai kebutuhan** (tidak ada hari tetap): cek **Saran Belanja** minimal setiap hari saat buka shift pagi.
2. Sesuaikan jumlah (pertimbangkan promo PBF dan musim penyakit).
3. Kirim untuk persetujuan pemilik. Setelah disetujui, PO dikirim via WhatsApp.
4. Belanja di luar PO hanya untuk kondisi darurat, dan tetap dicatat.

### SOP-05 · Penerimaan Barang
1. Jangan tanda tangani faktur sebelum barang diperiksa.
2. Buka PO terkait, lalu scan setiap barang dan isi **batch, kedaluwarsa, jumlah, harga** sesuai faktur.
3. Tolak/catat barang rusak, kurang, atau yang kedaluwarsanya < 12 bulan (kecuali disetujui).
4. Simpan barang: **yang kedaluwarsanya lebih lama diletakkan di belakang**.
5. Foto faktur dan arsipkan fisiknya. Faktur tempo otomatis masuk daftar hutang.

### SOP-06 · Pengeluaran Kas & Prive
1. **Semua** uang keluar dicatat: kategori, jumlah, keterangan, foto nota.
2. Pemilik yang mengambil uang untuk keperluan pribadi **wajib** mencatatnya sebagai **Prive**.
3. Pembayaran hutang PBF: pilih faktur di daftar hutang, lalu tandai lunas + bukti transfer.

### SOP-07 · Pengelolaan Kedaluwarsa
1. Setiap **awal bulan**, buka laporan "Mendekati Kedaluwarsa".
2. **≤ 6 bulan**: taruh di depan rak, tawarkan lebih dulu, cek kemungkinan retur ke PBF.
3. **≤ 3 bulan**: proses retur ke PBF atau diskon (dengan persetujuan pemilik).
4. **Sudah kedaluwarsa**: pisahkan ke kotak karantina, catat pemusnahan, musnahkan sesuai ketentuan.

### SOP-08 · Stok Opname
1. **Opname penuh**: tiap 3 bulan. **Opname parsial** (per rak, bergilir): tiap minggu.
2. Hitung fisik dan scan, lalu input jumlah per batch.
3. Sistem menampilkan selisih dalam jumlah dan rupiah.
4. Pemilik meninjau dan menyetujui. Selisih besar diselidiki sebelum disetujui.

---

## 7. Kebutuhan Perangkat

| Perangkat | Jumlah | Perkiraan Harga | Catatan |
|---|---|---|---|
| Tablet Android 10" (RAM ≥ 4 GB) | 1 | Rp2–3,5 jt | Untuk kasir/operasional |
| Scanner barcode Bluetooth | 1 | Rp250–450 rb | Lebih cepat dari kamera |
| Printer thermal Bluetooth 58 mm | 1 | Rp300–500 rb | Struk + label barcode |
| Printer label barcode *(opsional)* | 1 | Rp600 rb–1,2 jt | Untuk barang tanpa barcode |
| HP pemilik | sudah ada | – | Dashboard + persetujuan |
| Internet (WiFi/kuota) | – | – | Tidak wajib stabil |

---

## 8. Rencana Peralihan (setelah aplikasi siap)

```mermaid
flowchart LR
    A["Minggu 1<br/>Input master obat<br/>& supplier"] --> B["Minggu 1–2<br/>Stok opname awal<br/>per rak, apotek tetap buka"]
    B --> C["Minggu 2–4<br/>Jalan paralel:<br/>aplikasi + buku"]
    C --> D["Evaluasi:<br/>selisih stok & kas wajar?"]
    D -->|"Ya"| E["Buku ditinggalkan<br/>Aplikasi penuh"]
    D -->|"Belum"| C
```

**Kriteria siap meninggalkan buku**: 7 hari berturut-turut semua transaksi tercatat, selisih kas per shift < Rp5.000, dan hasil opname parsial sesuai.

---

## 9. Roadmap Setelah MVP

| Fase | Fitur |
|---|---|
| **Fase 2** | Laporan laba rugi bulanan lengkap, arus kas, obat terlaris/obat "mati", nilai persediaan |
| **Fase 3** | Pelanggan/member & riwayat, pengingat obat rutin via WhatsApp |
| **Fase 4** | Modul narkotika/psikotropika + laporan SIPNAP, multi-cabang & transfer stok antar cabang |

---

## 10. Parameter yang Sudah Diputuskan

| Parameter | Keputusan |
|---|---|
| Margin default | Bebas 15%, bebas terbatas 15%, keras 20%, alkes/kosmetik/suplemen 25% (bisa diubah per obat) |
| Batas diskon tanpa persetujuan | 5% |
| Modal awal laci per shift | Rp300.000 |
| Jadwal shift | Bebas, tidak dipatok (buka/tutup shift di aplikasi) |
| Pemesanan ke PBF | Sesuai kebutuhan, saran belanja selalu tersedia |
| Foto resep obat keras | Opsional |

Semua parameter bisa diubah pemilik di menu **Pengaturan**.
