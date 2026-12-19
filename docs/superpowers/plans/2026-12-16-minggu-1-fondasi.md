# Minggu 1 Apotek SuperApp Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Membangun fondasi Minggu 1 Apotek SuperApp (proyek Flutter offline-first, skema drift SQLite + migrasi SQL Supabase + RLS, utilitas Rupiah & harga, login PIN per pengguna, master obat dengan scan barcode kamera + scanner HID, serta master supplier).

**Architecture:** Aplikasi tunggal Flutter (`apotek_app/`) berarsitektur offline-first: UI Riverpod memanggil Repository yang menulis perubahan ke database lokal Drift (SQLite) dan antrian `outbox` dalam satu transaksi atomik. Setiap ID menggunakan UUID v4 yang dibuat di perangkat, uang disimpan sebagai `int` rupiah, dan stok disimpan dalam satuan dasar (`strip`). Tampilan responsif menyesuaikan layar tablet (sidebar navigasi) dan HP (bottom navigation) mengacu pada `docs/mockup/mockup.html`.

**Tech Stack:** Flutter 3.41 / Dart 3.11, `flutter_riverpod`, `go_router`, `drift` + `drift_flutter` + `sqlite3_flutter_libs`, `uuid`, `crypto`, `mobile_scanner`, `supabase_flutter` (konfigurasi siap sambung, tetap jalan penuh saat offline), `intl`.

**Spec:** `AGENTS.md`, `docs/rancangan_dan_sop.md`, `docs/rencana_teknis.md`, `docs/rencana_pembangunan.md`, `docs/mockup/mockup.html`

## Global Constraints

- Bahasa komunikasi & seluruh teks antarmuka pengguna: Bahasa Indonesia sederhana, non-teknis.
- Semua ID bertipe `String` UUID v4 yang dibuat di perangkat.
- Uang wajib bertipe `int` rupiah; stok wajib bertipe `int` satuan dasar (`strip`). Dilarang menggunakan `double` untuk uang atau stok.
- Stok hanya berubah lewat `mutasi_stok` (append-only); tabel `produk` TIDAK menyimpan kolom jumlah stok langsung.
- Transaksi final tidak pernah dihapus; hapus master data menggunakan soft delete (`deleted_at`) dan wajib melewati mekanisme `persetujuan` (atau otorisasi pemilik).
- Setiap tabel sinkronisasi memiliki `outlet_id`, `created_by`, `created_at`, `updated_at`, `deleted_at`.
- Setiap perubahan data lokal wajib ditulis ke tabel utama DAN tabel `outbox` dalam satu transaksi database.
- Margin default per golongan: `bebas` 15%, `bebas_terbatas` 15%, `keras` 20%, `alkes` 25%, `kosmetik` 25%, `suplemen` 25%, `lainnya` 15%.
- Batas diskon tanpa persetujuan: 5%; modal awal laci standar: Rp300.000; peringatan ED: `[6, 3]` bulan.
- Rumus harga jual: `bulatkanKe500(hargaBeliTerakhir * (100 + marginPersen) ~/ 100)` dengan aritmetika integer/pembulatan ke kelipatan Rp500 terdekat.
- Warna & gaya visual sesuai `docs/mockup/mockup.html`: Hijau utama `#0F766E`, Hijau aksen `#14B8A6`, Latar `#F1F5F9`, Kartu `#FFFFFF`, Teks `#0F172A`, Abu `#64748B`, Merah `#DC2626`, Kuning `#D97706`.

## Review Focus

1. **Pembulatan harga jual tanpa floating-point drift**: `hitungHargaJual(hargaBeli, marginPersen)` tidak boleh meleset karena `double` (misal harga beli Rp3.333 dengan margin 15% harus dihitung deterministik dan dibulatkan ke Rp500 terdekat; Rp0 atau negatif ditolak dengan `ArgumentError`).
2. **Barcode kosong vs duplikat**: Obat tanpa barcode pabrikan boleh dikosongkan (`barcode = null`) atau dibuatkan kode internal unik, tetapi dua obat aktif di outlet yang sama tidak boleh memakai `barcode` non-kosong yang sama.
3. **Scanner Bluetooth HID di tablet**: Scanner fisik mengirim karakter cepat diakhiri `Enter` tanpa fokus harus selalu mengetik manual; layar produk dan listener global HID harus menangkap rentetan tombol cepat + `Enter` dengan bersih dan membedakannya dari ketikan biasa di kolom pencarian.
4. **Keamanan PIN & percobaan salah**: PIN disimpan sebagai hash SHA-256 dengan salt (`outlet_id` + `pengguna_id`), tidak pernah disimpan teks polos, wajib 4–6 digit angka, dan salah PIN menampilkan pesan jelas tanpa merusak sesi perangkat.
5. **Penghapusan master obat/supplier**: Pegawai biasa tidak boleh langsung menghapus produk/supplier; aksi hapus oleh pegawai membuat baris `persetujuan` berstatus `menunggu` (atau meminta verifikasi PIN Pemilik secara offline), dan tercatat di `log_aktivitas` + `outbox`.

---

### Task 1: Inisialisasi Proyek Flutter, Struktur Folder, Skema Drift & Migrasi Supabase (Arsitek & Database)

**Files:**
- Create: `apotek_app/pubspec.yaml`
- Create: `apotek_app/analysis_options.yaml`
- Create: `apotek_app/lib/core/constants/app_constants.dart`
- Create: `apotek_app/lib/core/db/tables.dart`
- Create: `apotek_app/lib/core/db/app_database.dart`
- Create: `apotek_app/lib/core/db/app_database.g.dart` (via `build_runner`)
- Create: `apotek_app/lib/core/db/seed_data.dart`
- Create: `apotek_app/lib/core/supabase/supabase_config.dart`
- Create: `supabase/migrations/20261216000001_initial_schema_and_rls.sql`
- Test: `apotek_app/test/core/db/app_database_test.dart`

**Interfaces:**
- Produces:
  - `AppDatabase` (Drift database dengan konstruktor default dan `AppDatabase.forTesting(QueryExecutor)`)
  - Tabel Drift lengkap sesuai `docs/rencana_teknis.md` Bab 3: `Outlets`, `Penggunas`, `Pengaturans`, `Suppliers`, `Produks`, `Batchs`, `MutasiStoks`, `PurchaseOrders`, `PoItems`, `Penerimaans`, `PenerimaanItems`, `Hutangs`, `Shifts`, `Penjualans`, `PenjualanItems`, `Reseps`, `Pengeluarans`, `StokOpnames`, `OpnameItems`, `Persetujuans`, `LogAktivitass`, `Outboxs`
  - Helper transaksi `AppDatabase.runWithOutbox({required String tabel, required String op, required String recordId, required Map<String, dynamic> payload, required Future<void> Function() action})`
  - `GolonganObat` enum (`bebas`, `bebasTerbatas`, `keras`, `alkes`, `suplemen`, `kosmetik`, `lainnya`) beserta label Bahasa Indonesia, `defaultMarginPersen`, dan `defaultWajibResep` (`true` untuk `keras`)
  - `PeranPengguna` enum (`pemilik`, `pegawai`)
  - `SeedData.ensureInitialData(AppDatabase db)` yang mengisi 1 outlet default ("Apotek Sehat"), pengaturan default (modal Rp300.000, batas diskon 5%, margin golongan JSON, peringatan ED `[6,3]`), pengguna awal (`Pak Budi` pemilik PIN `123456`, `Rina` pegawai PIN `111111`, `Dodi` pegawai PIN `222222`), contoh supplier PBF, dan contoh produk awal bila database masih kosong.

- [ ] **Step 1: Buat proyek Flutter `apotek_app` dan konfigurasi `pubspec.yaml`**
  Pasang paket: `flutter_riverpod`, `go_router`, `drift`, `drift_flutter`, `sqlite3_flutter_libs`, `path_provider`, `path`, `uuid`, `crypto`, `mobile_scanner`, `supabase_flutter`, `intl`, `shared_preferences`; dev_dependencies: `drift_dev`, `build_runner`, `sqlite3`, `flutter_test`, `flutter_lints`.
- [ ] **Step 2: Tulis unit test database yang gagal dulu di `apotek_app/test/core/db/app_database_test.dart`**
  Uji pembuatan database in-memory (`NativeDatabase.memory()`), `SeedData.ensureInitialData`, penulisan atomik ke tabel + `outbox`, constraint unik barcode aktif, serta larangan menghapus `mutasi_stok`.
- [ ] **Step 3: Implementasikan `tables.dart`, `app_database.dart`, `seed_data.dart`, dan jalankan `dart run build_runner build --delete-conflicting-outputs`**
  Pastikan semua kolom uang dan qty memakai `IntColumn`, semua ID `TextColumn` UUID, waktu `DateTimeColumn`, tanpa satupun `RealColumn` untuk uang/stok.
- [ ] **Step 4: Tulis migrasi SQL lengkap + RLS di `supabase/migrations/20261216000001_initial_schema_and_rls.sql`**
  Cakup seluruh tabel sesuai `docs/rencana_teknis.md` Bab 3 dengan tipe `uuid`, `bigint`/`integer` untuk rupiah & qty, trigger/aturan append-only pada `mutasi_stok` (tolak `UPDATE`/`DELETE`), fungsi helper `current_outlet_id()`, RLS policy per `outlet_id`, dan RPC `sync_push(items jsonb)`.
- [ ] **Step 5: Verifikasi `flutter test test/core/db/app_database_test.dart` lulus dan `flutter analyze` bersih**

---

### Task 2: Utilitas Rupiah, Perhitungan Harga, Keamanan PIN, serta Repositori Auth, Produk & Supplier (Logika Bisnis)

**Files:**
- Create: `apotek_app/lib/core/utils/rupiah_utils.dart`
- Create: `apotek_app/lib/core/utils/harga_calculator.dart`
- Create: `apotek_app/lib/core/utils/pin_hasher.dart`
- Create: `apotek_app/lib/core/utils/barcode_hid_buffer.dart`
- Create: `apotek_app/lib/core/providers/database_provider.dart`
- Create: `apotek_app/lib/features/auth/data/auth_repository.dart`
- Create: `apotek_app/lib/features/auth/providers/auth_providers.dart`
- Create: `apotek_app/lib/features/produk/data/produk_repository.dart`
- Create: `apotek_app/lib/features/produk/data/supplier_repository.dart`
- Create: `apotek_app/lib/features/produk/providers/produk_providers.dart`
- Create: `apotek_app/lib/features/produk/providers/supplier_providers.dart`
- Test: `apotek_app/test/core/utils/rupiah_and_harga_test.dart`
- Test: `apotek_app/test/core/utils/pin_and_hid_test.dart`
- Test: `apotek_app/test/features/auth/auth_repository_test.dart`
- Test: `apotek_app/test/features/produk/produk_and_supplier_repository_test.dart`

**Interfaces:**
- Consumes: `AppDatabase`, tabel Drift, `GolonganObat`, `PeranPengguna` dari Task 1.
- Produces:
  - `RupiahUtils.format(int nominal, {bool pakaiSimbol = true})` → `"Rp53.500"`, `"-Rp15.000"`; `RupiahUtils.parseDigits(String input)` → `int`
  - `HargaCalculator.bulatkanKe500(int nominal)` (pembulatan ke kelipatan 500 terdekat, >= 250 naik ke 500)
  - `HargaCalculator.hitungHargaJual({required int hargaBeliPerSatuan, required int marginPersen})` (murni integer: `((hargaBeliPerSatuan * (100 + marginPersen)) + 50) ~/ 100` lalu `bulatkanKe500`)
  - `HargaCalculator.perluCekHarga({required int hargaBeliLama, required int hargaBeliBaru})` → `hargaBeliBaru > hargaBeliLama`
  - `PinHasher.hashPin({required String pin, required String penggunaId, required String outletId})` & `PinHasher.isValidFormat(String pin)` (4–6 digit angka)
  - `BarcodeHidBuffer` (mengumpulkan event tombol cepat <= 60 ms antar karakter yang diakhiri `Enter` dengan panjang >= 4 karakter menjadi callback scan barcode)
  - `AuthRepository`: daftar pengguna aktif per outlet, `verifyPin(penggunaId, pin)`, `verifyOwnerPin(outletId, pin)`, tambah/ubah pengguna + PIN (khusus pemilik), catat `log_aktivitas` saat login/keluar.
  - `ProdukRepository`: stream/list produk aktif (filter pencarian nama/barcode/rak & golongan), `findByBarcode(String barcode)`, `generateInternalBarcode()`, `createProduk(...)`, `updateProduk(...)`, `deleteProduk(..., {required Pengguna actor, String? ownerPin, String? alasan})` (bila `actor` adalah pemilik atau `ownerPin` valid → soft delete + log + outbox + persetujuan `disetujui` metode `pin`; bila pegawai tanpa PIN pemilik → buat baris `persetujuan` berstatus `menunggu` dan kembalikan status menunggu persetujuan).
  - `SupplierRepository`: stream/list supplier aktif + pencarian, `createSupplier(...)`, `updateSupplier(...)`, `deleteSupplier(...)` dengan aturan persetujuan & outbox yang sama.

- [ ] **Step 1: Tulis unit test TDD untuk `RupiahUtils`, `HargaCalculator`, `PinHasher`, dan `BarcodeHidBuffer`**
  Uji nilai batas pembulatan 500 (0, 249→0, 250→500, 4251→4500, 3333 margin 15%→4000), format negatif `−Rp15.000`/`-Rp15.000`, validasi PIN non-angka/kurang dari 4 digit, dan deteksi scan HID vs ketikan lambat manusia.
- [ ] **Step 2: Implementasikan seluruh utilitas sampai tes utilitas lulus**
- [ ] **Step 3: Tulis unit test TDD untuk `AuthRepository`, `ProdukRepository`, dan `SupplierRepository`**
  Uji login PIN benar/salah, pembuatan produk menulis `produks` + `outbox` + `log_aktivitas`, tolak barcode duplikat pada produk aktif, mengizinkan barcode baru jika produk lama sudah soft-deleted, serta alur hapus produk oleh pegawai (membuat `persetujuan` menunggu) vs dengan PIN pemilik (langsung soft-delete + tercatat `metode: 'pin'`).
- [ ] **Step 4: Implementasikan repositori dan provider Riverpod (`auth_providers.dart`, `produk_providers.dart`, `supplier_providers.dart`)**
- [ ] **Step 5: Jalankan seluruh unit test dan `flutter analyze` hingga bersih**

---

### Task 3: Tema Visual, Navigasi Responsif, Layar Login PIN, Master Obat (Scan Kamera + HID) & Master Supplier (UI/UX)

**Files:**
- Create: `apotek_app/lib/app/theme/app_theme.dart`
- Create: `apotek_app/lib/app/router/app_router.dart`
- Create: `apotek_app/lib/app/widgets/app_shell.dart`
- Create: `apotek_app/lib/app/widgets/owner_pin_dialog.dart`
- Create: `apotek_app/lib/features/auth/presentation/pin_login_screen.dart`
- Create: `apotek_app/lib/features/auth/presentation/kelola_pengguna_screen.dart`
- Create: `apotek_app/lib/features/produk/presentation/produk_list_screen.dart`
- Create: `apotek_app/lib/features/produk/presentation/produk_form_dialog.dart`
- Create: `apotek_app/lib/features/produk/presentation/barcode_scanner_sheet.dart`
- Create: `apotek_app/lib/features/produk/presentation/supplier_list_screen.dart`
- Create: `apotek_app/lib/features/produk/presentation/supplier_form_dialog.dart`
- Modify: `apotek_app/lib/main.dart`
- Test: `apotek_app/test/widget_test.dart`

**Interfaces:**
- Consumes: Provider & Repository dari Task 1 & Task 2.
- Produces:
  - `ApotekSuperApp` root widget (`ProviderScope` + `MaterialApp.router`)
  - Tema warna & komponen identik `docs/mockup/mockup.html` (Top bar hijau `#0F766E` dengan nama apotek, nama pengguna aktif & peran, indikator status sinkronisasi/antrian outbox offline; sidebar kiri di layar lebar >= 720px untuk Tablet; bottom nav di layar sempit < 720px untuk HP).
  - `PinLoginScreen`: pilih kartu pegawai/pemilik + numpad PIN besar yang nyaman disentuh di tablet kasir + dukungan ketik keyboard.
  - `ProdukListScreen`:
    - Kolom pencarian instan ("Scan barcode atau ketik nama obat…"), tombol **Scan Kamera**, tombol **+ Tambah Obat**, filter golongan, serta listener **Scanner Bluetooth HID** aktif otomatis (bila barcode ditemukan → buka detail/edit obat; bila belum terdaftar → langsung tawarkan tambah obat baru dengan barcode terisi otomatis!).
    - Tabel/kartu produk menampilkan nama obat, barcode, badge golongan (`WAJIB RESEP` merah untuk obat keras), konversi satuan (`1 box = N strip`), stok minimum, rak, dan harga jual dalam Rupiah.
  - `ProdukFormDialog`: input barcode (+ tombol scan kamera & tombol "Buat Kode Internal" bagi barang tanpa barcode), nama obat, golongan (otomatis mengisi margin default & centang wajib resep jika obat keras), satuan dasar (`strip`), isi per box, stok minimum (dalam strip), simulasi kalkulator harga beli → harga jual otomatis (dibulatkan ke Rp500) atau isi harga jual manual, lokasi rak.
  - `SupplierListScreen` & `SupplierFormDialog`: daftar PBF/supplier, nomor WhatsApp, termin pembayaran (hari), tambah/ubah/hapus (dengan dialog PIN pemilik atau kirim permintaan persetujuan).
  - `KelolaPenggunaScreen`: kelola daftar pegawai/pemilik & ganti PIN (khusus Pemilik) + placeholder informatif untuk menu Minggu 2–6 agar navigasi tablet utuh sesuai mockup.

- [ ] **Step 1: Bangun `app_theme.dart`, `app_shell.dart`, `owner_pin_dialog.dart`, dan `app_router.dart`**
- [ ] **Step 2: Bangun `pin_login_screen.dart` dan `kelola_pengguna_screen.dart`**
- [ ] **Step 3: Bangun `barcode_scanner_sheet.dart` (`mobile_scanner` + input simulasi manual untuk uji di emulator tanpa kamera), `produk_form_dialog.dart`, dan `produk_list_screen.dart` (dengan integrasi `BarcodeHidBuffer`)**
- [ ] **Step 4: Bangun `supplier_list_screen.dart`, `supplier_form_dialog.dart`, dan sambungkan `main.dart`**
- [ ] **Step 5: Tulis widget test `apotek_app/test/widget_test.dart` yang menguji alur penuh: buka aplikasi → pilih pengguna → login PIN → masuk daftar obat → cari & tambah obat baru → pindah ke daftar supplier → tambah supplier**
- [ ] **Step 6: Verifikasi `flutter test` lulus dan `flutter analyze` bersih**

---

### Task 4: Pemeriksaan QA, Code Review, & Pembaruan Dokumentasi (QA & Dokumentasi)

**Files:**
- Modify: `docs/rencana_teknis.md` (perbarui status Minggu 1 bila perlu tanpa mengubah keputusan bisnis)
- Create: `docs/panduan_demo_minggu_1.md`

- [ ] **Step 1: Jalankan subagent QA & Review independen terhadap seluruh kode `apotek_app/` dan `supabase/`**
  Periksa kepatuhan terhadap `AGENTS.md` (tidak ada `double` untuk uang/stok, semua ID UUID, `mutasi_stok` append-only, aksi hapus lewat `persetujuan`, outbox tercatat, kualitas UI/UX Bahasa Indonesia sesuai mockup).
- [ ] **Step 2: Perbaiki setiap temuan Critical/Important dari QA dan pastikan `flutter analyze` + `flutter test` hijau 100%**
- [ ] **Step 3: Susun panduan singkat non-teknis `docs/panduan_demo_minggu_1.md` untuk pemilik mencoba hasil Minggu 1**
