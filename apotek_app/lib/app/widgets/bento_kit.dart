import 'package:flutter/material.dart';

import '../../core/utils/fefo_calculator.dart';
import '../theme/app_tokens.dart';
import 'tactile_pin_keypad.dart';
import 'tactile_surface.dart';

/// Pilihan jalur persetujuan untuk Pegawai saat melakukan aksi sensitif.
enum JalurPersetujuan { pinPemilik, kirimKePemilik }

/// Menampilkan dialog pilihan jalur persetujuan Pemilik (PIN di tablet atau
/// kirim permintaan ke HP Pemilik). Mengembalikan `null` bila dibatalkan.
Future<JalurPersetujuan?> showJalurPersetujuanDialog(
  BuildContext context, {
  required String judul,
  required String keterangan,
}) {
  return showDialog<JalurPersetujuan>(
    context: context,
    builder: (ctx) => BentoDialogShell(
      title: judul,
      subtitle: keterangan,
      icon: Icons.verified_user_outlined,
      iconFill: AppTokens.butter,
      maxWidth: 460,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          BentoButton(
            label: 'Otorisasi PIN Pemilik di Tablet',
            icon: Icons.pin_outlined,
            backgroundColor: AppTokens.sky,
            onTap: () => Navigator.of(ctx).pop(JalurPersetujuan.pinPemilik),
          ),
          const SizedBox(height: 10),
          BentoButton(
            label: 'Kirim Permintaan ke HP Pemilik',
            icon: Icons.send_rounded,
            backgroundColor: AppTokens.butter,
            onTap: () =>
                Navigator.of(ctx).pop(JalurPersetujuan.kirimKePemilik),
          ),
        ],
      ),
    ),
  );
}

/// Dialog input PIN Pemilik memakai [TactilePinKeypad]. Mengembalikan PIN
/// mentah (belum diverifikasi) atau `null` bila dibatalkan.
Future<String?> showOwnerPinPrompt(
  BuildContext context, {
  String judul = 'PIN Pemilik Apotek',
  String keterangan = 'Minta Pemilik memasukkan 4-6 digit PIN di tablet ini.',
}) {
  return showDialog<String>(
    context: context,
    builder: (ctx) => BentoDialogShell(
      title: judul,
      subtitle: keterangan,
      icon: Icons.lock_outline_rounded,
      iconFill: AppTokens.sky,
      maxWidth: 420,
      child: Center(
        child: TactilePinKeypad(
          autofocus: false,
          buttonHeight: 60,
          submitLabel: 'Otorisasi',
          submitIcon: Icons.verified_user_rounded,
          onSubmit: (pin) => Navigator.of(ctx).pop(pin),
        ),
      ),
    ),
  );
}

/// Menampilkan SnackBar umpan balik ringkas.
void showBentoSnack(BuildContext context, String message, {bool isError = false}) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  if (messenger == null) return;
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: isError ? AppTokens.danger : AppTokens.ink,
        content: Text(message),
      ),
    );
}

/// Mengambil pesan error yang ramah dari exception domain.
String pesanErrorRamah(Object e, {String fallback = 'Terjadi kesalahan. Silakan coba lagi.'}) {
  if (e is ArgumentError) return e.message?.toString() ?? fallback;
  if (e is StateError) return e.message;
  return fallback;
}

/// Judul panel Bento dengan subjudul dan slot aksi kanan opsional.
class BentoPanelHeader extends StatelessWidget {
  const BentoPanelHeader({
    required this.title,
    super.key,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppTokens.ink,
                ),
              ),
              if (subtitle != null) ...<Widget>[
                const SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.inkMuted,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (trailing != null) ...<Widget>[
          const SizedBox(width: 10),
          trailing!,
        ],
      ],
    );
  }
}

/// Lencana teks kecil berwarna (status, kategori, dsb).
class BentoTag extends StatelessWidget {
  const BentoTag({
    required this.label,
    super.key,
    this.fill = AppTokens.canvasSubtle,
    this.textColor = AppTokens.ink,
    this.icon,
  });

  final String label;
  final Color fill;
  final Color textColor;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppTokens.ink, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (icon != null) ...<Widget>[
            Icon(icon, size: 12.5, color: textColor),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTokens.tabularStyle(
                TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kotak catatan SOP / panduan berwarna lembut.
class BentoNoteBox extends StatelessWidget {
  const BentoNoteBox({
    required this.title,
    required this.lines,
    super.key,
    this.fill = AppTokens.skySoft,
    this.icon = Icons.fact_check_outlined,
  });

  final String title;
  final List<String> lines;
  final Color fill;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTokens.ink, width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 17, color: AppTokens.ink),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                '• $line',
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.ink,
                  height: 1.35,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Tampilan kosong yang jujur (tanpa data fiktif).
class BentoEmptyState extends StatelessWidget {
  const BentoEmptyState({
    required this.title,
    required this.message,
    super.key,
    this.icon = Icons.inbox_outlined,
  });

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
      decoration: BoxDecoration(
        color: AppTokens.canvasSubtle,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTokens.borderStrong, width: 1.2),
      ),
      child: Column(
        children: <Widget>[
          Icon(icon, size: 28, color: AppTokens.inkMuted),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTokens.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

/// Kerangka halaman modul: judul, subjudul, baris aksi, dan isi yang bisa digulir.
class BentoPageScaffold extends StatelessWidget {
  const BentoPageScaffold({
    required this.eyebrow,
    required this.title,
    required this.children,
    super.key,
    this.actions = const <Widget>[],
  });

  final String eyebrow;
  final String title;
  final List<Widget> actions;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 12,
            runSpacing: 10,
            children: <Widget>[
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    eyebrow,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
              if (actions.isNotEmpty)
                Wrap(spacing: 10, runSpacing: 8, children: actions),
            ],
          ),
          const SizedBox(height: 14),
          ...children,
        ],
      ),
    );
  }
}

/// Tata letak 2 kolom responsif (kiri lebar, kanan sempit) yang menjadi 1 kolom di HP.
class BentoTwoColumn extends StatelessWidget {
  const BentoTwoColumn({
    required this.left,
    required this.right,
    super.key,
    this.breakpoint = 920,
    this.leftFlex = 3,
    this.rightFlex = 2,
  });

  final Widget left;
  final Widget right;
  final double breakpoint;
  final int leftFlex;
  final int rightFlex;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        if (c.maxWidth >= breakpoint) {
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(flex: leftFlex, child: left),
              const SizedBox(width: 16),
              Expanded(flex: rightFlex, child: right),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[left, const SizedBox(height: 16), right],
        );
      },
    );
  }
}

/// Kolom input angka sederhana bergaya tema aplikasi.
class BentoNumberField extends StatelessWidget {
  const BentoNumberField({
    required this.controller,
    required this.label,
    super.key,
    this.hint,
    this.suffix,
    this.prefix,
    this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final String? suffix;
  final String? prefix;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: AppTokens.ink,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          onChanged: onChanged,
          style: AppTokens.tabularStyle(
            const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
            ),
          ),
          decoration: InputDecoration(
            hintText: hint,
            suffixText: suffix,
            prefixText: prefix,
            isDense: true,
          ),
        ),
      ],
    );
  }
}

/// Kolom input teks sederhana bergaya tema aplikasi.
class BentoTextField extends StatelessWidget {
  const BentoTextField({
    required this.controller,
    required this.label,
    super.key,
    this.hint,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: AppTokens.ink,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          maxLines: maxLines,
          minLines: 1,
          decoration: InputDecoration(hintText: hint, isDense: true),
        ),
      ],
    );
  }
}

/// Mengurai angka dari teks input (abaikan titik/spasi); kosong = 0.
int parseAngka(String raw) {
  final digits = raw.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.isEmpty) return 0;
  return int.tryParse(digits) ?? 0;
}

/// Tombol aksi Bento Taktil dengan `BoxDecoration(color: ...)` pada `Container`
/// luar sehingga bayangan taktil dan efek sentuh `InkWell` selalu tajam.
class BentoButton extends StatelessWidget {
  const BentoButton({
    required this.label,
    required this.onTap,
    super.key,
    this.icon,
    this.backgroundColor = AppTokens.mint,
    this.textColor = AppTokens.ink,
    this.compact = false,
  });

  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final Color backgroundColor;
  final Color textColor;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    final radius = BorderRadius.circular(compact ? 10 : 12);
    final fill = enabled ? backgroundColor : AppTokens.canvasSubtle;
    final fg = enabled ? textColor : AppTokens.inkMuted;

    return Container(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: radius,
        border: Border.all(
          color: enabled ? AppTokens.ink : AppTokens.borderSubtle,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: enabled ? AppTokens.tactileShadowSm : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: compact ? 36 : 46,
              minWidth: compact ? 56 : 72,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: compact ? 11 : 15,
                vertical: compact ? 6 : 10,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    Icon(icon, size: compact ? 15 : 18, color: fg),
                    const SizedBox(width: 6),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: compact ? 11.5 : 13,
                        fontWeight: FontWeight.w800,
                        color: fg,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Pil pemilih sub-tab atau filter kategori bergaya Bento Taktil.
class BentoPillChoice extends StatelessWidget {
  const BentoPillChoice({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
    this.icon,
    this.badgeCount = 0,
    this.activeFill = AppTokens.ink,
    this.activeTextColor = Colors.white,
    this.inactiveFill = AppTokens.surface,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final IconData? icon;
  final int badgeCount;
  final Color activeFill;
  final Color activeTextColor;
  final Color inactiveFill;

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? activeTextColor : AppTokens.ink;
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? activeFill : inactiveFill,
        borderRadius: AppTokens.pillBorderRadius,
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: isSelected ? AppTokens.tactileShadowSm : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppTokens.pillBorderRadius,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 38),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (icon != null) ...<Widget>[
                    Icon(icon, size: 15, color: fg),
                    const SizedBox(width: 6),
                  ],
                  Flexible(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTokens.tabularStyle(
                        TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          color: fg,
                        ),
                      ),
                    ),
                  ),
                  if (badgeCount > 0) ...<Widget>[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 1.5,
                      ),
                      decoration: BoxDecoration(
                        color: AppTokens.danger,
                        borderRadius: AppTokens.pillBorderRadius,
                        border: Border.all(color: Colors.white, width: 1),
                      ),
                      child: Text(
                        '$badgeCount',
                        style: AppTokens.tabularStyle(
                          const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Kotak metrik ringkasan Bento Taktil (mendukung klik filter opsional).
class BentoStatTile extends StatelessWidget {
  const BentoStatTile({
    required this.label,
    required this.valueText,
    super.key,
    this.subtitle,
    this.fillColor = AppTokens.paper,
    this.activeFillColor,
    this.isSelected = false,
    this.onTap,
  });

  final String label;
  final String valueText;
  final String? subtitle;
  final Color fillColor;
  final Color? activeFillColor;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bg = isSelected ? (activeFillColor ?? fillColor) : fillColor;
    final body = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 70),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              valueText,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTokens.tabularStyle(
                const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppTokens.ink,
                  height: 1.15,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Row(
              children: <Widget>[
                if (isSelected) ...<Widget>[
                  const Icon(
                    Icons.check_circle_rounded,
                    size: 13,
                    color: AppTokens.ink,
                  ),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight:
                          isSelected ? FontWeight.w800 : FontWeight.w700,
                      color: AppTokens.ink,
                    ),
                  ),
                ),
              ],
            ),
            if (subtitle != null && subtitle!.isNotEmpty) ...<Widget>[
              const SizedBox(height: 2),
              Text(
                subtitle!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.inkMuted,
                ),
              ),
            ],
          ],
        ),
      ),
    );

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTokens.ink,
          width: isSelected ? 2.2 : AppTokens.tactileBorderWidth,
        ),
        boxShadow: isSelected ? AppTokens.tactileShadowSm : null,
      ),
      child: onTap == null
          ? body
          : Material(
              type: MaterialType.transparency,
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(14),
                child: body,
              ),
            ),
    );
  }
}

/// Lencana semantik tanggal kedaluwarsa (ED) batch obat.
class EdStatusBadge extends StatelessWidget {
  const EdStatusBadge({
    required this.status,
    super.key,
    this.customLabel,
  });

  final EdStatus status;
  final String? customLabel;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color fg, IconData icon) = switch (status) {
      EdStatus.aman => (
        AppTokens.mintSoft,
        AppTokens.teal,
        Icons.verified_outlined,
      ),
      EdStatus.mendekati6Bulan => (
        AppTokens.butter,
        AppTokens.amber,
        Icons.schedule_rounded,
      ),
      EdStatus.kritis3Bulan => (
        AppTokens.rose,
        AppTokens.crimson,
        Icons.warning_amber_rounded,
      ),
      EdStatus.kedaluwarsa => (
        AppTokens.crimson,
        Colors.white,
        Icons.block_rounded,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(7),
        border: Border.all(color: AppTokens.ink, width: 1.2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 12.5, color: fg),
          const SizedBox(width: 4),
          Text(
            customLabel ??
                (status == EdStatus.kedaluwarsa
                    ? 'KEDALUWARSA · DIBLOKIR'
                    : status.label),
            style: AppTokens.tabularStyle(
              TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                color: fg,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kerangka dialog modal Bento Taktil standar.
class BentoDialogShell extends StatelessWidget {
  const BentoDialogShell({
    required this.title,
    required this.icon,
    required this.child,
    super.key,
    this.subtitle,
    this.iconFill = AppTokens.mint,
    this.maxWidth = 540,
    this.actions = const <Widget>[],
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final Color iconFill;
  final double maxWidth;
  final Widget child;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: TactileCard(
          backgroundColor: AppTokens.surface,
          padding: const EdgeInsets.all(AppTokens.spaceLg),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: iconFill,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppTokens.ink,
                          width: AppTokens.tactileBorderWidth,
                        ),
                      ),
                      child: Icon(icon, color: AppTokens.ink, size: 21),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 17.5,
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                          ),
                          if (subtitle != null) ...<Widget>[
                            const SizedBox(height: 2),
                            Text(
                              subtitle!,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      icon: const Icon(Icons.close_rounded, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),
                child,
                if (actions.isNotEmpty) ...<Widget>[
                  const SizedBox(height: AppTokens.spaceLg),
                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: 10,
                    runSpacing: 8,
                    children: actions,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Helper format tanggal ringkas Indonesia (`DD/MM/YYYY`).
String formatTanggalIndo(DateTime dt, {bool sertakanJam = false}) {
  final local = dt.toLocal();
  final d = local.day.toString().padLeft(2, '0');
  final m = local.month.toString().padLeft(2, '0');
  final y = local.year;
  if (!sertakanJam) return '$d/$m/$y';
  final hh = local.hour.toString().padLeft(2, '0');
  final mm = local.minute.toString().padLeft(2, '0');
  return '$d/$m/$y $hh:$mm';
}
