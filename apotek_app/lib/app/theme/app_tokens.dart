import 'package:flutter/material.dart';

/// Token desain semantik Apotek SuperApp sesuai `DESIGN.md`
/// (Sistem Visual Bento Taktil Farmasi · Mode Terang).
///
/// Dirancang dengan latar kertas etiket hangat (`#FDFDFB`) yang tidak
/// menyilaukan mata selama shift 8+ jam, garis tinta taktil tegas (`#18181B`),
/// palet pastel semantik golongan regulasi obat, serta keterbacaan nominal
/// Rupiah dan kode dengan angka sejajar lurus (`tabularFigures`).
class AppTokens {
  AppTokens._();

  // ---------------------------------------------------------------------------
  // Token Eksplisit Bento Taktil Farmasi (`concept_bento_taktil_kaya_elemen.html`)
  // ---------------------------------------------------------------------------

  /// Kanvas latar utama aplikasi (putih kertas hangat, anti-silau, kontras 18.1:1).
  static const Color paper = Color(0xFFFDFDFB);

  /// Teks utama, nominal harga, serta garis tepi dan bayangan taktil (`#18181B`).
  static const Color ink = Color(0xFF18181B);

  /// Teks sekunder untuk barcode, isi kemasan, lokasi rak, dan subjudul (`7.5:1`).
  static const Color inkMuted = Color(0xFF52525B);

  /// Obat Bebas (`OB`) dan tombol aksi utama (`+ Tambah Obat`).
  static const Color mint = Color(0xFFA7F3D0);
  static const Color mintSoft = Color(0xFFECFDF5);
  static const Color teal = Color(0xFF0F766E);

  /// Obat Bebas Terbatas (`BT`), tab navigasi aktif, dan kartu terpilih.
  static const Color sky = Color(0xFFBAE6FD);
  static const Color skySoft = Color(0xFFF0F9FF);
  static const Color cobalt = Color(0xFF0369A1);

  /// Suplemen (`SP`), indikator antrean offline, dan penanda non-barcode.
  static const Color butter = Color(0xFFFDE68A);
  static const Color butterSoft = Color(0xFFFFFBEB);
  static const Color amber = Color(0xFF92400E);

  /// Alat Kesehatan (`AK`) dan avatar inisial petugas aktif.
  static const Color peach = Color(0xFFFED7AA);
  static const Color peachSoft = Color(0xFFFFF7ED);
  static const Color terracotta = Color(0xFF9A3412);

  /// Obat Keras (`Rx`), peringatan wajib resep, dan antrean persetujuan hapus.
  static const Color rose = Color(0xFFFECDD3);
  static const Color roseSoft = Color(0xFFFFF1F2);
  static const Color crimson = Color(0xFFBE123C);

  /// Kosmetik (`KS`).
  static const Color lavender = Color(0xFFE9D5FF);
  static const Color lavenderSoft = Color(0xFFFAF5FF);
  static const Color plum = Color(0xFF6B21A8);

  // ---------------------------------------------------------------------------
  // Palet Kanvas & Permukaan (Kompatibel Penuh dengan Seluruh Widget)
  // ---------------------------------------------------------------------------

  /// Latar utama aplikasi Mode Terang Bento Taktil (`#FDFDFB`).
  static const Color canvas = paper;

  /// Latar trek kapsul, kotak sekunder, dan kontrol nonaktif (`#F4F4F0`).
  static const Color canvasSubtle = Color(0xFFF4F4F0);

  /// Latar default kolom input sebelum fokus (`#FFFFFF`).
  static const Color inputFill = Color(0xFFFFFFFF);

  /// Permukaan bersih untuk panel Bento, dialog formulir, top bar, dan input.
  static const Color surface = Color(0xFFFFFFFF);

  /// Permukaan saat kursor berada di atas kartu atau tombol interaktif.
  static const Color surfaceHover = Color(0xFFF7F7F3);

  /// Permukaan gelap kontras tinggi (untuk snackbar mengambang & overlay kamera).
  static const Color surfaceDark = Color(0xFF18181B);

  /// Permukaan gelap tingkat lanjut di atas [surfaceDark].
  static const Color surfaceDarkElevated = Color(0xFF27272A);

  // ---------------------------------------------------------------------------
  // Identitas Merek Apotek (Pharmacy Teal & Tactile Mint)
  // ---------------------------------------------------------------------------

  /// Warna aksen hijau farmasi tua (kontras teks putih 5.47:1, lulus WCAG AA).
  static const Color primary = teal;

  /// Warna aksen hijau farmasi saat ditekan (`#115E59`).
  static const Color primaryPressed = Color(0xFF115E59);

  /// Latar aksen lembut hijau mint (`#ECFDF5`).
  static const Color primarySoft = mintSoft;

  /// Garis tepi aksen hijau mint (`#A7F3D0`).
  static const Color primaryBorder = mint;

  /// Bingkai fokus aktif dan pemindai kamera barcode (`#14B8A6`).
  static const Color accentMint = Color(0xFF14B8A6);

  // ---------------------------------------------------------------------------
  // Tipografi & Garis Pemisah
  // ---------------------------------------------------------------------------

  /// Teks utama: judul, nama obat, dan nominal harga (`#18181B`, kontras 18.1:1).
  static const Color textPrimary = ink;

  /// Teks pendukung: barcode, isi kemasan, lokasi rak, dan label formulir (`7.5:1`).
  static const Color textSecondary = inkMuted;

  /// Teks petunjuk (placeholder) kontras aman WCAG AA (`>= 5.1:1` di atas putih).
  static const Color textMuted = Color(0xFF63636E);

  /// Teks utama di atas permukaan gelap [surfaceDark].
  static const Color textOnDark = Color(0xFFFDFDFB);

  /// Teks sekunder di atas permukaan gelap [surfaceDark].
  static const Color textOnDarkMuted = Color(0xFFD4D4D8);

  /// Garis pemisah internal yang tenang di dalam kartu/formulir (`1px #E4E4E7`).
  static const Color borderSubtle = Color(0xFFE4E4E7);

  /// Garis tepi menengah untuk elemen sekunder (`#D4D4D8`).
  static const Color borderStrong = Color(0xFFD4D4D8);

  // ---------------------------------------------------------------------------
  // Status Keselamatan Obat & Operasional (Lulus Kontras WCAG AA >= 4.5:1)
  // ---------------------------------------------------------------------------

  /// Warna bahaya solid (`#BE123C`, kontras teks putih 6.29:1).
  static const Color danger = crimson;

  /// Warna teks bahaya di atas [dangerSoft] (`#BE123C`, kontras 6.0:1).
  static const Color dangerText = crimson;

  /// Latar lembut untuk Obat Keras, peringatan kedaluwarsa, dan pesan gagal.
  static const Color dangerSoft = roseSoft;

  /// Garis tepi untuk permukaan [dangerSoft].
  static const Color dangerBorder = rose;

  /// Warna aksen peringatan untuk status offline, antrean sinkron, & ED dekat.
  static const Color warning = Color(0xFFB45309);

  /// Warna teks peringatan kontras tinggi di atas [warningSoft] (`#92400E`).
  static const Color warningText = amber;

  /// Latar lembut untuk status offline, stok menipis, dan golongan suplemen.
  static const Color warningSoft = butterSoft;

  /// Garis tepi untuk permukaan [warningSoft].
  static const Color warningBorder = butter;

  /// Warna aksen berhasil, status tersinkron, dan Obat Bebas (`#0F766E`).
  static const Color success = teal;

  /// Latar lembut untuk Obat Bebas dan indikator tersinkron (`#ECFDF5`).
  static const Color successSoft = mintSoft;

  /// Garis tepi untuk permukaan [successSoft] (`#A7F3D0`).
  static const Color successBorder = mint;

  /// Warna aksen informasi klinis dan Obat Bebas Terbatas (`#0369A1`).
  static const Color info = cobalt;

  /// Latar lembut untuk Obat Bebas Terbatas dan catatan informasi (`#F0F9FF`).
  static const Color infoSoft = skySoft;

  /// Garis tepi untuk permukaan [infoSoft] (`#BAE6FD`).
  static const Color infoBorder = sky;

  /// Warna teks semantik untuk golongan Kosmetik di atas [cosmeticSoft] (`7.8:1`).
  static const Color cosmetic = plum;

  /// Latar lembut untuk golongan Kosmetik (`#FAF5FF`).
  static const Color cosmeticSoft = lavenderSoft;

  /// Garis tepi untuk golongan Kosmetik (`#E9D5FF`).
  static const Color cosmeticBorder = lavender;

  // ---------------------------------------------------------------------------
  // Skala Sudut (Radius) & Ketebalan Garis Taktil (`DESIGN.md` Bab 3)
  // ---------------------------------------------------------------------------

  /// Ketebalan standar garis tepi tinta Bento Taktil (`1.8px`).
  static const double tactileBorderWidth = 1.8;

  /// Radius panel Bento, kartu sediaan obat, dan dialog (`18px`).
  static const double cardRadius = 18.0;

  /// Radius tombol aksi, numpad PIN, kotak golongan, dan kolom input (`12px`).
  static const double controlRadius = 12.0;

  /// Radius lencana status obat, `WAJIB RESEP`, dan lokasi rak (`8px`).
  static const double badgeRadius = 8.0;

  /// Radius pil penuh untuk chip filter golongan dan indikator status (`999px`).
  static const double pillRadius = 999.0;

  static const BorderRadius cardBorderRadius = BorderRadius.all(
    Radius.circular(cardRadius),
  );
  static const BorderRadius controlBorderRadius = BorderRadius.all(
    Radius.circular(controlRadius),
  );
  static const BorderRadius badgeBorderRadius = BorderRadius.all(
    Radius.circular(badgeRadius),
  );
  static const BorderRadius pillBorderRadius = BorderRadius.all(
    Radius.circular(pillRadius),
  );

  // ---------------------------------------------------------------------------
  // Skala Spasi, Ukuran Sentuh & Breakpoint Responsif
  // ---------------------------------------------------------------------------

  static const double space2xs = 4.0;
  static const double spaceXs = 8.0;
  static const double spaceSm = 12.0;
  static const double spaceMd = 16.0;
  static const double spaceLg = 20.0;
  static const double spaceXl = 24.0;
  static const double space2xl = 32.0;
  static const double space3xl = 40.0;

  /// Tinggi sentuh minimum untuk kontrol interaktif (`48px`, lulus `>= 44px`).
  static const double minTouchTarget = 48.0;

  /// Tinggi tombol angka pada numpad PIN bergaya fisik (`>= 60px`).
  static const double keypadButtonHeight = 64.0;

  /// Batas lebar layar mulai memakai tata letak tablet (`>= 720px`).
  static const double tabletBreakpoint = 720.0;

  /// Batas lebar layar untuk tablet lanskap lebar (`>= 1040px`).
  static const double wideTabletBreakpoint = 1040.0;

  // ---------------------------------------------------------------------------
  // Durasi Transisi Taktil & Bayangan Permukaan (`BoxShadow`)
  // ---------------------------------------------------------------------------

  /// Durasi respons tekan fisik pada kartu dan tombol taktil (`95ms`).
  static const Duration pressDuration = Duration(milliseconds: 95);

  /// Durasi transisi halus antar status fokus atau pengisian titik PIN (`140ms`).
  static const Duration fastTransition = Duration(milliseconds: 140);

  /// Bayangan padat Bento Taktil utama (`3px, 3px, blur 0, #18181B`).
  static const List<BoxShadow> tactileShadow = <BoxShadow>[
    BoxShadow(
      color: Color(0xFF18181B),
      offset: Offset(3, 3),
      blurRadius: 0,
    ),
  ];

  /// Bayangan padat Bento Taktil ringkas (`2px, 2px, blur 0, #18181B`).
  static const List<BoxShadow> tactileShadowSm = <BoxShadow>[
    BoxShadow(
      color: Color(0xFF18181B),
      offset: Offset(2, 2),
      blurRadius: 0,
    ),
  ];

  /// Bayangan saat kartu atau tombol taktil sedang ditekan (`1px, 1px, blur 0`).
  static const List<BoxShadow> tactileShadowPressed = <BoxShadow>[
    BoxShadow(
      color: Color(0xFF18181B),
      offset: Offset(1, 1),
      blurRadius: 0,
    ),
  ];

  /// Bayangan lembut cadangan bila `useTactileOffsetShadow` dimatikan.
  static const List<BoxShadow> softCardShadow = <BoxShadow>[
    BoxShadow(
      color: Color(0x0A18181B),
      blurRadius: 12,
      offset: Offset(0, 3),
    ),
  ];

  /// Bayangan tombol fisik numpad PIN menggunakan bayangan taktil ringkas.
  static const List<BoxShadow> keypadShadow = tactileShadowSm;

  // ---------------------------------------------------------------------------
  // Helper Tipografi Angka Sejajar (`tabularFigures`)
  // ---------------------------------------------------------------------------

  /// Mengaktifkan `FontFeature.tabularFigures()` pada [base] agar deretan
  /// nominal Rupiah, PIN, barcode, dan jumlah stok sejajar lurus secara vertikal.
  static TextStyle tabularStyle(TextStyle base) {
    const tabular = FontFeature.tabularFigures();
    final existing = base.fontFeatures;
    if (existing != null && existing.contains(tabular)) {
      return base;
    }
    return base.copyWith(
      fontFeatures: <FontFeature>[
        if (existing != null) ...existing,
        tabular,
      ],
    );
  }
}
