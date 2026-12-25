import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/supplier_providers.dart';

/// Dialog / lembar formulir tambah & ubah Mitra Supplier / Pedagang Besar
/// Farmasi (PBF) bergaya Bento Taktil Mode Terang sesuai `DESIGN.md`.
class SupplierFormDialog extends ConsumerStatefulWidget {
  const SupplierFormDialog({
    super.key,
    this.existingSupplier,
  });

  final SupplierRow? existingSupplier;

  bool get isEditing => existingSupplier != null;

  /// Menghasilkan inisial 2 huruf dari nama PBF (mengabaikan awalan umum
  /// seperti `PT`, `CV`, `UD`, atau `APOTEK` bila ada kata berikutnya).
  static String extractInitials(String rawName) {
    final cleaned = rawName
        .trim()
        .replaceAll(RegExp(r'[^A-Za-z0-9\s]'), ' ')
        .trim();
    if (cleaned.isEmpty) return 'PF';

    final parts = cleaned
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    const prefixes = <String>{'PT', 'CV', 'UD', 'TB', 'PD'};
    final filtered = parts.length > 1
        ? parts.where((w) => !prefixes.contains(w.toUpperCase())).toList()
        : parts;

    final effective = filtered.isNotEmpty ? filtered : parts;
    if (effective.length >= 2) {
      return '${effective[0][0]}${effective[1][0]}'.toUpperCase();
    }
    final single = effective.first.toUpperCase();
    return single.length >= 2 ? single.substring(0, 2) : single;
  }

  /// Menampilkan formulir supplier secara adaptif:
  /// - Tablet (`>= 720px`): Dialog Bento terpusat (`maxWidth: 600`).
  /// - HP (`< 720px`): Modal Bottom Sheet yang menghormati tinggi keyboard.
  static Future<SupplierRow?> show(
    BuildContext context, {
    SupplierRow? existingSupplier,
  }) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if (screenWidth >= AppTokens.tabletBreakpoint) {
      return showDialog<SupplierRow>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return Dialog(
            backgroundColor: Colors.transparent,
            elevation: 0,
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: Container(
                decoration: BoxDecoration(
                  color: AppTokens.surface,
                  borderRadius: BorderRadius.circular(AppTokens.cardRadius),
                  border: Border.all(
                    color: AppTokens.ink,
                    width: AppTokens.tactileBorderWidth,
                  ),
                  boxShadow: AppTokens.tactileShadow,
                ),
                clipBehavior: Clip.antiAlias,
                child: SupplierFormDialog(
                  existingSupplier: existingSupplier,
                ),
              ),
            ),
          );
        },
      );
    }

    return showModalBottomSheet<SupplierRow>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Container(
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppTokens.cardRadius),
            ),
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: SupplierFormDialog(
            existingSupplier: existingSupplier,
          ),
        );
      },
    );
  }

  @override
  ConsumerState<SupplierFormDialog> createState() => _SupplierFormDialogState();
}

class _SupplierFormDialogState extends ConsumerState<SupplierFormDialog> {
  static const List<int> _terminPresets = <int>[0, 7, 14, 30, 45];

  late final TextEditingController _namaController;
  late final TextEditingController _noWaController;
  late final TextEditingController _terminHariController;
  late final TextEditingController _alamatController;
  late final TextEditingController _catatanController;

  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingSupplier;
    _namaController = TextEditingController(text: existing?.nama ?? '');
    _noWaController = TextEditingController(text: existing?.noWa ?? '');
    _terminHariController = TextEditingController(
      text: (existing?.terminHari ?? 30).toString(),
    );
    _alamatController = TextEditingController(text: existing?.alamat ?? '');
    _catatanController = TextEditingController(text: existing?.catatan ?? '');
  }

  @override
  void dispose() {
    _namaController.dispose();
    _noWaController.dispose();
    _terminHariController.dispose();
    _alamatController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  int get _parsedTerminHari {
    final raw = _terminHariController.text.trim();
    if (raw.isEmpty) return 0;
    final parsed = RupiahUtils.tryParseDigits(raw);
    if (parsed == null || parsed < 0) return 0;
    return parsed;
  }

  Future<PenggunaRow?> _resolveActiveActor() async {
    final current = ref.read(currentUserProvider);
    if (current != null) return current;

    final outletId = ref.read(activeOutletIdProvider);
    final users = await ref
        .read(authRepositoryProvider)
        .watchActiveUsers(outletId)
        .first;
    return users.isNotEmpty ? users.first : null;
  }

  Future<void> _handleSave() async {
    if (_isSaving) return;

    final cleanNama = _namaController.text.trim();
    if (cleanNama.isEmpty) {
      setState(() {
        _errorMessage =
            'Nama PBF / Supplier wajib diisi (contoh: PT Bina San Prima).';
      });
      return;
    }

    final terminRaw = _terminHariController.text.trim();
    final parsedTermin = terminRaw.isEmpty
        ? 0
        : RupiahUtils.tryParseDigits(terminRaw);
    if (parsedTermin == null || parsedTermin < 0) {
      setState(() {
        _errorMessage = 'Termin pembayaran harus berupa angka 0 hari atau lebih.';
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    try {
      final actor = await _resolveActiveActor();
      if (actor == null) {
        throw StateError(
          'Sesi petugas belum aktif. Silakan masuk kembali menggunakan PIN petugas.',
        );
      }

      final repo = ref.read(supplierRepositoryProvider);
      final outletId = ref.read(activeOutletIdProvider);
      final existing = widget.existingSupplier;

      final SupplierRow saved;
      if (existing == null) {
        saved = await repo.createSupplier(
          outletId: outletId,
          actor: actor,
          nama: cleanNama,
          noWa: _noWaController.text,
          terminHari: parsedTermin,
          alamat: _alamatController.text,
          catatan: _catatanController.text,
        );
      } else {
        saved = await repo.updateSupplier(
          id: existing.id,
          actor: actor,
          nama: cleanNama,
          noWa: _noWaController.text,
          terminHari: parsedTermin,
          alamat: _alamatController.text,
          catatan: _catatanController.text,
        );
      }

      if (!mounted) return;
      Navigator.of(context).pop(saved);
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = _friendlyErrorMessage(e);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  String _friendlyErrorMessage(Object error) {
    if (error is ArgumentError) {
      final msg = error.message?.toString().trim() ?? '';
      if (msg.isNotEmpty) return msg;
    }
    if (error is StateError) {
      return error.message;
    }
    return 'Gagal menyimpan data supplier. Periksa kembali isian formulir.';
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.90;
    final termin = _parsedTerminHari;
    final initials = SupplierFormDialog.extractInitials(_namaController.text);

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Header Dialog
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceLg,
              vertical: AppTokens.spaceMd,
            ),
            decoration: const BoxDecoration(
              color: AppTokens.paper,
              border: Border(
                bottom: BorderSide(
                  color: AppTokens.ink,
                  width: AppTokens.tactileBorderWidth,
                ),
              ),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppTokens.peach,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTokens.ink,
                      width: AppTokens.tactileBorderWidth,
                    ),
                    boxShadow: AppTokens.tactileShadowSm,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    initials,
                    style: AppTokens.tabularStyle(
                      const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppTokens.spaceSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        widget.isEditing
                            ? 'Ubah Mitra Supplier / PBF'
                            : 'Tambah Mitra Supplier / PBF',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppTokens.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Data kontak WhatsApp & termin faktur dipakai pada Surat Pesanan (PO).',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: AppTokens.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: _isSaving
                      ? null
                      : () => Navigator.of(context).maybePop(),
                  tooltip: 'Tutup formulir',
                  icon: const Icon(Icons.close_rounded, color: AppTokens.ink),
                ),
              ],
            ),
          ),

          // Isi Formulir
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                AppTokens.spaceLg,
                AppTokens.spaceMd,
                AppTokens.spaceLg,
                AppTokens.spaceMd + bottomInset,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  if (_errorMessage != null) ...<Widget>[
                    Container(
                      padding: const EdgeInsets.all(AppTokens.spaceSm),
                      decoration: BoxDecoration(
                        color: AppTokens.roseSoft,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppTokens.ink,
                          width: AppTokens.tactileBorderWidth,
                        ),
                      ),
                      child: Row(
                        children: <Widget>[
                          const Icon(
                            Icons.error_outline_rounded,
                            color: AppTokens.dangerText,
                            size: 20,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppTokens.dangerText,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                  ],

                  // Blok 1: Identitas & Kontak WhatsApp PBF
                  Container(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: AppTokens.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTokens.borderSubtle,
                        width: 1.2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const _SupplierFieldLabel(
                          label: 'Nama Resmi PBF / Distributor',
                          isRequired: true,
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _namaController,
                          textCapitalization: TextCapitalization.words,
                          textInputAction: TextInputAction.next,
                          onChanged: (_) {
                            setState(() {
                              if (_errorMessage != null) {
                                _errorMessage = null;
                              }
                            });
                          },
                          decoration: _inputDecoration(
                            hintText: 'Contoh: PT Bina San Prima (BSP)',
                            prefixIcon: Icons.local_shipping_outlined,
                          ),
                        ),
                        const SizedBox(height: AppTokens.spaceMd),
                        const _SupplierFieldLabel(
                          label: 'Nomor WhatsApp Salesman / Pemesanan PO',
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _noWaController,
                          keyboardType: TextInputType.phone,
                          textInputAction: TextInputAction.next,
                          style: AppTokens.tabularStyle(
                            const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              color: AppTokens.ink,
                            ),
                          ),
                          decoration: _inputDecoration(
                            hintText: 'Contoh: 6281234567890',
                            prefixIcon: Icons.chat_outlined,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Gunakan awalan 62 atau 08 agar pengiriman PO via WhatsApp (SOP-04) langsung terhubung.',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: AppTokens.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTokens.spaceMd),

                  // Blok 2: Termin Pembayaran Faktur
                  Container(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: termin == 0
                          ? AppTokens.mintSoft
                          : AppTokens.butterSoft,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTokens.ink,
                        width: AppTokens.tactileBorderWidth,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const _SupplierFieldLabel(
                          label: 'Termin Pembayaran Faktur (Hari)',
                          isRequired: true,
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _terminPresets.map((hari) {
                            final isSelected = termin == hari;
                            final label = hari == 0
                                ? 'Tunai (0 Hari)'
                                : 'Tempo $hari Hari';
                            return Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? (hari == 0
                                          ? AppTokens.mint
                                          : AppTokens.butter)
                                    : AppTokens.surface,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppTokens.ink,
                                  width: isSelected
                                      ? AppTokens.tactileBorderWidth
                                      : 1.2,
                                ),
                                boxShadow: isSelected
                                    ? AppTokens.tactileShadowSm
                                    : null,
                              ),
                              child: Material(
                                type: MaterialType.transparency,
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _terminHariController.text = hari
                                          .toString();
                                      _errorMessage = null;
                                    });
                                  },
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    constraints: const BoxConstraints(
                                      minHeight: 40,
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    child: Text(
                                      label,
                                      style: AppTokens.tabularStyle(
                                        TextStyle(
                                          fontSize: 12,
                                          fontWeight: isSelected
                                              ? FontWeight.w800
                                              : FontWeight.w700,
                                          color: AppTokens.ink,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: AppTokens.spaceSm),
                        TextField(
                          controller: _terminHariController,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.next,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          style: AppTokens.tabularStyle(
                            const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                          ),
                          onChanged: (_) => setState(() {}),
                          decoration: _inputDecoration(
                            hintText: '0 untuk Tunai, atau mis. 30',
                            prefixIcon: Icons.event_note_outlined,
                            suffixText: 'hari',
                            fillColor: AppTokens.surface,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          termin == 0
                              ? 'Status Tunai: faktur dibayar lunas / COD saat barang diterima.'
                              : 'Status Tempo $termin Hari: faktur penerimaan otomatis tercatat ke daftar jatuh tempo hutang PBF (SOP-05).',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: termin == 0
                                ? AppTokens.primary
                                : AppTokens.warningText,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: AppTokens.spaceMd),

                  // Blok 3: Alamat & Catatan
                  Container(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    decoration: BoxDecoration(
                      color: AppTokens.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppTokens.borderSubtle,
                        width: 1.2,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        const _SupplierFieldLabel(
                          label: 'Alamat Kantor / Cabang PBF (Opsional)',
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _alamatController,
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.next,
                          maxLines: 2,
                          minLines: 1,
                          decoration: _inputDecoration(
                            hintText:
                                'Contoh: Kawasan Industri Soekarno-Hatta, Bandung',
                            prefixIcon: Icons.location_on_outlined,
                          ),
                        ),
                        const SizedBox(height: AppTokens.spaceMd),
                        const _SupplierFieldLabel(
                          label: 'Catatan Produk / Jadwal Kirim (Opsional)',
                        ),
                        const SizedBox(height: 6),
                        TextField(
                          controller: _catatanController,
                          textCapitalization: TextCapitalization.sentences,
                          textInputAction: TextInputAction.done,
                          maxLines: 2,
                          minLines: 1,
                          onSubmitted: (_) => _handleSave(),
                          decoration: _inputDecoration(
                            hintText:
                                'Contoh: PBF obat generik & ethical, pengantaran Selasa & Jumat',
                            prefixIcon: Icons.notes_rounded,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Footer Tombol Aksi
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceLg,
              vertical: AppTokens.spaceMd,
            ),
            decoration: const BoxDecoration(
              color: AppTokens.paper,
              border: Border(
                top: BorderSide(
                  color: AppTokens.ink,
                  width: AppTokens.tactileBorderWidth,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                _DialogTactileButton(
                  label: 'Batal',
                  backgroundColor: AppTokens.surface,
                  onTap: _isSaving
                      ? null
                      : () => Navigator.of(context).maybePop(),
                ),
                const SizedBox(width: AppTokens.spaceSm),
                _DialogTactileButton(
                  label: _isSaving ? 'Menyimpan...' : 'Simpan Supplier',
                  icon: Icons.check_rounded,
                  backgroundColor: AppTokens.mint,
                  onTap: _isSaving ? null : _handleSave,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hintText,
    IconData? prefixIcon,
    String? suffixText,
    Color fillColor = AppTokens.paper,
  }) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: fillColor,
      prefixIcon: prefixIcon != null
          ? Icon(prefixIcon, size: 19, color: AppTokens.inkMuted)
          : null,
      suffixText: suffixText,
      suffixStyle: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w700,
        color: AppTokens.inkMuted,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppTokens.borderSubtle, width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
      ),
    );
  }
}

class _SupplierFieldLabel extends StatelessWidget {
  const _SupplierFieldLabel({
    required this.label,
    this.isRequired = false,
  });

  final String label;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppTokens.ink,
            ),
          ),
        ),
        if (isRequired)
          const Text(
            ' *',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: AppTokens.dangerText,
            ),
          ),
      ],
    );
  }
}

class _DialogTactileButton extends StatelessWidget {
  const _DialogTactileButton({
    required this.label,
    required this.backgroundColor,
    required this.onTap,
    this.icon,
  });

  final String label;
  final Color backgroundColor;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Container(
      decoration: BoxDecoration(
        color: enabled ? backgroundColor : AppTokens.canvasSubtle,
        borderRadius: BorderRadius.circular(12),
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
          borderRadius: BorderRadius.circular(12),
          child: Container(
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (icon != null) ...<Widget>[
                  Icon(
                    icon,
                    size: 18,
                    color: enabled ? AppTokens.ink : AppTokens.inkMuted,
                  ),
                  const SizedBox(width: 6),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: enabled ? AppTokens.ink : AppTokens.inkMuted,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
