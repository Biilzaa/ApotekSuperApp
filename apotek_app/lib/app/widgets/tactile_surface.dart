import 'package:flutter/material.dart';

import '../../core/utils/rupiah_utils.dart';
import '../theme/app_tokens.dart';

/// Kartu permukaan Bento Taktil Mode Terang Apotek SuperApp.
///
/// Mengikuti `DESIGN.md` dan `concept_bento_taktil_kaya_elemen.html`:
/// permukaan bersih di atas kanvas `#FDFDFB` dengan garis tepi tinta tegas
/// `1.8px #18181B`, bayangan taktil padat (`2px` atau `3px`), indikator fokus
/// keyboard jelas, serta efek tekan mekanis (`Offset(1.5, 1.5)` + bayangan
/// mengecil ke `1px`) ketika kartu bersifat interaktif.
class TactileCard extends StatefulWidget {
  const TactileCard({
    required this.child,
    super.key,
    this.onTap,
    this.onLongPress,
    this.padding = const EdgeInsets.all(AppTokens.spaceMd),
    this.margin,
    this.borderRadius = AppTokens.cardRadius,
    this.backgroundColor,
    this.selectedBackgroundColor,
    this.borderColor,
    this.selectedBorderColor,
    this.isSelected = false,
    this.showShadow = true,
    this.useTactileOffsetShadow = true,
    this.compactShadow = false,
    this.pressedScale = 1.0,
    this.semanticLabel,
  });

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  final Color? backgroundColor;
  final Color? selectedBackgroundColor;
  final Color? borderColor;
  final Color? selectedBorderColor;
  final bool isSelected;
  final bool showShadow;
  final bool useTactileOffsetShadow;
  final bool compactShadow;
  final double pressedScale;
  final String? semanticLabel;

  bool get isInteractive => onTap != null || onLongPress != null;

  @override
  State<TactileCard> createState() => _TactileCardState();
}

class _TactileCardState extends State<TactileCard> {
  bool _isPressed = false;
  bool _isHovered = false;
  bool _isFocused = false;

  void _setPressed(bool value) {
    if (_isPressed == value) return;
    setState(() {
      _isPressed = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final interactive = widget.isInteractive;
    final disableAnimations =
        MediaQuery.maybeDisableAnimationsOf(context) ?? false;

    final resolvedBg = widget.isSelected
        ? (widget.selectedBackgroundColor ?? AppTokens.skySoft)
        : (_isHovered && interactive
              ? (widget.backgroundColor ?? AppTokens.surfaceHover)
              : (widget.backgroundColor ?? AppTokens.surface));

    final Color resolvedBorderColor;
    final double resolvedBorderWidth;
    if (_isFocused && interactive) {
      resolvedBorderColor = AppTokens.primary;
      resolvedBorderWidth = 2.4;
    } else if (widget.isSelected) {
      resolvedBorderColor = widget.selectedBorderColor ?? AppTokens.ink;
      resolvedBorderWidth = 2.2;
    } else {
      resolvedBorderColor = widget.borderColor ?? AppTokens.ink;
      resolvedBorderWidth = AppTokens.tactileBorderWidth;
    }

    final List<BoxShadow>? resolvedShadows;
    if (!widget.showShadow) {
      resolvedShadows = null;
    } else if (!widget.useTactileOffsetShadow) {
      resolvedShadows = AppTokens.softCardShadow;
    } else if (interactive && _isPressed) {
      resolvedShadows = AppTokens.tactileShadowPressed;
    } else if (widget.compactShadow) {
      resolvedShadows = AppTokens.tactileShadowSm;
    } else {
      resolvedShadows = AppTokens.tactileShadow;
    }

    final radius = BorderRadius.circular(widget.borderRadius);
    final isActivelyPressed = interactive && _isPressed && !disableAnimations;
    final targetOffset =
        (isActivelyPressed && widget.useTactileOffsetShadow)
            ? const Offset(1.5, 1.5)
            : Offset.zero;
    final targetScale = isActivelyPressed ? widget.pressedScale : 1.0;

    Widget content = TweenAnimationBuilder<Offset>(
      tween: Tween<Offset>(begin: Offset.zero, end: targetOffset),
      duration: disableAnimations ? Duration.zero : AppTokens.pressDuration,
      curve: Curves.easeOutCubic,
      builder: (context, offset, child) {
        return Transform.translate(
          offset: offset,
          child: child,
        );
      },
      child: AnimatedScale(
        scale: targetScale,
        duration: disableAnimations ? Duration.zero : AppTokens.pressDuration,
        curve: Curves.easeOutCubic,
        child: AnimatedContainer(
          duration:
              disableAnimations ? Duration.zero : AppTokens.fastTransition,
          curve: Curves.easeOut,
          margin: widget.margin,
          decoration: BoxDecoration(
            color: resolvedBg,
            borderRadius: radius,
            border: Border.all(
              color: resolvedBorderColor,
              width: resolvedBorderWidth,
            ),
            boxShadow: resolvedShadows,
          ),
          child: Material(
            type: MaterialType.transparency,
            child: interactive
                ? InkWell(
                    onTap: widget.onTap,
                    onLongPress: widget.onLongPress,
                    borderRadius: radius,
                    splashColor: AppTokens.ink.withValues(alpha: 0.05),
                    highlightColor: AppTokens.ink.withValues(alpha: 0.03),
                    hoverColor: Colors.transparent,
                    focusColor: AppTokens.primary.withValues(alpha: 0.08),
                    onHighlightChanged: _setPressed,
                    onHover: (hovered) {
                      if (_isHovered != hovered) {
                        setState(() {
                          _isHovered = hovered;
                        });
                      }
                    },
                    onFocusChange: (focused) {
                      if (_isFocused != focused) {
                        setState(() {
                          _isFocused = focused;
                        });
                      }
                    },
                    child: Padding(
                      padding: widget.padding,
                      child: widget.child,
                    ),
                  )
                : Padding(
                    padding: widget.padding,
                    child: widget.child,
                  ),
          ),
        ),
      ),
    );

    if (widget.semanticLabel != null || interactive) {
      content = Semantics(
        button: interactive,
        selected: widget.isSelected,
        label: widget.semanticLabel,
        child: content,
      );
    }

    return content;
  }
}

/// Kartu ringkasan klik-cepat bergaya Bento Taktil yang sekaligus berfungsi
/// sebagai tombol filter (misal: "Total Sediaan", "Wajib Resep", "Non-Barcode").
///
/// Setiap ubin memiliki aksi [onTap] nyata dan memperlihatkan status
/// [isSelected] melalui warna latar, ketebalan garis tepi, dan lencana centang.
class MetricFilterTile extends StatelessWidget {
  const MetricFilterTile({
    required this.label,
    required this.count,
    required this.icon,
    required this.onTap,
    super.key,
    this.subtitle,
    this.isSelected = false,
    this.accentColor = AppTokens.primary,
    this.accentSoftColor,
    this.selectedBorderColor,
  });

  /// Judul ringkasan filter, misal `'Obat Keras · Wajib Resep'`.
  final String label;

  /// Jumlah item bulat berbasis `int` (tanpa `double` sesuai aturan domain).
  final int count;

  /// Ikon vektor representatif untuk kategori filter ini.
  final IconData icon;

  /// Aksi saat pengguna mengetuk ubin untuk menyalakan atau mematikan filter.
  final VoidCallback onTap;

  /// Keterangan tambahan singkat di bawah angka, bila diperlukan.
  final String? subtitle;

  /// Menandakan apakah filter ubin ini sedang aktif menyaring daftar.
  final bool isSelected;

  /// Warna aksen ikon dan indikator terpilih (wajib kontras tinggi).
  final Color accentColor;

  /// Warna latar kapsul ikon dan latar lembut saat terpilih.
  final Color? accentSoftColor;

  /// Warna garis tepi saat [isSelected] bernilai `true`.
  final Color? selectedBorderColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final softBg = accentSoftColor ?? AppTokens.mintSoft;
    final formattedCount = RupiahUtils.format(count, pakaiSimbol: false);

    return TactileCard(
      onTap: onTap,
      isSelected: isSelected,
      compactShadow: true,
      backgroundColor: AppTokens.surface,
      selectedBackgroundColor: softBg,
      selectedBorderColor: selectedBorderColor ?? AppTokens.ink,
      padding: const EdgeInsets.symmetric(
        horizontal: AppTokens.spaceMd,
        vertical: 14,
      ),
      semanticLabel:
          '$label: $formattedCount item${isSelected ? ", filter sedang aktif" : ", ketuk untuk menyaring"}',
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 68),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: isSelected ? AppTokens.surface : softBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: AppTokens.ink,
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    icon,
                    size: 19,
                    color: AppTokens.ink,
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3.5,
                    ),
                    decoration: const BoxDecoration(
                      color: AppTokens.ink,
                      borderRadius: AppTokens.pillBorderRadius,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        const Icon(
                          Icons.check_rounded,
                          size: 13,
                          color: Colors.white,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Aktif',
                          style: (theme.textTheme.labelSmall ??
                                  const TextStyle(fontSize: 11))
                              .copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ],
                    ),
                  )
                else
                  const Icon(
                    Icons.filter_alt_outlined,
                    size: 18,
                    color: AppTokens.inkMuted,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              formattedCount,
              style: AppTokens.tabularStyle(
                (theme.textTheme.headlineMedium ??
                        const TextStyle(fontSize: 22))
                    .copyWith(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                      height: 1.15,
                    ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: (theme.textTheme.labelLarge ??
                      const TextStyle(fontSize: 13))
                  .copyWith(
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
                    color: isSelected ? AppTokens.ink : AppTokens.inkMuted,
                  ),
            ),
            if (subtitle != null && subtitle!.trim().isNotEmpty) ...<Widget>[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: (theme.textTheme.bodySmall ??
                        const TextStyle(fontSize: 11))
                    .copyWith(
                      color: AppTokens.inkMuted,
                    ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Trek progres kapsul berarsir diagonal (*Capsule Progress Track*) sesuai
/// `concept_bento_taktil_kaya_elemen.html`.
///
/// Menggambar latar kapsul `AppTokens.paper` dengan garis arsir diagonal tipis
/// `-45deg` (`rgba(24, 24, 27, 0.08)`), mengisi sisi kiri dengan [fillColor]
/// proporsional terhadap `numerator / denominator`, dilengkapi garis batas
/// kanan `1.6px AppTokens.ink` dan bingkai kapsul `1.6px AppTokens.ink`.
class TactileStripeProgressBar extends StatelessWidget {
  const TactileStripeProgressBar({
    required this.numerator,
    required this.denominator,
    required this.fillColor,
    super.key,
    this.height = 14.0,
  });

  final int numerator;
  final int denominator;
  final Color fillColor;
  final double height;

  @override
  Widget build(BuildContext context) {
    final safeNum = numerator < 0 ? 0 : numerator;
    final safeDen = denominator < 0 ? 0 : denominator;

    return Semantics(
      label: '$safeNum dari $safeDen',
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: CustomPaint(
          painter: _TactileStripeCapsulePainter(
            numerator: safeNum,
            denominator: safeDen,
            fillColor: fillColor,
          ),
        ),
      ),
    );
  }
}

class _TactileStripeCapsulePainter extends CustomPainter {
  const _TactileStripeCapsulePainter({
    required this.numerator,
    required this.denominator,
    required this.fillColor,
  });

  final int numerator;
  final int denominator;
  final Color fillColor;

  static const double _borderWidth = 1.6;
  static const Color _stripeColor = Color(0x1418181B);

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    const inset = _borderWidth / 2;
    final rect = Rect.fromLTWH(
      inset,
      inset,
      (size.width - _borderWidth).clamp(0.0, size.width),
      (size.height - _borderWidth).clamp(0.0, size.height),
    );
    final radius = Radius.circular(rect.height / 2);
    final capsule = RRect.fromRectAndRadius(rect, radius);

    // 1. Isi latar kertas hangat dalam kapsul.
    final bgPaint = Paint()
      ..color = AppTokens.paper
      ..style = PaintingStyle.fill;
    canvas.drawRRect(capsule, bgPaint);

    canvas.save();
    canvas.clipRRect(capsule);

    // 2. Gambar pola arsir diagonal -45 derajat di seluruh area trek kapsul.
    final stripePaint = Paint()
      ..color = _stripeColor
      ..strokeWidth = 3.2
      ..style = PaintingStyle.stroke;

    const step = 8.0;
    final totalSpan = size.width + size.height;
    for (double start = -size.height; start <= totalSpan; start += step) {
      canvas.drawLine(
        Offset(start, 0),
        Offset(start + size.height, size.height),
        stripePaint,
      );
    }

    // 3. Isi bagian kiri proporsional terhadap numerator / denominator.
    if (numerator > 0 && denominator > 0) {
      final isFull = numerator >= denominator;
      final fillWidth = isFull
          ? size.width
          : (size.width * numerator / denominator).clamp(0.0, size.width);

      if (fillWidth > 0) {
        final fillPaint = Paint()
          ..color = fillColor
          ..style = PaintingStyle.fill;
        canvas.drawRect(
          Rect.fromLTWH(0, 0, fillWidth, size.height),
          fillPaint,
        );

        // Garis batas kanan tinta 1.6px ketika belum penuh 100%.
        if (!isFull && fillWidth > _borderWidth && fillWidth < size.width - 1) {
          final dividerPaint = Paint()
            ..color = AppTokens.ink
            ..strokeWidth = _borderWidth
            ..style = PaintingStyle.stroke;
          canvas.drawLine(
            Offset(fillWidth, 0),
            Offset(fillWidth, size.height),
            dividerPaint,
          );
        }
      }
    }

    canvas.restore();

    // 4. Bingkai luar kapsul tinta 1.6px.
    final borderPaint = Paint()
      ..color = AppTokens.ink
      ..strokeWidth = _borderWidth
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(capsule, borderPaint);
  }

  @override
  bool shouldRepaint(covariant _TactileStripeCapsulePainter oldDelegate) {
    return oldDelegate.numerator != numerator ||
        oldDelegate.denominator != denominator ||
        oldDelegate.fillColor != fillColor;
  }
}
