import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/constants/app_constants.dart';
import '../../features/auth/providers/auth_providers.dart';
import '../../features/produk/data/produk_repository.dart';
import '../theme/app_tokens.dart';
import 'tactile_pin_keypad.dart';

export '../../features/produk/data/produk_repository.dart'
    show DeleteMasterOutcome, DeleteMasterStatus;

enum _PegawaiDeleteMode {
  requestToOwner,
  ownerPinOnTablet,
}

/// Dialog persetujuan penghapusan master data (`Obat` / `Supplier`) sesuai
/// aturan bisnis Apotek SuperApp (`AGENTS.md` & `docs/rencana_teknis.md`).
///
/// - Bila pengguna aktif adalah **Pemilik**: menampilkan konfirmasi hapus
///   dengan kolom alasan opsional + tombol taktil `Hapus Sekarang`.
/// - Bila pengguna aktif adalah **Pegawai**: menyediakan 2 jalur resmi:
///   1. **Kirim Permintaan ke Pemilik** (masuk ke antrean `persetujuans`
///      berstatus `menunggu`).
///   2. **Otorisasi PIN Pemilik di Tablet** (verifikasi PIN Pemilik 4-6 digit
///      secara offline; bila PIN salah, pesan tampil di dalam dialog tanpa
///      menutup dialog).
class OwnerApprovalDeleteDialog extends ConsumerStatefulWidget {
  const OwnerApprovalDeleteDialog({
    required this.itemTitle,
    required this.itemTypeLabel,
    required this.onExecuteDelete,
    super.key,
  });

  final String itemTitle;
  final String itemTypeLabel;
  final Future<DeleteMasterOutcome> Function({
    String? ownerPin,
    String? alasan,
  }) onExecuteDelete;

  static Future<DeleteMasterOutcome?> show(
    BuildContext context, {
    required String itemTitle,
    required String itemTypeLabel,
    required Future<DeleteMasterOutcome> Function({
      String? ownerPin,
      String? alasan,
    }) onExecuteDelete,
  }) {
    return showDialog<DeleteMasterOutcome>(
      context: context,
      barrierDismissible: true,
      builder: (context) => OwnerApprovalDeleteDialog(
        itemTitle: itemTitle,
        itemTypeLabel: itemTypeLabel,
        onExecuteDelete: onExecuteDelete,
      ),
    );
  }

  @override
  ConsumerState<OwnerApprovalDeleteDialog> createState() =>
      _OwnerApprovalDeleteDialogState();
}

class _OwnerApprovalDeleteDialogState
    extends ConsumerState<OwnerApprovalDeleteDialog> {
  final TextEditingController _alasanController = TextEditingController();
  final GlobalKey<TactilePinKeypadState> _keypadKey =
      GlobalKey<TactilePinKeypadState>();

  _PegawaiDeleteMode _mode = _PegawaiDeleteMode.requestToOwner;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _alasanController.dispose();
    super.dispose();
  }

  String? get _cleanAlasan {
    final trimmed = _alasanController.text.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  Future<void> _submitDelete({String? ownerPin}) async {
    if (_isSubmitting) return;

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final outcome = await widget.onExecuteDelete(
        ownerPin: ownerPin,
        alasan: _cleanAlasan,
      );
      if (!mounted) return;
      Navigator.of(context).pop(outcome);
    } on ArgumentError catch (e) {
      if (!mounted) return;
      _keypadKey.currentState?.clearPin();
      setState(() {
        _isSubmitting = false;
        _errorMessage =
            e.message?.toString() ?? 'PIN Pemilik tidak sesuai. Coba lagi.';
      });
    } on StateError catch (e) {
      if (!mounted) return;
      _keypadKey.currentState?.clearPin();
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.message;
      });
    } on Object {
      if (!mounted) return;
      _keypadKey.currentState?.clearPin();
      setState(() {
        _isSubmitting = false;
        _errorMessage =
            'Gagal memproses penghapusan ${widget.itemTypeLabel}. Silakan coba lagi.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentUser = ref.watch(currentUserProvider);
    final isPemilik = currentUser?.peran == PeranPengguna.pemilik.kode;

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Container(
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: AppTokens.cardBorderRadius,
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
            boxShadow: AppTokens.tactileShadow,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildHeader(theme, isPemilik: isPemilik),
                const SizedBox(height: AppTokens.spaceMd),
                _buildTargetBanner(theme),
                const SizedBox(height: AppTokens.spaceMd),
                if (!isPemilik) ...<Widget>[
                  _buildPegawaiModeSelector(theme),
                  const SizedBox(height: AppTokens.spaceMd),
                ],
                _buildAlasanField(theme, isPemilik: isPemilik),
                if (!isPemilik &&
                    _mode == _PegawaiDeleteMode.ownerPinOnTablet) ...<Widget>[
                  const SizedBox(height: AppTokens.spaceMd),
                  Center(
                    child: TactilePinKeypad(
                      key: _keypadKey,
                      autofocus: false,
                      buttonHeight: 60.0,
                      headerTitle: 'PIN Pemilik Apotek',
                      headerSubtitle:
                          'Minta Pemilik memasukkan 4-6 digit PIN di tablet ini',
                      submitLabel: 'Otorisasi & Hapus',
                      submitIcon: Icons.verified_user_rounded,
                      errorText: _errorMessage,
                      isBusy: _isSubmitting,
                      onChanged: (_) {
                        if (_errorMessage != null) {
                          setState(() {
                            _errorMessage = null;
                          });
                        }
                      },
                      onSubmit: (pin) => _submitDelete(ownerPin: pin),
                    ),
                  ),
                  const SizedBox(height: AppTokens.spaceSm),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: const Text('Batal'),
                    ),
                  ),
                ] else ...<Widget>[
                  if (_errorMessage != null) ...<Widget>[
                    const SizedBox(height: AppTokens.spaceSm),
                    _buildErrorBanner(theme, _errorMessage!),
                  ],
                  const SizedBox(height: AppTokens.spaceLg),
                  _buildActionButtons(isPemilik: isPemilik),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, {required bool isPemilik}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppTokens.rose,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
          ),
          child: const Icon(
            Icons.delete_outline_rounded,
            color: AppTokens.ink,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                isPemilik
                    ? 'Hapus ${widget.itemTypeLabel}'
                    : 'Persetujuan Hapus ${widget.itemTypeLabel}',
                style: (theme.textTheme.titleLarge ??
                        const TextStyle(fontSize: 18))
                    .copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                isPemilik
                    ? 'Data dinonaktifkan secara aman dan tercatat di riwayat audit.'
                    : 'Penghapusan data master wajib disetujui oleh Pemilik Apotek.',
                style: (theme.textTheme.bodySmall ??
                        const TextStyle(fontSize: 12))
                    .copyWith(
                      color: AppTokens.inkMuted,
                    ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
          tooltip: 'Tutup dialog',
          icon: const Icon(Icons.close_rounded, size: 20),
        ),
      ],
    );
  }

  Widget _buildTargetBanner(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTokens.roseSoft,
        borderRadius: AppTokens.controlBorderRadius,
        border: Border.all(color: AppTokens.ink, width: 1.5),
      ),
      child: Row(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: AppTokens.ink,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              widget.itemTypeLabel.toUpperCase(),
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: 0.3,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              widget.itemTitle,
              style: (theme.textTheme.titleSmall ??
                      const TextStyle(fontSize: 14))
                  .copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPegawaiModeSelector(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text(
          'Pilih Cara Persetujuan',
          style: (theme.textTheme.labelLarge ?? const TextStyle(fontSize: 13))
              .copyWith(
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
        ),
        const SizedBox(height: 8),
        _ModeOptionTile(
          title: 'Kirim Permintaan ke Pemilik',
          subtitle:
              'Masuk antrean persetujuan Pemilik, data belum terhapus sekarang.',
          icon: Icons.send_outlined,
          isSelected: _mode == _PegawaiDeleteMode.requestToOwner,
          selectedColor: AppTokens.butterSoft,
          enabled: !_isSubmitting,
          onTap: () {
            setState(() {
              _mode = _PegawaiDeleteMode.requestToOwner;
              _errorMessage = null;
            });
          },
        ),
        const SizedBox(height: 8),
        _ModeOptionTile(
          title: 'Otorisasi PIN Pemilik di Tablet',
          subtitle:
              'Pemilik memasukkan PIN langsung di tablet ini untuk hapus sekarang.',
          icon: Icons.pin_outlined,
          isSelected: _mode == _PegawaiDeleteMode.ownerPinOnTablet,
          selectedColor: AppTokens.skySoft,
          enabled: !_isSubmitting,
          onTap: () {
            setState(() {
              _mode = _PegawaiDeleteMode.ownerPinOnTablet;
              _errorMessage = null;
            });
          },
        ),
      ],
    );
  }

  Widget _buildAlasanField(ThemeData theme, {required bool isPemilik}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          isPemilik
              ? 'Alasan Penghapusan (Opsional)'
              : 'Alasan Penghapusan untuk Pemilik',
          style: (theme.textTheme.labelLarge ?? const TextStyle(fontSize: 13))
              .copyWith(
                fontWeight: FontWeight.w700,
                color: AppTokens.ink,
              ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: _alasanController,
          enabled: !_isSubmitting,
          maxLines: 2,
          textInputAction: TextInputAction.done,
          decoration: const InputDecoration(
            hintText: 'Contoh: Data ganda atau produk sudah tidak dijual',
          ),
        ),
      ],
    );
  }

  Widget _buildErrorBanner(ThemeData theme, String message) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppTokens.roseSoft,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppTokens.danger, width: 1.5),
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.error_outline_rounded,
            size: 18,
            color: AppTokens.dangerText,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: (theme.textTheme.bodySmall ??
                      const TextStyle(fontSize: 12))
                  .copyWith(
                    color: AppTokens.dangerText,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons({required bool isPemilik}) {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 10,
      runSpacing: 10,
      children: <Widget>[
        OutlinedButton(
          onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        if (isPemilik)
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: AppTokens.controlBorderRadius,
              boxShadow: _isSubmitting ? null : AppTokens.tactileShadowSm,
            ),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppTokens.danger,
                foregroundColor: Colors.white,
                iconColor: Colors.white,
              ),
              onPressed: _isSubmitting ? null : () => _submitDelete(),
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.delete_forever_rounded, size: 19),
              label: Text(_isSubmitting ? 'Menghapus...' : 'Hapus Sekarang'),
            ),
          )
        else
          DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: AppTokens.controlBorderRadius,
              boxShadow: _isSubmitting ? null : AppTokens.tactileShadowSm,
            ),
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: AppTokens.butter,
                foregroundColor: AppTokens.ink,
                iconColor: AppTokens.ink,
              ),
              onPressed: _isSubmitting ? null : () => _submitDelete(),
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppTokens.ink,
                      ),
                    )
                  : const Icon(Icons.send_rounded, size: 18),
              label: Text(
                _isSubmitting ? 'Mengirim...' : 'Kirim Permintaan ke Pemilik',
              ),
            ),
          ),
      ],
    );
  }
}

class _ModeOptionTile extends StatelessWidget {
  const _ModeOptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.selectedColor,
    required this.enabled,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final Color selectedColor;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Semantics(
      button: true,
      selected: isSelected,
      label: title,
      child: Material(
        color: isSelected ? selectedColor : AppTokens.paper,
        shape: RoundedRectangleBorder(
          borderRadius: AppTokens.controlBorderRadius,
          side: BorderSide(
            color: AppTokens.ink,
            width: isSelected ? 2.0 : 1.4,
          ),
        ),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: AppTokens.controlBorderRadius,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: <Widget>[
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: isSelected ? AppTokens.surface : AppTokens.canvasSubtle,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: AppTokens.ink, width: 1.4),
                  ),
                  child: Icon(icon, size: 18, color: AppTokens.ink),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        title,
                        style: (theme.textTheme.labelLarge ??
                                const TextStyle(fontSize: 13))
                            .copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: (theme.textTheme.bodySmall ??
                                const TextStyle(fontSize: 11.5))
                            .copyWith(
                              color: AppTokens.inkMuted,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  isSelected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  size: 20,
                  color: isSelected ? AppTokens.ink : AppTokens.inkMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
