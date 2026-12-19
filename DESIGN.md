# DESIGN.md — Sistem Visual Apotek SuperApp (Bento Taktil Farmasi · Mode Terang)

*Acuan utama: [`docs/mockup/concept_bento_taktil_kaya_elemen.html`](docs/mockup/concept_bento_taktil_kaya_elemen.html), disesuaikan khusus untuk kenyamanan UX operasional apotek/farmasi dan kepatuhan penuh `antislop` v3.0.0.*

---

## 1. Tesis Visual & Prinsip UX Farmasi

**"Meja kerja apotek Bento Taktil Mode Terang yang terang-hangat seperti kertas etiket bersih, memakai warna pastel semantik sesuai golongan regulasi obat, kontrol timbul bergaya tombol fisik yang pasti saat disentuh, dan panel pendamping kaya informasi nyata tanpa angka karangan."**

### Prinsip Kenyamanan Operasional Apotek:
1. **Wajib Mode Terang Hangat (`#FDFDFB`)**: Tidak menggunakan putih murni `#FFFFFF` sebagai latar layar penuh agar tidak memantulkan silau lampu apotek selama shift 8+ jam, dan tidak menggunakan mode gelap agar kontras warna golongan obat (hijau/biru/merah) selalu akurat sesuai kemasan fisik obat di rak.
2. **Taktil Namun Tidak Ramai di Mata**: Bingkai luar kartu Bento, tombol aksi, dan tab aktif memakai garis tinta tegas (`1.5px–2px #18181B`) dengan bayangan padat terukur (`2px–3px offset #18181B`). Namun pembatas internal di dalam formulir atau rincian memakai garis lembut (`1px #E4E4E7`) agar mata apoteker/kasir tetap rileks.
3. **Warna Pastel Membawa Arti Keselamatan Farmasi**: Warna kartu bukan hiasan acak, melainkan penanda langsung golongan obat sehingga kasir dapat mengenali **Obat Keras (Wajib Resep)** dalam sepersekian detik sebelum menyerahkan obat.
4. **Kaya Elemen yang 100% Nyata (Anti-Slop)**: Mengambil kekayaan komponen visual dari `concept_bento_taktil_kaya_elemen.html` (*Tactile Top Bar*, *Category Filter Pills* dengan hitungan item, *Tactile Medicine Cards*, *Capsule Progress Tracks* berarsir diagonal, dan *Summary Boxes*), tetapi **seluruh angkanya dihitung langsung dari database SQLite lokal** tanpa satupun grafik/metrik fiktif.

---

## 2. Palet Warna Semantik (Mode Terang)

| Token | Hex | Peran pada Antarmuka Farmasi | Kontras Teks |
|---|---|---|---|
| `paper` (`canvas`) | `#FDFDFB` | Kanvas latar utama aplikasi (putih kertas hangat, anti-silau) | `#18181B` (`18.1:1`) |
| `card` (`surface`) | `#FFFFFF` | Permukaan panel Bento, dialog formulir, bilah navigasi atas, dan input | `#18181B` (`18.4:1`) |
| `canvasSubtle` | `#F4F4F0` | Latar trek kapsul, kotak sekunder, dan tombol nonaktif | `#18181B` (`16.7:1`) |
| `ink` (`textPrimary`) | `#18181B` | Teks utama, nominal harga, serta garis tepi & bayangan taktil | — |
| `inkMuted` (`textSecondary`) | `#52525B` | Barcode, rincian kemasan (`1 box = 10 strip`), lokasi rak, subjudul | `7.5:1` di atas `#FDFDFB` |
| `borderSubtle` | `#E4E4E7` | Garis pemisah internal yang tenang di dalam kartu/formulir | — |
| `mint` / `mintSoft` / `teal` | `#A7F3D0` / `#ECFDF5` / `#0F766E` | **Obat Bebas (`OB`)**, CTA utama `+ Tambah Obat` (teks `#18181B`), pil `Scanner BT Siap` | `#18181B` di `#A7F3D0` (`13.6:1`) |
| `sky` / `skySoft` / `cobalt` | `#BAE6FD` / `#F0F9FF` / `#0369A1` | **Bebas Terbatas (`BT`)**, tab menu aktif di Top Bar, kartu sediaan terpilih | `#18181B` di `#BAE6FD` (`13.1:1`) |
| `rose` / `roseSoft` / `crimson` | `#FECDD3` / `#FFF1F2` / `#BE123C` | **Obat Keras (`Rx`)**, kartu peringatan resep, antrean persetujuan & hapus | `#FFFFFF` di `#BE123C` (`6.29:1`) |
| `butter` / `butterSoft` / `amber` | `#FDE68A` / `#FFFBEB` / `#92400E` | **Suplemen (`SP`)**, pil `Offline · N antrean`, penanda `Non-Barcode` / cek harga | `#18181B` di `#FDE68A` (`15.2:1`) |
| `peach` / `peachSoft` / `terracotta` | `#FED7AA` / `#FFF7ED` / `#9A3412` | **Alat Kesehatan (`AK`)**, avatar inisial petugas aktif | `#18181B` di `#FED7AA` (`13.4:1`) |
| `lavender` / `lavenderSoft` / `plum` | `#E9D5FF` / `#FAF5FF` / `#6B21A8` | **Kosmetik (`KS`)** | `#6B21A8` di `#FAF5FF` (`7.8:1`) |

---

## 3. Tipografi, Sudut, & Kedalaman Taktil

- **Font UI & Nama Obat**: `Plus Jakarta Sans` (`500`–`800`), bulat-tegas dan mudah dibaca cepat.
- **Font Kode & Angka Sejajar**: `JetBrains Mono` / `FontFeature.tabularFigures()` untuk barcode, kode internal (`APT-YYMMDD-NNNN`), kode rak (`Rak A-01`), PIN, dan seluruh nominal Rupiah.
- **Hierarki Sudut (Radius)**:
  - Panel Bento & Kartu Sediaan Obat: `16px`–`20px`
  - Kontrol Input, Tombol Aksi, Kotak Kode Golongan (`OB`/`Rx`), & Tombol Keypad PIN: `12px`–`14px`
  - Lencana `WAJIB RESEP` & Rak: `6px`–`8px`
  - Pil Filter Kategori & Indikator Status Top Bar: `999px` (pil penuh)
- **Bayangan Taktil (`BoxShadow`)**:
  - `tactileShadow`: `Offset(3, 3), blurRadius: 0, color: #18181B` (panel Bento utama & kartu menonjol)
  - `tactileShadowSm`: `Offset(2, 2), blurRadius: 0, color: #18181B` (tombol taktil, tab aktif, input pencarian, kartu item)
  - Interaksi tekan: saat ditekan jari, kartu/tombol bergeser `Offset(1.5, 1.5)` dan bayangan mengecil ke `Offset(1, 1)` sehingga terasa empuk dan responsif seperti tombol fisik.

---

## 4. Arsitektur Layar Minggu 1

1. **Layar Masuk PIN Petugas (Mode Terang Bento Taktil)**:
   - Kartu identitas `Apotek Sehat` hangat dengan pilihan kartu petugas (`Pak Budi · Pemilik`, `Rina · Pegawai`, `Dodi · Pegawai`) beravatar pastel (`peach`, `mint`, `sky`) dan border taktil saat terpilih, berdampingan dengan **Tactile PIN Keypad** berukuran sentuh besar (`>= 60px`) di atas kanvas `#FDFDFB`.
2. **Tactile Top Navigation Bar (Tablet `>= 720px`) & Bottom Bar (HP `< 720px`)**:
   - Mengikuti `concept_bento_taktil_kaya_elemen.html`: Logo kotak `mint` ber-border `ink`, judul `Apotek Sehat · Outlet Utama`, deretan tab navigasi pil taktil (`Katalog`, `Supplier / PBF`, `Pengguna & PIN`, serta penanda jadwal jujur `Stok & ED · Mg 2` dan `Kasir · Mg 4`), pil `Scanner BT Siap`, pil status sinkronisasi lokal/outbox, dan profil petugas aktif dengan tombol keluar/ganti petugas.
3. **Pusat Katalog & Pantauan Obat (Workspace Bento 2 Kolom di Tablet Lebar)**:
   - **Header Komando**: Sapaan petugas + total sediaan terdaftar, kolom cari taktil (`Cari obat, rak, atau scan barcode...`), tombol `Scan Kamera`, dan tombol utama `+ Tambah Obat` (`mint`).
   - **Baris Pil Filter Golongan**: `Semua (N)`, `Obat Bebas · N`, `Bebas Terbatas · N`, `Obat Keras · N`, `Suplemen · N`, `Alkes · N`, plus filter cepat `Non-Barcode · N`.
   - **Kolom Kiri — Daftar Kartu Sediaan Obat Taktil**: Kartu berwarna lembut sesuai golongan (`mintSoft`, `roseSoft`, `skySoft`, `butterSoft`, `peachSoft`), kotak kode `48x48` (`OB`, `Rx`, `SP`, `BT`, `AK`), lencana `WAJIB RESEP` hitam/merah kontras tinggi untuk obat keras, lokasi rak, isi per box, batas stok minimum, harga jual per strip, dan tombol aksi cepat.
   - **Kolom Kanan — Bento Operasional Farmasi Nyata**:
     - *Panel Komposisi & Kesiapan Katalog*: 3 kotak ringkasan taktil (`Total Sediaan`, `Wajib Resep`, `Non-Barcode`) + *Capsule Progress Tracks* berarsir diagonal (`stripe-pattern`) yang memvisualisasikan komposisi katalog nyata per golongan.
     - *Panel Inspeksi Cepat Sediaan & Barcode*: Menampilkan detail lengkap obat yang sedang dipilih atau baru dipindai scanner (barcode/kode internal, konversi box ke strip, harga beli terakhir, margin %, harga jual per strip & per box, status `Perlu Cek Harga`, serta tombol `Ubah Data` & `Hapus`).
4. **Master Supplier / PBF & Kelola Pengguna + Persetujuan**:
   - Mengikuti bahasa visual Bento Taktil yang sama: kartu PBF dengan lencana termin (`Tunai` / `Tempo N Hari`), kontak WhatsApp, ringkasan komposisi termin PBF di panel kanan, serta halaman Pengguna & Persetujuan Pemilik (termasuk persetujuan hapus master via PIN Pemilik langsung di tablet atau antrean persetujuan).
