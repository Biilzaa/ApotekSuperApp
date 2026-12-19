# AGENTS.md: Apotek SuperApp

Aplikasi manajemen apotek (stok, pembelian, kasir, kas, persetujuan pemilik) untuk **1 outlet**, Android tablet + HP pemilik, offline-first.
Bahasa komunikasi dengan pemilik: **Bahasa Indonesia, sederhana, non-teknis**.

## Sumber Kebenaran (baca sebelum bekerja)
1. `docs/rancangan_dan_sop.md`: keputusan bisnis, modul, SOP, parameter final
2. `docs/rencana_teknis.md`: teknologi, arsitektur, skema data, aturan bisnis
3. `docs/rencana_pembangunan.md`: tahapan & sprint mingguan
4. `docs/mockup/mockup.html`: acuan tampilan

Jangan mengubah keputusan di dokumen tersebut tanpa persetujuan pemilik. Jika ada konflik, tanyakan.

## Aturan Teknis yang Tidak Boleh Dilanggar
- Flutter (Android) + drift/SQLite + Supabase. Semua ID UUID.
- Uang = `int` rupiah. Stok = satuan dasar (strip). Tidak ada `double` untuk uang/stok.
- Stok hanya berubah lewat `mutasi_stok` (append-only). Transaksi final tidak dihapus.
- Aksi sensitif (batal, ubah harga, diskon > 5%, opname, hapus master, PO) wajib lewat `persetujuan`.
- Setiap aturan bisnis inti wajib punya unit test sebelum dianggap selesai.

## Tim Agent & Skill per Peran

| Peran | Tanggung jawab | Skill wajib |
|---|---|---|
| **Koordinator** | Memecah tugas, membagi ke subagent, menggabungkan hasil, melapor ke pemilik | `using-superpowers`, `in-your-own-words`, `writing-plans`, `subagent-driven-development`, `dispatching-parallel-agents` |
| **Arsitek & Database** | Struktur proyek, skema drift & Supabase, RLS, sinkronisasi | `superior-architecture`, `superior-database`, `superior-reliability`, `superior-api-security`, `app-quality-standard` |
| **Logika Bisnis** | FEFO, harga + margin, kas shift, saran belanja, persetujuan | `superior-logic`, `test-driven-development`, `karpathy-guidelines`, `superior-lean` |
| **UI/UX** | Layar Flutter sesuai mockup, tablet & HP | `superior-ux`, `superior-ui`, `antislop`, `antislop-ui`, `antislop-layoutmobile`, `antislop-human`, `antislop-copywriting`, `superior-responsive`, `superior-accessibility`, `break-ui`, plugin `godly-mcp` (inspirasi) |
| **QA & Review** | Tes, debugging, code review sebelum demo | `superior-testing`, `systematic-debugging`, `superior-debugging`, `superior-code-review`, `requesting-code-review`, `verification-before-completion` |
| **Dokumentasi & Bisnis** | Dokumen pemilik, SOP cetak, template Excel, analisis biaya | `superior-docs`, `doc-coauthoring`, `docx`, `xlsx`, `pdf`, `founder-ops`, `founder-cfo`, `founder-competitors` |

Plugin pendukung untuk semua peran: `agy-fast` (pencarian/edit/cek build terbatch), `pilah` (analisis dampak perubahan lintas file).

## Alur Kerja Setiap Sprint

```
Koordinator: baca dokumen → rencana sprint (writing-plans)
   ↓ bagi tugas independen secara paralel
Arsitek/DB ─┐
Logika ─────┼→ masing-masing: TDD → implementasi → verifikasi lokal
UI/UX ──────┘
   ↓
QA & Review: code review + tes + flutter analyze
   ↓
Koordinator: gabungkan, demo ke pemilik, perbarui docs (superior-docs)
```

## Definisi Selesai
- `flutter analyze` bersih, `flutter test` lulus
- Fitur sesuai dokumen rancangan & mockup
- Sudah direview oleh peran QA
- Ringkasan untuk pemilik dalam Bahasa Indonesia non-teknis
