import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../theme/app_tokens.dart';

/// Palet visual, kode ringkas, dan warna kartu Bento Taktil untuk setiap
/// [GolonganObat] sesuai `DESIGN.md` & `concept_bento_taktil_kaya_elemen.html`.
///
/// Seluruh kombinasi teks dan latar lulus standar kontras WCAG AA (`>= 4.5:1`):
/// - `bebas` (`OB`): `mint` `#A7F3D0` / `mintSoft` `#ECFDF5` / `teal` `#0F766E`
/// - `bebasTerbatas` (`BT`): `sky` `#BAE6FD` / `skySoft` `#F0F9FF` / `cobalt` `#0369A1`
/// - `keras` (`Rx`): `rose` `#FECDD3` / `roseSoft` `#FFF1F2` / `crimson` `#BE123C`
/// - `suplemen` (`SP`): `butter` `#FDE68A` / `butterSoft` `#FFFBEB` / `amber` `#92400E`
/// - `alkes` (`AK`): `peach` `#FED7AA` / `peachSoft` `#FFF7ED` / `terracotta` `#9A3412`
/// - `kosmetik` (`KS`): `lavender` `#E9D5FF` / `lavenderSoft` `#FAF5FF` / `plum` `#6B21A8`
/// - `lainnya` (`LN`): `borderSubtle` `#E4E4E7` / `canvasSubtle` `#F4F4F0` / `ink` `#18181B`
@immutable
class GolonganVisualSpec {
  const GolonganVisualSpec({
    required this.shortCode,
    required this.cardTint,
    required this.badgeFill,
    required this.foreground,
    required this.background,
    required this.border,
    required this.icon,
    required this.hasRegulationCircle,
    this.circleFill,
  });

  /// Kode singkat 2 karakter pada kotak avatar kartu obat (`OB`, `BT`, `Rx`, dll.).
  final String shortCode;

  /// Warna latar kartu lembut semantik per golongan obat (`mintSoft`, `roseSoft`, dll.).
  final Color cardTint;

  /// Warna isi kotak kode golongan taktil (`mint`, `rose`, `sky`, `butter`, dll.).
  final Color badgeFill;

  /// Warna aksen teks semantik di atas latar lembut.
  final Color foreground;

  /// Alias latar lembut lencana (kompatibel dengan pemanggil sebelumnya).
  final Color background;

  /// Warna garis tepi pastel golongan.
  final Color border;

  /// Ikon vektor pendukung untuk golongan obat.
  final IconData icon;

  /// Menandakan apakah golongan ini memiliki simbol lingkaran regulasi obat
  /// khas apotek Indonesia (Hijau = Bebas, Biru = Bebas Terbatas, Merah = Keras).
  final bool hasRegulationCircle;
  final Color? circleFill;

  static GolonganVisualSpec of(GolonganObat golongan) {
    switch (golongan) {
      case GolonganObat.bebas:
        return const GolonganVisualSpec(
          shortCode: 'OB',
          cardTint: AppTokens.mintSoft,
          badgeFill: AppTokens.mint,
          foreground: AppTokens.teal,
          background: AppTokens.mintSoft,
          border: AppTokens.mint,
          icon: Icons.medication_rounded,
          hasRegulationCircle: true,
          circleFill: Color(0xFF10B981),
        );
      case GolonganObat.bebasTerbatas:
        return const GolonganVisualSpec(
          shortCode: 'BT',
          cardTint: AppTokens.skySoft,
          badgeFill: AppTokens.sky,
          foreground: AppTokens.cobalt,
          background: AppTokens.skySoft,
          border: AppTokens.sky,
          icon: Icons.healing_rounded,
          hasRegulationCircle: true,
          circleFill: Color(0xFF0284C7),
        );
      case GolonganObat.keras:
        return const GolonganVisualSpec(
          shortCode: 'Rx',
          cardTint: AppTokens.roseSoft,
          badgeFill: AppTokens.rose,
          foreground: AppTokens.crimson,
          background: AppTokens.roseSoft,
          border: AppTokens.rose,
          icon: Icons.health_and_safety_rounded,
          hasRegulationCircle: true,
          circleFill: AppTokens.danger,
        );
      case GolonganObat.suplemen:
        return const GolonganVisualSpec(
          shortCode: 'SP',
          cardTint: AppTokens.butterSoft,
          badgeFill: AppTokens.butter,
          foreground: AppTokens.amber,
          background: AppTokens.butterSoft,
          border: AppTokens.butter,
          icon: Icons.eco_rounded,
          hasRegulationCircle: false,
        );
      case GolonganObat.alkes:
        return const GolonganVisualSpec(
          shortCode: 'AK',
          cardTint: AppTokens.peachSoft,
          badgeFill: AppTokens.peach,
          foreground: AppTokens.terracotta,
          background: AppTokens.peachSoft,
          border: AppTokens.peach,
          icon: Icons.medical_services_rounded,
          hasRegulationCircle: false,
        );
      case GolonganObat.kosmetik:
        return const GolonganVisualSpec(
          shortCode: 'KS',
          cardTint: AppTokens.lavenderSoft,
          badgeFill: AppTokens.lavender,
          foreground: AppTokens.plum,
          background: AppTokens.lavenderSoft,
          border: AppTokens.lavender,
          icon: Icons.spa_rounded,
          hasRegulationCircle: false,
        );
      case GolonganObat.lainnya:
        return const GolonganVisualSpec(
          shortCode: 'LN',
          cardTint: AppTokens.canvasSubtle,
          badgeFill: AppTokens.borderSubtle,
          foreground: AppTokens.ink,
          background: AppTokens.canvasSubtle,
          border: AppTokens.borderStrong,
          icon: Icons.inventory_2_rounded,
          hasRegulationCircle: false,
        );
    }
  }
}

/// Lencana golongan obat Bento Taktil yang jelas dipindai sekilas oleh kasir.
///
/// Menampilkan warna semantik beserta indikator lingkaran regulasi obat
/// serta lencana tegas `WAJIB RESEP` ketika barang memerlukan resep dokter.
class GolonganBadge extends StatelessWidget {
  const GolonganBadge({
    required this.golongan,
    super.key,
    this.wajibResepOverride,
    this.showWajibResepTag = true,
    this.compact = false,
  });

  final GolonganObat golongan;

  /// Bila diisi, menggantikan nilai bawaan `golongan.defaultWajibResep`.
  final bool? wajibResepOverride;

  /// Menampilkan tag tegas [WajibResepBadge] di sebelah lencana golongan
  /// apabila obat wajib menggunakan resep dokter.
  final bool showWajibResepTag;

  /// Mode ringkas dengan padding lebih rapat untuk daftar padat.
  final bool compact;

  bool get effectiveWajibResep =>
      wajibResepOverride ?? golongan.defaultWajibResep;

  @override
  Widget build(BuildContext context) {
    final spec = GolonganVisualSpec.of(golongan);
    final showResep = showWajibResepTag && effectiveWajibResep;
    final verticalPad = compact ? 3.0 : 4.5;
    final horizontalPad = compact ? 8.0 : 10.0;
    final fontSize = compact ? 11.0 : 12.0;

    final golonganChip = Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPad,
        vertical: verticalPad,
      ),
      decoration: BoxDecoration(
        color: spec.badgeFill,
        borderRadius: AppTokens.badgeBorderRadius,
        border: Border.all(color: AppTokens.ink, width: 1.4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (spec.hasRegulationCircle)
            _RegulationCircleDot(
              fillColor: spec.circleFill ?? spec.foreground,
              ringColor: AppTokens.ink,
              isKeras: golongan == GolonganObat.keras,
              size: compact ? 10.0 : 11.0,
            )
          else
            Icon(
              spec.icon,
              size: compact ? 13.0 : 14.0,
              color: AppTokens.ink,
            ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              golongan.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );

    if (!showResep) {
      return Semantics(
        label: 'Golongan ${golongan.label}',
        child: golonganChip,
      );
    }

    return Semantics(
      label: 'Golongan ${golongan.label}, Wajib Resep Dokter',
      child: Wrap(
        spacing: 6,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: <Widget>[
          golonganChip,
          WajibResepBadge(compact: compact),
        ],
      ),
    );
  }
}

/// Tag keselamatan klinis tegas `WAJIB RESEP` tanpa emoji, memakai latar tinta
/// `#18181B` dengan teks putih kontras sangat tinggi (`18.4:1`) agar langsung
/// mencolok di atas kartu `roseSoft` sebagaimana `concept_bento_taktil_kaya_elemen.html`.
class WajibResepBadge extends StatelessWidget {
  const WajibResepBadge({
    super.key,
    this.compact = false,
  });

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final verticalPad = compact ? 2.5 : 4.0;
    final horizontalPad = compact ? 6.5 : 8.5;
    final fontSize = compact ? 10.0 : 11.0;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPad,
        vertical: verticalPad,
      ),
      decoration: BoxDecoration(
        color: AppTokens.ink,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.medical_information_rounded,
            size: compact ? 11.5 : 13.0,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              'WAJIB RESEP',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
                color: Colors.white,
                height: 1.15,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kotak kode golongan taktil (`OB`, `Rx`, `SP`, `BT`, `AK`, `KS`, `LN`)
/// sesuai kartu sediaan obat pada `concept_bento_taktil_kaya_elemen.html`.
///
/// Memakai sudut `12px`, latar `spec.badgeFill`, garis tepi `1.8px AppTokens.ink`,
/// dan teks kode tebal berwarna `AppTokens.ink`.
class GolonganLeadingAvatar extends StatelessWidget {
  const GolonganLeadingAvatar({
    required this.golongan,
    super.key,
    this.size = 48.0,
    this.isCircular = false,
  });

  final GolonganObat golongan;
  final double size;
  final bool isCircular;

  @override
  Widget build(BuildContext context) {
    final spec = GolonganVisualSpec.of(golongan);
    final fontSize = (size * 0.31).clamp(12.0, 17.0);

    return ExcludeSemantics(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: spec.badgeFill,
          shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
          borderRadius: isCircular ? null : BorderRadius.circular(12),
          border: Border.all(
            color: AppTokens.ink,
            width: AppTokens.tactileBorderWidth,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          spec.shortCode,
          style: AppTokens.tabularStyle(
            TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
              height: 1.0,
              letterSpacing: -0.2,
            ),
          ),
        ),
      ),
    );
  }
}

/// Indikator lingkaran penanda golongan obat resmi di Indonesia
/// (lingkaran hijau / biru / merah dengan garis tepi hitam tegas).
class _RegulationCircleDot extends StatelessWidget {
  const _RegulationCircleDot({
    required this.fillColor,
    required this.ringColor,
    required this.isKeras,
    required this.size,
  });

  final Color fillColor;
  final Color ringColor;
  final bool isKeras;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: fillColor,
        shape: BoxShape.circle,
        border: Border.all(
          color: ringColor,
          width: 1.2,
        ),
      ),
      alignment: Alignment.center,
      child: isKeras
          ? Text(
              'K',
              style: TextStyle(
                fontSize: size * 0.62,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                height: 1.0,
              ),
            )
          : null,
    );
  }
}
