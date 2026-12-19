# Perbandingan: Aplikasi Siap Pakai vs Aplikasi Custom
*Dinilai berdasarkan kebutuhan Anda di [rancangan_dan_sop.md](file:///c:/Project%20Codinggggggg/ApotekSuperApp/docs/rancangan_dan_sop.md)*

> [!WARNING]
> Harga di bawah adalah **perkiraan dari hasil penelusuran web** dan bisa berubah sewaktu-waktu karena promo. Pastikan langsung ke vendor sebelum memutuskan. Fitur yang ditandai ⚠️ belum bisa saya pastikan dan **wajib dicek saat demo atau masa coba**.

---

## 1. Tiga Kategori Aplikasi

| Kategori | Contoh | Ciri |
|---|---|---|
| **A. Khusus apotek** | Vmedis, Farmalite, PharmaSync | Sudah paham batch, kedaluwarsa, PBF, resep, golongan obat |
| **B. Kasir umum (retail)** | Olsera, Majoo, Kasir Pintar | Kasir & stok bagus, tapi fitur farmasi terbatas |
| **C. Custom** | Apotek SuperApp (rancangan kita) | Dibuat persis sesuai SOP Anda |

---

## 2. Perkiraan Harga

| Aplikasi | Kategori | Perkiraan Biaya |
|---|---|---|
| **Vmedis** | A | Mini ±Rp99 rb/bln · Reguler ±Rp400–700 rb/bln · Sekali bayar ±Rp14,6 jt |
| **Farmalite** | A | ±Rp99–290 rb/bln |
| **PharmaSync** | A | Mulai ±Rp49 rb/bln |
| **Olsera** | B | ±Rp218–250 rb/bln (Premium) |
| **Majoo** | B | Ratusan ribu, hingga ±Rp999 rb/bln untuk paket tinggi |
| **Kasir Pintar** | B | Gratis (terbatas) · Pro ±Rp55 rb/bln + plugin offline |
| **Custom** | C | Biaya pembuatan di awal + server ±Rp0–200 rb/bln |

---

## 3. Kecocokan dengan Kebutuhan Anda

Keterangan: ✅ ada/umumnya ada · ⚠️ perlu dicek/terbatas · ❌ tidak ada/kurang cocok

| Kebutuhan (dari wawancara) | Khusus Apotek (Vmedis/Farmalite) | Kasir Umum (Olsera/Majoo) | Kasir Pintar | **Custom** |
|---|---|---|---|---|
| Batch & kedaluwarsa per batch | ✅ | ⚠️ paket tinggi | ❌ | ✅ |
| Penjualan FEFO otomatis | ✅ | ⚠️ | ❌ | ✅ |
| **Blokir jual obat kedaluwarsa** | ⚠️ | ❌ | ❌ | ✅ |
| Satuan box → strip | ✅ | ✅ | ⚠️ | ✅ |
| Golongan obat + tanda "wajib resep" | ✅ | ❌ | ❌ | ✅ |
| Pembelian ke PBF + hutang tempo | ✅ | ⚠️ | ⚠️ | ✅ |
| Saran belanja otomatis | ⚠️ | ⚠️ | ❌ | ✅ |
| Harga = beli + margin per golongan | ✅ | ⚠️ | ❌ | ✅ |
| Login per pegawai | ✅ | ✅ | ✅ | ✅ |
| **Tutup kasir per shift + selisih** | ⚠️ | ✅ | ⚠️ | ✅ |
| **Pencatatan prive (uang pemilik)** | ⚠️ | ⚠️ | ❌ | ✅ |
| **Persetujuan pemilik via HP** (batal, diskon, opname) | ⚠️ kemungkinan hanya pembatasan hak akses | ⚠️ | ❌ | ✅ |
| **Tablet Android saja, tanpa PC** | ⚠️ sistem utama web, Android sebagai pendukung | ✅ | ✅ | ✅ |
| Tetap jalan saat internet mati | ⚠️ | ✅ | ✅ (plugin) | ✅ |
| Dashboard pemilik di HP | ✅ | ✅ | ✅ | ✅ |
| Laporan SIPNAP (fase lanjut) | ✅ | ❌ | ❌ | ⚠️ perlu dibuat |
| Siap pakai hari ini | ✅ | ✅ | ✅ | ❌ ±4–6 minggu |
| Dukungan/CS & update | ✅ vendor | ✅ vendor | ✅ vendor | ⚠️ tergantung pengembang |

---

## 4. Perkiraan Biaya 3 Tahun

| Pilihan | Hitungan | Total 3 Tahun |
|---|---|---|
| Vmedis Mini | Rp99 rb × 36 | ±Rp3,6 jt |
| Farmalite (paket menengah) | ±Rp200 rb × 36 | ±Rp7,2 jt |
| Olsera Premium | ±Rp218 rb × 36 | ±Rp7,8 jt |
| Vmedis Reguler | ±Rp400–700 rb × 36 | ±Rp14–25 jt |
| Vmedis Sekali Bayar | sekali | ±Rp14,6 jt |
| **Custom** | biaya pembuatan + server ±Rp100 rb × 36 | **biaya pembuatan + ±Rp3,6 jt** |

> [!NOTE]
> Perangkat (tablet, scanner, printer) dibutuhkan di **semua pilihan**, jadi tidak dimasukkan ke hitungan.

---

## 5. Kelebihan & Kekurangan

### Aplikasi Siap Pakai (khusus apotek)
**Kelebihan**
- Bisa dipakai **minggu ini**, sudah teruji di banyak apotek
- Fitur farmasi & regulasi sudah lengkap, ada CS dan update rutin
- Biaya awal kecil

**Kekurangan**
- Anda yang menyesuaikan diri dengan aplikasi, bukan sebaliknya
- Fitur kontrol khas Anda (persetujuan pemilik via HP, prive, blokir kedaluwarsa) **belum tentu ada**
- Biaya bulanan terus berjalan, data ada di server vendor
- Banyak fitur yang tidak Anda perlukan bisa membingungkan pegawai

### Aplikasi Custom
**Kelebihan**
- **100% mengikuti SOP** hasil wawancara, tampilan sederhana sesuai alur Anda
- Kontrol anti-kebocoran bisa diatur seketat yang Anda mau
- Data milik Anda sepenuhnya, tidak ada biaya langganan per fitur

**Kekurangan**
- Perlu waktu ±4–6 minggu sebelum bisa dipakai
- Risiko bug di awal, perlu masa uji coba
- Perawatan dan pengembangan bergantung pada pengembang
- Fitur regulasi (SIPNAP) harus dibuat sendiri

---

## 6. Rekomendasi Saya

```mermaid
flowchart TD
    A["Mulai sekarang: jalankan SOP dengan buku"] --> B["Coba gratis 1–2 aplikasi khusus apotek<br/>(mis. Vmedis Mini & Farmalite)"]
    B --> C{"Lolos checklist<br/>di bagian 7?"}
    C -->|"Ya, hampir semua"| D["Pakai aplikasi siap pakai<br/>(paling hemat & cepat)"]
    C -->|"Banyak yang tidak ada"| E["Lanjut bangun Custom<br/>sesuai rancangan"]
    D --> F{"Setelah 3–6 bulan<br/>masih ada kebocoran?"}
    F -->|"Ya"| E
```

> [!IMPORTANT]
> Untuk **1 outlet dengan 300–1.000 jenis barang**, aplikasi khusus apotek siap pakai **kemungkinan sudah mencakup ±70–80% kebutuhan Anda** dengan biaya rendah. Aplikasi custom layak dibangun kalau saat masa coba ternyata **fitur kontrol** (persetujuan pemilik, tutup kasir per shift, prive, cukup pakai tablet) tidak ada, karena fitur itulah inti masalah kebocoran Anda.

Yang paling penting: **SOP tetap dipakai apa pun aplikasinya.** Aplikasi tanpa disiplin SOP tetap akan berantakan.

---

## 7. Checklist Saat Demo/Trial

Tanyakan atau coba langsung hal berikut ke vendor:

1. ☐ Bisa dipakai **penuh hanya dengan tablet Android** (kasir, terima barang, opname), tanpa PC?
2. ☐ Kasir tetap bisa berjualan saat **internet mati**?
3. ☐ Stok tercatat **per batch**, kasir otomatis diarahkan **FEFO**, dan obat kedaluwarsa **tidak bisa dijual**?
4. ☐ Ada **tutup kasir per shift** dengan selisih kas dan nama pegawai?
5. ☐ **Batal transaksi, diskon, ubah harga, penyesuaian stok** bisa diatur agar butuh persetujuan pemilik? Lewat HP pemilik atau harus di tempat?
6. ☐ Ada pencatatan **pengeluaran berkategori + prive**?
7. ☐ Ada **saran belanja otomatis** dan **pengingat jatuh tempo hutang PBF**?
8. ☐ Harga jual bisa otomatis **harga beli + margin per golongan**?
9. ☐ Bisa **import data obat** dari Excel dan **ekspor data** kalau suatu saat pindah aplikasi?
10. ☐ Mendukung **printer struk & scanner Bluetooth** yang mana?
11. ☐ Total biaya per tahun termasuk **tambahan pengguna/perangkat**?

Kalau **≥ 9 dari 11 terpenuhi**, pakai aplikasi siap pakai. Kalau **≤ 7**, bangun yang custom.
