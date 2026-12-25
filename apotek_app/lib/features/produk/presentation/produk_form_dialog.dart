import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/golongan_badge.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/harga_calculator.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/produk_providers.dart';
import 'barcode_scanner_sheet.dart';

/// Mode masukan harga beli pada kalkulator harga farmasi.
enum HargaBeliInputMode {
  perStrip,
  perBox,
}

/// Dialog / lembar formulir tambah & ubah Sediaan Obat bergaya Bento Taktil
/// Mode Terang sesuai `DESIGN.md`.
///
/// Seluruh perhitungan HPP per satuan, margin persen, konversi box, dan
/// pembulatan harga jual ke kelipatan Rp500 memakai `int` murni tanpa `double`.
class ProdukFormDialog extends ConsumerStatefulWidget {
  const ProdukFormDialog({
    super.key,
    this.existingProduk,
    this.initialBarcode,
  });

  final ProdukRow? existingProduk;
  final String? initialBarcode;

  bool get isEditing => existingProduk != null;

  /// Menampilkan formulir sediaan obat secara adaptif:
  /// - Tablet (`>= 720px`): Dialog Bento terpusat (`maxWidth: 680`).
  /// - HP (`< 720px`): Modal Bottom Sheet penuh yang aman terhadap keyboard.
  static Future<ProdukRow?> show(
    BuildContext context, {
    ProdukRow? existingProduk,
    String? initialBarcode,
  }) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    if (screenWidth >= AppTokens.tabletBreakpoint) {
      return showDialog<ProdukRow>(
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
              constraints: const BoxConstraints(maxWidth: 680),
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
                child: ProdukFormDialog(
                  existingProduk: existingProduk,
                  initialBarcode: initialBarcode,
                ),
              ),
            ),
          );
        },
      );
    }

    return showModalBottomSheet<ProdukRow>(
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
          child: ProdukFormDialog(
            existingProduk: existingProduk,
            initialBarcode: initialBarcode,
          ),
        );
      },
    );
  }

  @override
  ConsumerState<ProdukFormDialog> createState() => _ProdukFormDialogState();
}

class _ProdukFormDialogState extends ConsumerState<ProdukFormDialog> {
  late final TextEditingController _namaController;
  late final TextEditingController _barcodeController;
  late final TextEditingController _kategoriController;
  late final TextEditingController _satuanDasarController;
  late final TextEditingController _isiPerBoxController;
  late final TextEditingController _stokMinimumController;
  late final TextEditingController _rakController;
  late final TextEditingController _hargaBeliController;
  late final TextEditingController _marginController;
  late final TextEditingController _hargaJualController;

  late GolonganObat _selectedGolongan;
  late bool _wajibResep;
  HargaBeliInputMode _hargaInputMode = HargaBeliInputMode.perStrip;

  bool _autoSyncHargaJual = true;
  bool _marginEditedManually = false;
  bool _didApplyInitialEffectiveMargin = false;
  bool _isGeneratingInternalCode = false;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingProduk;
    final initialGolongan = existing != null
        ? GolonganObat.fromKode(existing.golongan)
        : GolonganObat.bebas;

    _selectedGolongan = initialGolongan;
    _wajibResep = existing?.wajibResep ?? initialGolongan.defaultWajibResep;
    _autoSyncHargaJual = existing == null;
    _marginEditedManually = existing?.marginPersen != null;

    _namaController = TextEditingController(text: existing?.nama ?? '');
    _barcodeController = TextEditingController(
      text: existing?.barcode ?? (widget.initialBarcode?.trim() ?? ''),
    );
    _kategoriController = TextEditingController(text: existing?.kategori ?? '');
    _satuanDasarController = TextEditingController(
      text: existing?.satuanDasar ?? AppConstants.defaultSatuanDasar,
    );
    _isiPerBoxController = TextEditingController(
      text: (existing?.isiPerBox ?? 10).toString(),
    );
    _stokMinimumController = TextEditingController(
      text: (existing?.stokMinimum ?? 0).toString(),
    );
    _rakController = TextEditingController(text: existing?.rak ?? '');

    final initialHargaBeli = existing?.hargaBeliTerakhir ?? 0;
    _hargaBeliController = TextEditingController(
      text: initialHargaBeli > 0
          ? RupiahUtils.format(initialHargaBeli, pakaiSimbol: false)
          : '',
    );

    final initialMargin =
        existing?.marginPersen ?? initialGolongan.defaultMarginPersen;
    _marginController = TextEditingController(text: initialMargin.toString());

    final initialHargaJual = existing?.hargaJual ?? 0;
    _hargaJualController = TextEditingController(
      text: initialHargaJual > 0
          ? RupiahUtils.format(initialHargaJual, pakaiSimbol: false)
          : '',
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _barcodeController.dispose();
    _kategoriController.dispose();
    _satuanDasarController.dispose();
    _isiPerBoxController.dispose();
    _stokMinimumController.dispose();
    _rakController.dispose();
    _hargaBeliController.dispose();
    _marginController.dispose();
    _hargaJualController.dispose();
    super.dispose();
  }

  String get _effectiveSatuanLabel {
    final raw = _satuanDasarController.text.trim();
    return raw.isEmpty ? AppConstants.defaultSatuanDasar : raw;
  }

  int get _effectiveIsiPerBox {
    final parsed = RupiahUtils.tryParseDigits(_isiPerBoxController.text);
    if (parsed == null || parsed < 1) return 1;
    return parsed;
  }

  int get _parsedMarginPersen {
    final parsed = RupiahUtils.tryParseDigits(_marginController.text);
    if (parsed == null || parsed < 0) return 0;
    return parsed;
  }

  int get _parsedRawHargaBeli {
    final parsed = RupiahUtils.tryParseDigits(_hargaBeliController.text);
    if (parsed == null || parsed < 0) return 0;
    return parsed;
  }

  int get _computedHargaBeliPerSatuan {
    final rawInput = _parsedRawHargaBeli;
    if (rawInput <= 0) return 0;
    if (_hargaInputMode == HargaBeliInputMode.perStrip) {
      return rawInput;
    }
    return HargaCalculator.hitungHargaBeliPerSatuan(
      hargaBeliPerBox: rawInput,
      isiPerBox: _effectiveIsiPerBox,
    );
  }

  int get _recommendedHargaJual {
    final hppSatuan = _computedHargaBeliPerSatuan;
    if (hppSatuan <= 0) return 0;
    return HargaCalculator.hitungHargaJual(
      hargaBeliPerSatuan: hppSatuan,
      marginPersen: _parsedMarginPersen,
    );
  }

  int get _effectiveHargaJual {
    final manual = RupiahUtils.tryParseDigits(_hargaJualController.text);
    if (manual != null && manual > 0) {
      return manual;
    }
    return _recommendedHargaJual;
  }

  void _syncRecommendedToHargaJualIfAuto() {
    if (!_autoSyncHargaJual) return;
    final rec = _recommendedHargaJual;
    _hargaJualController.text = rec > 0
        ? RupiahUtils.format(rec, pakaiSimbol: false)
        : '';
  }

  void _applyRecommendationNow() {
    final rec = _recommendedHargaJual;
    setState(() {
      _autoSyncHargaJual = true;
      _hargaJualController.text = rec > 0
          ? RupiahUtils.format(rec, pakaiSimbol: false)
          : '';
      _errorMessage = null;
    });
  }

  void _selectGolongan(GolonganObat golongan, Map<String, int> marginMap) {
    setState(() {
      _selectedGolongan = golongan;
      if (!widget.isEditing) {
        final targetMargin =
            marginMap[golongan.kode] ?? golongan.defaultMarginPersen;
        _marginController.text = targetMargin.toString();
        _marginEditedManually = false;
        _wajibResep = golongan.defaultWajibResep;
      } else if (golongan == GolonganObat.keras) {
        _wajibResep = true;
      }
      _syncRecommendedToHargaJualIfAuto();
      _errorMessage = null;
    });
  }

  void _switchHargaBeliMode(HargaBeliInputMode nextMode) {
    if (_hargaInputMode == nextMode) return;
    final currentRaw = _parsedRawHargaBeli;
    final isi = _effectiveIsiPerBox;

    setState(() {
      if (currentRaw > 0) {
        if (nextMode == HargaBeliInputMode.perBox) {
          final convertedBox = currentRaw * isi;
          _hargaBeliController.text = RupiahUtils.format(
            convertedBox,
            pakaiSimbol: false,
          );
        } else {
          final convertedStrip = HargaCalculator.hitungHargaBeliPerSatuan(
            hargaBeliPerBox: currentRaw,
            isiPerBox: isi,
          );
          _hargaBeliController.text = RupiahUtils.format(
            convertedStrip,
            pakaiSimbol: false,
          );
        }
      }
      _hargaInputMode = nextMode;
      _syncRecommendedToHargaJualIfAuto();
    });
  }

  Future<void> _handleScanBarcode() async {
    final scanned = await BarcodeScannerSheet.show(
      context,
      title: 'Pindai Barcode Kemasan Obat',
      subtitle:
          'Arahkan kamera ke barcode kemasan, atau ketik kode secara manual.',
      initialManualCode: _barcodeController.text.trim(),
    );
    if (!mounted || scanned == null || scanned.trim().isEmpty) return;

    setState(() {
      _barcodeController.text = scanned.trim();
      _errorMessage = null;
    });
  }

  Future<void> _handleGenerateInternalCode() async {
    if (_isGeneratingInternalCode) return;
    setState(() {
      _isGeneratingInternalCode = true;
      _errorMessage = null;
    });

    try {
      final outletId = ref.read(activeOutletIdProvider);
      final repo = ref.read(produkRepositoryProvider);
      final generated = await repo.generateUniqueInternalBarcode(outletId);
      if (!mounted) return;
      setState(() {
        _barcodeController.text = generated;
      });
    } on Object catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = _friendlyErrorMessage(e);
      });
    } finally {
      if (mounted) {
        setState(() {
          _isGeneratingInternalCode = false;
        });
      }
    }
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
            'Nama sediaan obat wajib diisi (contoh: Paracetamol 500 mg Tablet).';
      });
      return;
    }

    final parsedIsiBox = RupiahUtils.tryParseDigits(_isiPerBoxController.text);
    if (parsedIsiBox == null || parsedIsiBox < 1) {
      setState(() {
        _errorMessage = 'Isi per 1 box minimal 1 satuan.';
      });
      return;
    }

    final stokMinRaw = _stokMinimumController.text.trim();
    final parsedStokMin = stokMinRaw.isEmpty
        ? 0
        : RupiahUtils.tryParseDigits(stokMinRaw);
    if (parsedStokMin == null || parsedStokMin < 0) {
      setState(() {
        _errorMessage = 'Batas stok minimum harus berupa angka 0 atau lebih.';
      });
      return;
    }

    final marginRaw = _marginController.text.trim();
    final parsedMargin = marginRaw.isEmpty
        ? _selectedGolongan.defaultMarginPersen
        : RupiahUtils.tryParseDigits(marginRaw);
    if (parsedMargin == null || parsedMargin < 0) {
      setState(() {
        _errorMessage = 'Margin keuntungan (%) tidak boleh negatif.';
      });
      return;
    }

    final hargaBeliSatuan = _computedHargaBeliPerSatuan;
    final hargaJualRaw = _hargaJualController.text.trim();
    final parsedHargaJualManual = hargaJualRaw.isEmpty
        ? null
        : RupiahUtils.tryParseDigits(hargaJualRaw);

    if (hargaJualRaw.isNotEmpty &&
        (parsedHargaJualManual == null || parsedHargaJualManual < 0)) {
      setState(() {
        _errorMessage = 'Harga jual per satuan harus berupa nominal Rupiah valid.';
      });
      return;
    }

    final finalHargaJual =
        (parsedHargaJualManual != null && parsedHargaJualManual > 0)
        ? parsedHargaJualManual
        : _recommendedHargaJual;

    if (finalHargaJual <= 0) {
      setState(() {
        _errorMessage =
            'Isi harga beli untuk menghitung otomatis atau masukkan harga jual per $_effectiveSatuanLabel.';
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

      final repo = ref.read(produkRepositoryProvider);
      final outletId = ref.read(activeOutletIdProvider);
      final existing = widget.existingProduk;

      final ProdukRow saved;
      if (existing == null) {
        saved = await repo.createProduk(
          outletId: outletId,
          actor: actor,
          barcode: _barcodeController.text,
          nama: cleanNama,
          golongan: _selectedGolongan,
          kategori: _kategoriController.text,
          satuanDasar: _effectiveSatuanLabel,
          isiPerBox: parsedIsiBox,
          stokMinimum: parsedStokMin,
          marginPersen: parsedMargin,
          hargaBeliTerakhir: hargaBeliSatuan,
          hargaJualManual: finalHargaJual,
          wajibResep: _wajibResep,
          rak: _rakController.text,
        );
      } else {
        saved = await repo.updateProduk(
          id: existing.id,
          actor: actor,
          barcode: _barcodeController.text,
          nama: cleanNama,
          golongan: _selectedGolongan,
          kategori: _kategoriController.text,
          satuanDasar: _effectiveSatuanLabel,
          isiPerBox: parsedIsiBox,
          stokMinimum: parsedStokMin,
          marginPersen: parsedMargin,
          hargaBeliTerakhir: hargaBeliSatuan,
          hargaJual: finalHargaJual,
          wajibResep: _wajibResep,
          rak: _rakController.text,
          resetPerluCekHarga: true,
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
    if (error is FormatException) {
      return error.message;
    }
    return 'Gagal menyimpan data obat. Periksa kembali isian formulir.';
  }

  @override
  Widget build(BuildContext context) {
    final marginMapAsync = ref.watch(effectiveMarginMapProvider);
    final effectiveMarginMap =
        marginMapAsync.valueOrNull ?? GolonganObat.defaultMarginMap;

    if (!_didApplyInitialEffectiveMargin && marginMapAsync.hasValue) {
      _didApplyInitialEffectiveMargin = true;
      if (!widget.isEditing && !_marginEditedManually) {
        final target =
            effectiveMarginMap[_selectedGolongan.kode] ??
            _selectedGolongan.defaultMarginPersen;
        if (_marginController.text != target.toString()) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            setState(() {
              _marginController.text = target.toString();
              _syncRecommendedToHargaJualIfAuto();
            });
          });
        }
      }
    }

    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.90;

    return ConstrainedBox(
      constraints: BoxConstraints(maxHeight: maxHeight),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _buildHeader(context),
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
                  if (widget.existingProduk?.perluCekHarga == true) ...<Widget>[
                    _buildPerluCekHargaBanner(),
                    const SizedBox(height: AppTokens.spaceMd),
                  ],
                  if (_errorMessage != null) ...<Widget>[
                    _buildErrorBanner(_errorMessage!),
                    const SizedBox(height: AppTokens.spaceMd),
                  ],
                  _buildIdentitasBarcodeBlock(effectiveMarginMap),
                  const SizedBox(height: AppTokens.spaceMd),
                  _buildKemasanRakBlock(),
                  const SizedBox(height: AppTokens.spaceMd),
                  _buildKalkulatorHargaBlock(),
                ],
              ),
            ),
          ),
          _buildFooterActions(context),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final spec = GolonganVisualSpec.of(_selectedGolongan);

    return Container(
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
              color: spec.badgeFill,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTokens.ink,
                width: AppTokens.tactileBorderWidth,
              ),
              boxShadow: AppTokens.tactileShadowSm,
            ),
            alignment: Alignment.center,
            child: Text(
              spec.shortCode,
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
                      ? 'Ubah Data Sediaan Obat'
                      : 'Tambah Sediaan Obat Baru',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.isEditing
                      ? 'Perbarui identitas kemasan, lokasi rak, atau harga jual per satuan.'
                      : 'Lengkapi identitas obat, isi kemasan box, dan kalkulasi harga Rp500.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppTokens.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: _isSaving ? null : () => Navigator.of(context).maybePop(),
            tooltip: 'Tutup formulir',
            icon: const Icon(Icons.close_rounded, color: AppTokens.ink),
          ),
        ],
      ),
    );
  }

  Widget _buildPerluCekHargaBanner() {
    final lama = widget.existingProduk!;
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: AppTokens.butterSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppTokens.butter,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTokens.ink, width: 1.5),
            ),
            child: const Icon(
              Icons.price_change_outlined,
              size: 18,
              color: AppTokens.ink,
            ),
          ),
          const SizedBox(width: AppTokens.spaceSm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                const Text(
                  'Harga Jual Perlu Ditinjau',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Harga beli terakhir tercatat naik menjadi ${RupiahUtils.format(lama.hargaBeliTerakhir)} per ${lama.satuanDasar}. Sesuaikan harga jual atau klik Pakai Rekomendasi sebelum menyimpan.',
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.warningText,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorBanner(String message) {
    return Container(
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
              message,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTokens.dangerText,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIdentitasBarcodeBlock(Map<String, int> marginMap) {
    return _FormBentoSection(
      stepBadge: '1',
      title: 'Identitas & Kode Barcode',
      backgroundColor: AppTokens.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const _FieldLabel(
            label: 'Nama Sediaan Obat & Kekuatan Dosis',
            isRequired: true,
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _namaController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_errorMessage != null) {
                setState(() => _errorMessage = null);
              }
            },
            decoration: _bentoInputDecoration(
              hintText: 'Contoh: Paracetamol 500 mg Tablet',
              prefixIcon: Icons.medication_outlined,
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const _FieldLabel(
            label: 'Kode Barcode Kemasan / Kode Internal',
          ),
          const SizedBox(height: 6),
          LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 470;
              final barcodeField = TextField(
                controller: _barcodeController,
                textInputAction: TextInputAction.next,
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                onChanged: (_) {
                  if (_errorMessage != null) {
                    setState(() => _errorMessage = null);
                  }
                },
                decoration: _bentoInputDecoration(
                  hintText: 'Scan kemasan atau buat kode APT-...',
                  prefixIcon: Icons.qr_code_2_rounded,
                ),
              );

              final scanBtn = _TactileActionButton(
                label: 'Scan',
                icon: Icons.qr_code_scanner_rounded,
                backgroundColor: AppTokens.skySoft,
                onTap: _handleScanBarcode,
              );

              final internalBtn = _TactileActionButton(
                label: _isGeneratingInternalCode ? 'Membuat...' : 'Kode Internal',
                icon: Icons.tag_rounded,
                backgroundColor: AppTokens.butterSoft,
                onTap: _isGeneratingInternalCode
                    ? null
                    : _handleGenerateInternalCode,
              );

              if (isNarrow) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    barcodeField,
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        Expanded(child: scanBtn),
                        const SizedBox(width: 8),
                        Expanded(child: internalBtn),
                      ],
                    ),
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Expanded(child: barcodeField),
                  const SizedBox(width: 8),
                  scanBtn,
                  const SizedBox(width: 8),
                  internalBtn,
                ],
              );
            },
          ),
          const SizedBox(height: 6),
          const Text(
            'Kosongkan bila belum ada label, atau klik Kode Internal untuk obat racikan dan alkes tanpa barcode pabrik.',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: AppTokens.inkMuted,
            ),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          const _FieldLabel(
            label: 'Golongan Regulasi Obat',
            isRequired: true,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: GolonganObat.values.map((golongan) {
              final spec = GolonganVisualSpec.of(golongan);
              final isSelected = _selectedGolongan == golongan;
              return _GolonganChoiceChip(
                golongan: golongan,
                spec: spec,
                isSelected: isSelected,
                onTap: () => _selectGolongan(golongan, marginMap),
              );
            }).toList(),
          ),
          const SizedBox(height: AppTokens.spaceMd),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTokens.spaceMd,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: _wajibResep ? AppTokens.roseSoft : AppTokens.paper,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _wajibResep ? AppTokens.ink : AppTokens.borderSubtle,
                width: _wajibResep ? 1.5 : 1.0,
              ),
            ),
            child: Row(
              children: <Widget>[
                Icon(
                  _wajibResep
                      ? Icons.medical_information_rounded
                      : Icons.verified_user_outlined,
                  color: _wajibResep ? AppTokens.dangerText : AppTokens.inkMuted,
                  size: 20,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Wajib Resep Dokter',
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                          color: AppTokens.ink,
                        ),
                      ),
                      Text(
                        _wajibResep
                            ? 'Kasir wajib mencatat nama pasien & dokter saat transaksi (SOP-03).'
                            : 'Dapat diserahkan langsung tanpa resep dokter.',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w500,
                          color: _wajibResep
                              ? AppTokens.dangerText
                              : AppTokens.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: _wajibResep,
                  activeThumbColor: AppTokens.surface,
                  activeTrackColor: AppTokens.danger,
                  onChanged: (val) {
                    setState(() {
                      _wajibResep = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          const _FieldLabel(label: 'Kategori Terapi (Opsional)'),
          const SizedBox(height: 6),
          TextField(
            controller: _kategoriController,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.next,
            decoration: _bentoInputDecoration(
              hintText: 'Contoh: Analgesik, Antibiotik, Vitamin, Pembalut Luka',
              prefixIcon: Icons.category_outlined,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKemasanRakBlock() {
    return _FormBentoSection(
      stepBadge: '2',
      title: 'Satuan Kemasan & Lokasi Rak',
      backgroundColor: AppTokens.surface,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final twoColumns = constraints.maxWidth >= 460;

          final satuanField = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const _FieldLabel(
                label: 'Satuan Jual Terkecil',
                isRequired: true,
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _satuanDasarController,
                textInputAction: TextInputAction.next,
                onChanged: (_) => setState(() {}),
                decoration: _bentoInputDecoration(
                  hintText: 'strip',
                  prefixIcon: Icons.layers_outlined,
                ),
              ),
            ],
          );

          final isiPerBoxField = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _FieldLabel(
                label: 'Isi per 1 Box ($_effectiveSatuanLabel)',
                isRequired: true,
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _isiPerBoxController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                onChanged: (_) {
                  setState(() {
                    _syncRecommendedToHargaJualIfAuto();
                  });
                },
                decoration: _bentoInputDecoration(
                  hintText: 'Contoh: 10',
                  prefixIcon: Icons.inventory_2_outlined,
                  suffixText: _effectiveSatuanLabel,
                ),
              ),
            ],
          );

          final stokMinField = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _FieldLabel(
                label: 'Batas Stok Minimum ($_effectiveSatuanLabel)',
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _stokMinimumController,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: <TextInputFormatter>[
                  FilteringTextInputFormatter.digitsOnly,
                ],
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                decoration: _bentoInputDecoration(
                  hintText: 'Contoh: 15',
                  prefixIcon: Icons.notifications_active_outlined,
                  suffixText: _effectiveSatuanLabel,
                ),
              ),
            ],
          );

          final rakField = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const _FieldLabel(label: 'Lokasi Rak Penyimpanan'),
              const SizedBox(height: 6),
              TextField(
                controller: _rakController,
                textCapitalization: TextCapitalization.characters,
                textInputAction: TextInputAction.next,
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                decoration: _bentoInputDecoration(
                  hintText: 'Contoh: Rak A-01',
                  prefixIcon: Icons.shelves,
                ),
              ),
            ],
          );

          if (!twoColumns) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                satuanField,
                const SizedBox(height: AppTokens.spaceSm),
                isiPerBoxField,
                const SizedBox(height: AppTokens.spaceSm),
                stokMinField,
                const SizedBox(height: AppTokens.spaceSm),
                rakField,
              ],
            );
          }

          return Column(
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(child: satuanField),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(child: isiPerBoxField),
                ],
              ),
              const SizedBox(height: AppTokens.spaceSm),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(child: stokMinField),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(child: rakField),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildKalkulatorHargaBlock() {
    final satuan = _effectiveSatuanLabel;
    final isiBox = _effectiveIsiPerBox;
    final hppSatuan = _computedHargaBeliPerSatuan;
    final rekomendasi = _recommendedHargaJual;
    final hargaJualAktif = _effectiveHargaJual;
    final estimasiSatuBox = hargaJualAktif * isiBox;

    return _FormBentoSection(
      stepBadge: '3',
      title: 'Kalkulator Harga Jual Farmasi (Kelipatan Rp500)',
      backgroundColor: AppTokens.mintSoft,
      borderColor: AppTokens.ink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Pilihan mode input harga beli: Per Strip vs Per Box
          Row(
            children: <Widget>[
              const Expanded(
                child: Text(
                  'Mode Input Harga Beli',
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
              ),
              _ModeToggleSegmented(
                selectedMode: _hargaInputMode,
                satuanLabel: satuan,
                onSelected: _switchHargaBeliMode,
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceSm),
          LayoutBuilder(
            builder: (context, constraints) {
              final sideBySide = constraints.maxWidth >= 460;
              final hargaBeliLabel =
                  _hargaInputMode == HargaBeliInputMode.perStrip
                  ? 'Harga Beli Per Strip (Rp)'
                  : 'Harga Beli Per Box (Rp)';

              final hargaBeliField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _FieldLabel(label: hargaBeliLabel),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _hargaBeliController,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    ],
                    style: AppTokens.tabularStyle(
                      const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    onChanged: (_) {
                      setState(() {
                        _syncRecommendedToHargaJualIfAuto();
                        _errorMessage = null;
                      });
                    },
                    decoration: _bentoInputDecoration(
                      hintText: _hargaInputMode == HargaBeliInputMode.perStrip
                          ? 'Contoh: 4300'
                          : 'Contoh: 43000',
                      prefixText: 'Rp ',
                      fillColor: AppTokens.surface,
                    ),
                  ),
                ],
              );

              final marginField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const _FieldLabel(label: 'Margin (%)'),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _marginController,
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
                    onChanged: (_) {
                      setState(() {
                        _marginEditedManually = true;
                        _syncRecommendedToHargaJualIfAuto();
                      });
                    },
                    decoration: _bentoInputDecoration(
                      hintText: '15',
                      suffixText: '%',
                      fillColor: AppTokens.surface,
                    ),
                  ),
                ],
              );

              if (!sideBySide) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    hargaBeliField,
                    const SizedBox(height: AppTokens.spaceSm),
                    marginField,
                  ],
                );
              }

              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(flex: 3, child: hargaBeliField),
                  const SizedBox(width: AppTokens.spaceSm),
                  Expanded(flex: 2, child: marginField),
                ],
              );
            },
          ),
          if (_hargaInputMode == HargaBeliInputMode.perBox &&
              hppSatuan > 0) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              'HPP per $satuan: ${RupiahUtils.format(hppSatuan)} (dibulatkan ke atas dari 1 box isi $isiBox $satuan)',
              style: AppTokens.tabularStyle(
                const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.primary,
                ),
              ),
            ),
          ],
          const SizedBox(height: AppTokens.spaceMd),

          // Kotak Hasil Rekomendasi Live (Dibulatkan ke Rp500 terdekat)
          Container(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            decoration: BoxDecoration(
              color: AppTokens.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: AppTokens.ink,
                width: AppTokens.tactileBorderWidth,
              ),
              boxShadow: AppTokens.tactileShadowSm,
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 12,
              runSpacing: 10,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Rekomendasi Harga Jual Otomatis',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      rekomendasi > 0
                          ? '${RupiahUtils.format(rekomendasi)} / $satuan'
                          : 'Isi harga beli untuk melihat rekomendasi',
                      style: AppTokens.tabularStyle(
                        TextStyle(
                          fontSize: rekomendasi > 0 ? 20 : 13.5,
                          fontWeight: FontWeight.w800,
                          color: rekomendasi > 0
                              ? AppTokens.ink
                              : AppTokens.inkMuted,
                        ),
                      ),
                    ),
                    if (rekomendasi > 0)
                      Text(
                        'HPP ${RupiahUtils.format(hppSatuan)} + Margin $_parsedMarginPersen% (dibulatkan Rp500)',
                        style: AppTokens.tabularStyle(
                          const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppTokens.primary,
                          ),
                        ),
                      ),
                  ],
                ),
                _TactileActionButton(
                  label: 'Pakai Rekomendasi',
                  icon: Icons.check_circle_outline_rounded,
                  backgroundColor: AppTokens.mint,
                  onTap: rekomendasi > 0 ? _applyRecommendationNow : null,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppTokens.spaceMd),
          _FieldLabel(
            label: 'Harga Jual per Strip / Satuan ($satuan) (Rp)',
            isRequired: true,
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _hargaJualController,
            keyboardType: TextInputType.number,
            textInputAction: TextInputAction.done,
            inputFormatters: <TextInputFormatter>[
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            style: AppTokens.tabularStyle(
              const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
            onChanged: (_) {
              setState(() {
                _autoSyncHargaJual = false;
                _errorMessage = null;
              });
            },
            onSubmitted: (_) => _handleSave(),
            decoration: _bentoInputDecoration(
              hintText: 'Contoh: 5000',
              prefixText: 'Rp ',
              fillColor: AppTokens.surface,
            ),
          ),
          if (hargaJualAktif > 0) ...<Widget>[
            const SizedBox(height: 8),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 12,
              runSpacing: 4,
              children: <Widget>[
                Text(
                  'Harga etalase: ${RupiahUtils.format(hargaJualAktif)} / $satuan',
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.ink,
                    ),
                  ),
                ),
                Text(
                  'Estimasi 1 box ($isiBox $satuan): ${RupiahUtils.format(estimasiSatuBox)}',
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFooterActions(BuildContext context) {
    return Container(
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
          _TactileActionButton(
            label: 'Batal',
            backgroundColor: AppTokens.surface,
            onTap: _isSaving ? null : () => Navigator.of(context).maybePop(),
          ),
          const SizedBox(width: AppTokens.spaceSm),
          _TactileActionButton(
            label: _isSaving ? 'Menyimpan...' : 'Simpan Obat',
            icon: Icons.check_rounded,
            backgroundColor: AppTokens.mint,
            onTap: _isSaving ? null : _handleSave,
          ),
        ],
      ),
    );
  }

  InputDecoration _bentoInputDecoration({
    required String hintText,
    IconData? prefixIcon,
    String? prefixText,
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
      prefixText: prefixText,
      prefixStyle: AppTokens.tabularStyle(
        const TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w800,
          color: AppTokens.ink,
        ),
      ),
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

class _FormBentoSection extends StatelessWidget {
  const _FormBentoSection({
    required this.stepBadge,
    required this.title,
    required this.backgroundColor,
    required this.child,
    this.borderColor = AppTokens.borderSubtle,
  });

  final String stepBadge;
  final String title;
  final Color backgroundColor;
  final Color borderColor;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final isStrongBorder = borderColor == AppTokens.ink;
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceMd),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor,
          width: isStrongBorder ? AppTokens.tactileBorderWidth : 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: AppTokens.ink,
                  borderRadius: BorderRadius.circular(7),
                ),
                alignment: Alignment.center,
                child: Text(
                  stepBadge,
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.surface,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),
          child,
        ],
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({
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

class _GolonganChoiceChip extends StatelessWidget {
  const _GolonganChoiceChip({
    required this.golongan,
    required this.spec,
    required this.isSelected,
    required this.onTap,
  });

  final GolonganObat golongan;
  final GolonganVisualSpec spec;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? spec.badgeFill : spec.cardTint,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isSelected ? AppTokens.ink : spec.border,
          width: isSelected ? AppTokens.tactileBorderWidth : 1.2,
        ),
        boxShadow: isSelected ? AppTokens.tactileShadowSm : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            constraints: const BoxConstraints(minHeight: 44),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppTokens.surface,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: AppTokens.ink, width: 1.2),
                  ),
                  child: Text(
                    spec.shortCode,
                    style: AppTokens.tabularStyle(
                      const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                Text(
                  golongan.label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                if (isSelected) ...<Widget>[
                  const SizedBox(width: 5),
                  const Icon(Icons.check_rounded, size: 16, color: AppTokens.ink),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeToggleSegmented extends StatelessWidget {
  const _ModeToggleSegmented({
    required this.selectedMode,
    required this.satuanLabel,
    required this.onSelected,
  });

  final HargaBeliInputMode selectedMode;
  final String satuanLabel;
  final ValueChanged<HargaBeliInputMode> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _buildSegment(
            mode: HargaBeliInputMode.perStrip,
            label: 'Per Strip',
          ),
          const SizedBox(width: 4),
          _buildSegment(
            mode: HargaBeliInputMode.perBox,
            label: 'Per Box',
          ),
        ],
      ),
    );
  }

  Widget _buildSegment({
    required HargaBeliInputMode mode,
    required String label,
  }) {
    final isActive = selectedMode == mode;
    return Material(
      color: isActive ? AppTokens.sky : Colors.transparent,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: () => onSelected(mode),
        borderRadius: BorderRadius.circular(9),
        child: Container(
          constraints: const BoxConstraints(minHeight: 36),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: isActive
                ? Border.all(color: AppTokens.ink, width: 1.4)
                : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
              color: AppTokens.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class _TactileActionButton extends StatelessWidget {
  const _TactileActionButton({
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
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
