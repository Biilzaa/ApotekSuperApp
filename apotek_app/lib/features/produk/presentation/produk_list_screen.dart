import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/command_search_bar.dart';
import '../../../app/widgets/golongan_badge.dart';
import '../../../app/widgets/owner_pin_dialog.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/barcode_hid_buffer.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/produk_providers.dart';
import 'barcode_scanner_sheet.dart';
import 'produk_form_dialog.dart';

/// Halaman utama Pusat Katalog & Sediaan Apotek bergaya Bento Taktil Mode Terang
/// sesuai `DESIGN.md` dan `docs/mockup/concept_bento_taktil_kaya_elemen.html`.
///
/// Menyediakan:
/// - Integrasi langsung pembaca barcode Bluetooth HID (otomatis mendeteksi scan
///   cepat + `Enter` ketika fokus tidak berada pada kolom teks).
/// - Pemindaian kamera & input manual melalui [BarcodeScannerSheet].
/// - Penyaringan real-time per golongan regulasi obat, wajib resep, & non-barcode.
/// - Workspace 2 kolom Bento Taktil di tablet lebar (`>= 960px`) dengan kartu
///   obat pastel semantik di kiri serta panel Komposisi Katalog & Inspeksi Cepat
///   Sediaan di kanan.
class ProdukListScreen extends ConsumerStatefulWidget {
  const ProdukListScreen({super.key});

  @override
  ConsumerState<ProdukListScreen> createState() => _ProdukListScreenState();
}

class _ProdukListScreenState extends ConsumerState<ProdukListScreen> {
  static const double _bentoTwoColumnBreakpoint = 960.0;

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final BarcodeHidBuffer _hidBuffer = BarcodeHidBuffer();

  String? _selectedProdukId;
  bool _isProcessingBarcode = false;

  @override
  void initState() {
    super.initState();
    final initialQuery = ref.read(produkFilterProvider).query;
    if (initialQuery.isNotEmpty) {
      _searchController.text = initialQuery;
    }
    HardwareKeyboard.instance.addHandler(_handleHardwareKey);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleHardwareKey);
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  bool _isEditableTextFocused() {
    if (_searchFocusNode.hasFocus) return true;
    final focusContext = FocusManager.instance.primaryFocus?.context;
    if (focusContext == null) return false;
    if (focusContext.widget is EditableText) return true;
    return focusContext.findAncestorWidgetOfExactType<EditableText>() != null;
  }

  bool _handleHardwareKey(KeyEvent event) {
    if (!mounted) return false;
    final isCurrentRoute = ModalRoute.of(context)?.isCurrent ?? true;
    if (!isCurrentRoute) {
      _hidBuffer.reset();
      return false;
    }

    if (_isEditableTextFocused()) {
      _hidBuffer.reset();
      return false;
    }

    if (event is! KeyDownEvent) {
      return false;
    }

    final kb = HardwareKeyboard.instance;
    if (kb.isControlPressed || kb.isAltPressed || kb.isMetaPressed) {
      return false;
    }

    final now = DateTime.now();
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter) {
      final scannedCode = _hidBuffer.submit(timestamp: now);
      if (scannedCode != null && scannedCode.isNotEmpty) {
        unawaited(_handleScannedBarcode(scannedCode));
        return true;
      }
      return false;
    }

    final char = event.character;
    if (char != null && char.isNotEmpty && char.codeUnitAt(0) >= 32) {
      _hidBuffer.feedCharacter(char, timestamp: now);
    }
    return false;
  }

  /// Helper tunggal yang menangani hasil bacaan baik dari Scanner Bluetooth HID
  /// maupun dari pemindai kamera [BarcodeScannerSheet].
  Future<void> _handleScannedBarcode(String code) async {
    if (_isProcessingBarcode || !mounted) return;
    final cleanCode = code.trim();
    if (cleanCode.isEmpty) return;

    _isProcessingBarcode = true;
    try {
      final outletId = ref.read(activeOutletIdProvider);
      final repo = ref.read(produkRepositoryProvider);
      final found = await repo.findByBarcode(
        outletId: outletId,
        barcode: cleanCode,
      );

      if (!mounted) return;

      if (found != null) {
        // Pastikan filter tidak menyembunyikan obat yang baru saja di-scan.
        final currentFiltered =
            ref.read(filteredProduksProvider).valueOrNull ??
            const <ProdukRow>[];
        final isVisible = currentFiltered.any((p) => p.id == found.id);
        if (!isVisible) {
          _resetAllFilters();
        }

        setState(() {
          _selectedProdukId = found.id;
        });

        _showSnackBar('Sediaan ditemukan: ${found.nama}');

        final width = MediaQuery.sizeOf(context).width;
        if (width < _bentoTwoColumnBreakpoint) {
          await _showMobileInspectionSheet(found);
        }
        return;
      }

      // Belum terdaftar: buka dialog tambah obat baru dengan barcode terisi.
      final created = await ProdukFormDialog.show(
        context,
        initialBarcode: cleanCode,
      );
      if (!mounted || created == null) return;

      setState(() {
        _selectedProdukId = created.id;
      });
      _showSnackBar('Sediaan baru disimpan: ${created.nama}');
    } finally {
      _isProcessingBarcode = false;
    }
  }

  Future<void> _handleOpenCameraScanner() async {
    final code = await BarcodeScannerSheet.show(
      context,
      title: 'Pindai Barcode Sediaan Obat',
      subtitle:
          'Arahkan kamera ke barcode kemasan untuk mencari atau mendaftarkan obat baru.',
    );
    if (!mounted || code == null || code.trim().isEmpty) return;
    await _handleScannedBarcode(code);
  }

  Future<void> _handleSearchSubmitted(String value) async {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return;

    final outletId = ref.read(activeOutletIdProvider);
    final repo = ref.read(produkRepositoryProvider);
    final exactMatch = await repo.findByBarcode(
      outletId: outletId,
      barcode: trimmed,
    );
    if (!mounted || exactMatch == null) return;

    setState(() {
      _selectedProdukId = exactMatch.id;
    });
    _showSnackBar('Sediaan ditemukan: ${exactMatch.nama}');
  }

  Future<void> _handleAddProduk() async {
    final created = await ProdukFormDialog.show(context);
    if (!mounted || created == null) return;

    setState(() {
      _selectedProdukId = created.id;
    });
    _showSnackBar('Sediaan baru disimpan: ${created.nama}');
  }

  Future<void> _handleEditProduk(ProdukRow produk) async {
    final updated = await ProdukFormDialog.show(
      context,
      existingProduk: produk,
    );
    if (!mounted || updated == null) return;

    setState(() {
      _selectedProdukId = updated.id;
    });
    _showSnackBar('Perubahan disimpan: ${updated.nama}');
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

  Future<bool> _handleDeleteProduk(ProdukRow produk) async {
    final actor = await _resolveActiveActor();
    if (!mounted) return false;
    if (actor == null) {
      _showSnackBar('Sesi petugas belum aktif. Silakan masuk terlebih dahulu.');
      return false;
    }

    final repo = ref.read(produkRepositoryProvider);
    DeleteMasterOutcome? executedOutcome;

    await OwnerApprovalDeleteDialog.show(
      context,
      itemTitle: produk.nama,
      itemTypeLabel: 'Sediaan Obat',
      onExecuteDelete: ({String? ownerPin, String? alasan}) async {
        final result = await repo.deleteProduk(
          id: produk.id,
          actor: actor,
          ownerPin: ownerPin,
          alasan: alasan,
        );
        executedOutcome = result;
        return result;
      },
    );

    if (!mounted || executedOutcome == null) return false;

    final outcome = executedOutcome!;
    if (outcome.status == DeleteMasterStatus.deletedImmediately &&
        _selectedProdukId == produk.id) {
      setState(() {
        _selectedProdukId = null;
      });
    }

    _showSnackBar(outcome.message);
    return outcome.status == DeleteMasterStatus.deletedImmediately;
  }

  Future<void> _copyBarcodeToClipboard(String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    _showSnackBar('Kode barcode "$code" disalin ke papan klip.');
  }

  void _resetAllFilters() {
    _searchController.clear();
    ref.read(produkFilterProvider.notifier).reset();
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
  }

  Future<void> _showMobileInspectionSheet(ProdukRow initialProduk) async {
    final marginMap =
        ref.read(effectiveMarginMapProvider).valueOrNull ??
        GolonganObat.defaultMarginMap;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Consumer(
          builder: (context, sheetRef, _) {
            final allList =
                sheetRef.watch(allActiveProduksProvider).valueOrNull ??
                const <ProdukRow>[];
            ProdukRow? latest;
            for (final item in allList) {
              if (item.id == initialProduk.id) {
                latest = item;
                break;
              }
            }
            final displayed = latest ?? initialProduk;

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
              padding: const EdgeInsets.fromLTRB(
                AppTokens.spaceLg,
                AppTokens.spaceSm,
                AppTokens.spaceLg,
                AppTokens.spaceLg,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Center(
                      child: Container(
                        width: 42,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppTokens.inkMuted.withValues(alpha: 0.35),
                          borderRadius: AppTokens.pillBorderRadius,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTokens.spaceSm),
                    _ProdukInspectionCardContent(
                      produk: displayed,
                      effectiveMarginMap: marginMap,
                      onCopyBarcode: _copyBarcodeToClipboard,
                      onEdit: () async {
                        Navigator.of(sheetContext).pop();
                        await _handleEditProduk(displayed);
                      },
                      onDelete: () async {
                        Navigator.of(sheetContext).pop();
                        await _handleDeleteProduk(displayed);
                      },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  _ProdukCatalogCounts _computeCounts(List<ProdukRow> allProduks) {
    var bebas = 0;
    var bebasTerbatas = 0;
    var keras = 0;
    var suplemen = 0;
    var alkes = 0;
    var kosmetik = 0;
    var lainnya = 0;
    var wajibResep = 0;
    var tanpaBarcode = 0;

    for (final p in allProduks) {
      final g = GolonganObat.fromKode(p.golongan);
      switch (g) {
        case GolonganObat.bebas:
          bebas++;
        case GolonganObat.bebasTerbatas:
          bebasTerbatas++;
        case GolonganObat.keras:
          keras++;
        case GolonganObat.suplemen:
          suplemen++;
        case GolonganObat.alkes:
          alkes++;
        case GolonganObat.kosmetik:
          kosmetik++;
        case GolonganObat.lainnya:
          lainnya++;
      }
      if (p.wajibResep) {
        wajibResep++;
      }
      if (p.barcode == null || p.barcode!.trim().isEmpty) {
        tanpaBarcode++;
      }
    }

    return _ProdukCatalogCounts(
      total: allProduks.length,
      bebas: bebas,
      bebasTerbatas: bebasTerbatas,
      keras: keras,
      suplemen: suplemen,
      alkes: alkes,
      kosmetik: kosmetik,
      lainnya: lainnya,
      wajibResep: wajibResep,
      tanpaBarcode: tanpaBarcode,
    );
  }

  ProdukRow? _resolveSelectedProduk({
    required List<ProdukRow> filteredList,
    required List<ProdukRow> allList,
  }) {
    if (_selectedProdukId != null) {
      for (final p in filteredList) {
        if (p.id == _selectedProdukId) return p;
      }
      for (final p in allList) {
        if (p.id == _selectedProdukId) return p;
      }
    }
    if (filteredList.isNotEmpty) {
      return filteredList.first;
    }
    if (allList.isNotEmpty) {
      return allList.first;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final filterState = ref.watch(produkFilterProvider);
    final allProduksAsync = ref.watch(allActiveProduksProvider);
    final filteredProduksAsync = ref.watch(filteredProduksProvider);
    final effectiveMarginMap =
        ref.watch(effectiveMarginMapProvider).valueOrNull ??
        GolonganObat.defaultMarginMap;

    // Jaga sinkronisasi teks kolom pencarian saat filter di-reset dari luar.
    if (filterState.query.isEmpty &&
        _searchController.text.isNotEmpty &&
        !_searchFocusNode.hasFocus) {
      _searchController.clear();
    }

    final allProduks = allProduksAsync.valueOrNull ?? const <ProdukRow>[];
    final counts = _computeCounts(allProduks);
    final greetingName = (user?.nama.trim().isNotEmpty ?? false)
        ? user!.nama.trim()
        : 'Petugas Shift';

    return ColoredBox(
      color: AppTokens.paper,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWideBento =
              constraints.maxWidth >= _bentoTwoColumnBreakpoint &&
              constraints.maxHeight >= 540;

          if (isWideBento) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(
                AppTokens.spaceXl,
                AppTokens.spaceLg,
                AppTokens.spaceXl,
                AppTokens.spaceLg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _buildHeaderSection(
                    greetingName: greetingName,
                    totalCount: counts.total,
                    isWideLayout: true,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  _buildCategoryFilterPills(
                    counts: counts,
                    filterState: filterState,
                  ),
                  const SizedBox(height: AppTokens.spaceMd),
                  Expanded(
                    child: _buildWideBentoWorkspace(
                      filteredProduksAsync: filteredProduksAsync,
                      allProduks: allProduks,
                      counts: counts,
                      filterState: filterState,
                      effectiveMarginMap: effectiveMarginMap,
                    ),
                  ),
                ],
              ),
            );
          }

          return _buildNarrowResponsiveWorkspace(
            greetingName: greetingName,
            counts: counts,
            filterState: filterState,
            filteredProduksAsync: filteredProduksAsync,
          );
        },
      ),
    );
  }

  Widget _buildHeaderSection({
    required String greetingName,
    required int totalCount,
    required bool isWideLayout,
  }) {
    final formattedTotal = RupiahUtils.format(totalCount, pakaiSimbol: false);

    final greetingBlock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Halo, $greetingName · $formattedTotal Sediaan Terdaftar',
          style: AppTokens.tabularStyle(
            const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: AppTokens.inkMuted,
            ),
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Pusat Katalog & Sediaan Apotek',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            color: AppTokens.ink,
          ),
        ),
      ],
    );

    final addBtn = _PrimaryMintButton(
      label: '+ Tambah Obat',
      onTap: _handleAddProduk,
    );

    final commandBar = CommandSearchBar(
      controller: _searchController,
      focusNode: _searchFocusNode,
      hintText: 'Cari obat, rak, atau scan barcode...',
      scanCameraLabel: 'Scan Kamera',
      scannerReadyLabel: 'Scanner BT Siap',
      onChanged: (val) {
        ref.read(produkFilterProvider.notifier).setQuery(val);
      },
      onSubmitted: _handleSearchSubmitted,
      onClear: () {
        ref.read(produkFilterProvider.notifier).setQuery('');
      },
      onScanCameraTap: _handleOpenCameraScanner,
      primaryAction: addBtn,
    );

    if (isWideLayout) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(flex: 4, child: greetingBlock),
          const SizedBox(width: AppTokens.spaceLg),
          Expanded(flex: 6, child: commandBar),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        greetingBlock,
        const SizedBox(height: AppTokens.spaceSm),
        commandBar,
      ],
    );
  }

  Widget _buildCategoryFilterPills({
    required _ProdukCatalogCounts counts,
    required ProdukFilterState filterState,
  }) {
    final notifier = ref.read(produkFilterProvider.notifier);
    final isAllActive =
        filterState.golongan == null &&
        filterState.quickFilter == ProdukQuickFilter.all;
    final isNonBarcodeActive =
        filterState.quickFilter == ProdukQuickFilter.tanpaBarcode;

    void selectGolonganPill(GolonganObat golongan) {
      if (filterState.golongan == golongan &&
          filterState.quickFilter == ProdukQuickFilter.all) {
        notifier.setGolongan(null);
      } else {
        notifier.setQuickFilter(ProdukQuickFilter.all);
        notifier.setGolongan(golongan);
      }
    }

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        _CategoryFilterPill(
          label:
              'Semua (${RupiahUtils.format(counts.total, pakaiSimbol: false)})',
          isSelected: isAllActive,
          activeFill: AppTokens.ink,
          activeTextColor: AppTokens.surface,
          inactiveFill: AppTokens.surface,
          onTap: () {
            notifier.setGolongan(null);
            notifier.setQuickFilter(ProdukQuickFilter.all);
          },
        ),
        _CategoryFilterPill(
          label:
              'Obat Bebas · ${RupiahUtils.format(counts.bebas, pakaiSimbol: false)}',
          isSelected:
              filterState.golongan == GolonganObat.bebas &&
              filterState.quickFilter == ProdukQuickFilter.all,
          activeFill: AppTokens.mint,
          activeTextColor: AppTokens.ink,
          inactiveFill: AppTokens.surface,
          onTap: () => selectGolonganPill(GolonganObat.bebas),
        ),
        _CategoryFilterPill(
          label:
              'Bebas Terbatas · ${RupiahUtils.format(counts.bebasTerbatas, pakaiSimbol: false)}',
          isSelected:
              filterState.golongan == GolonganObat.bebasTerbatas &&
              filterState.quickFilter == ProdukQuickFilter.all,
          activeFill: AppTokens.sky,
          activeTextColor: AppTokens.ink,
          inactiveFill: AppTokens.surface,
          onTap: () => selectGolonganPill(GolonganObat.bebasTerbatas),
        ),
        _CategoryFilterPill(
          label:
              'Obat Keras · ${RupiahUtils.format(counts.keras, pakaiSimbol: false)}',
          isSelected:
              filterState.golongan == GolonganObat.keras &&
              filterState.quickFilter == ProdukQuickFilter.all,
          activeFill: AppTokens.rose,
          activeTextColor: AppTokens.ink,
          inactiveFill: AppTokens.surface,
          onTap: () => selectGolonganPill(GolonganObat.keras),
        ),
        _CategoryFilterPill(
          label:
              'Suplemen · ${RupiahUtils.format(counts.suplemen, pakaiSimbol: false)}',
          isSelected:
              filterState.golongan == GolonganObat.suplemen &&
              filterState.quickFilter == ProdukQuickFilter.all,
          activeFill: AppTokens.butter,
          activeTextColor: AppTokens.ink,
          inactiveFill: AppTokens.surface,
          onTap: () => selectGolonganPill(GolonganObat.suplemen),
        ),
        _CategoryFilterPill(
          label:
              'Alkes · ${RupiahUtils.format(counts.alkes, pakaiSimbol: false)}',
          isSelected:
              filterState.golongan == GolonganObat.alkes &&
              filterState.quickFilter == ProdukQuickFilter.all,
          activeFill: AppTokens.peach,
          activeTextColor: AppTokens.ink,
          inactiveFill: AppTokens.surface,
          onTap: () => selectGolonganPill(GolonganObat.alkes),
        ),
        if (counts.kosmetik > 0 ||
            filterState.golongan == GolonganObat.kosmetik)
          _CategoryFilterPill(
            label:
                'Kosmetik · ${RupiahUtils.format(counts.kosmetik, pakaiSimbol: false)}',
            isSelected:
                filterState.golongan == GolonganObat.kosmetik &&
                filterState.quickFilter == ProdukQuickFilter.all,
            activeFill: AppTokens.roseSoft,
            activeTextColor: AppTokens.ink,
            inactiveFill: AppTokens.surface,
            onTap: () => selectGolonganPill(GolonganObat.kosmetik),
          ),
        if (counts.lainnya > 0 || filterState.golongan == GolonganObat.lainnya)
          _CategoryFilterPill(
            label:
                'Lainnya · ${RupiahUtils.format(counts.lainnya, pakaiSimbol: false)}',
            isSelected:
                filterState.golongan == GolonganObat.lainnya &&
                filterState.quickFilter == ProdukQuickFilter.all,
            activeFill: AppTokens.skySoft,
            activeTextColor: AppTokens.ink,
            inactiveFill: AppTokens.surface,
            onTap: () => selectGolonganPill(GolonganObat.lainnya),
          ),
        _CategoryFilterPill(
          label:
              'Non-Barcode · ${RupiahUtils.format(counts.tanpaBarcode, pakaiSimbol: false)}',
          icon: Icons.qr_code_rounded,
          isSelected: isNonBarcodeActive,
          activeFill: AppTokens.butter,
          activeTextColor: AppTokens.ink,
          inactiveFill: AppTokens.butterSoft,
          onTap: () {
            if (isNonBarcodeActive) {
              notifier.setQuickFilter(ProdukQuickFilter.all);
            } else {
              notifier.setGolongan(null);
              notifier.setQuickFilter(ProdukQuickFilter.tanpaBarcode);
            }
          },
        ),
      ],
    );
  }

  Widget _buildWideBentoWorkspace({
    required AsyncValue<List<ProdukRow>> filteredProduksAsync,
    required List<ProdukRow> allProduks,
    required _ProdukCatalogCounts counts,
    required ProdukFilterState filterState,
    required Map<String, int> effectiveMarginMap,
  }) {
    final filteredList =
        filteredProduksAsync.valueOrNull ?? const <ProdukRow>[];
    final selectedProduk = _resolveSelectedProduk(
      filteredList: filteredList,
      allList: allProduks,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Kolom Kiri (flex 7): Daftar Kartu Sediaan Obat Taktil
        Expanded(
          flex: 7,
          child: filteredProduksAsync.when(
            loading: () => _buildLoadingState(),
            error: (err, _) => _buildErrorState(err),
            data: (items) {
              if (items.isEmpty) {
                return _buildEmptyState(
                  hasActiveFilter:
                      filterState.query.trim().isNotEmpty ||
                      filterState.golongan != null ||
                      filterState.quickFilter != ProdukQuickFilter.all,
                );
              }
              return ListView.separated(
                padding: const EdgeInsets.only(bottom: AppTokens.spaceLg),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final produk = items[index];
                  final isSelected = selectedProduk?.id == produk.id;
                  return _ProdukMedicineCard(
                    produk: produk,
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedProdukId = produk.id;
                      });
                    },
                    onEditTap: () => _handleEditProduk(produk),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(width: AppTokens.spaceLg),

        // Kolom Kanan (flex 5): 2 Panel Bento Operasional Farmasi Nyata
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: AppTokens.spaceLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildKomposisiKatalogBentoPanel(
                  counts: counts,
                  filterState: filterState,
                ),
                const SizedBox(height: AppTokens.spaceMd),
                _buildInspeksiCepatBentoPanel(
                  selectedProduk: selectedProduk,
                  effectiveMarginMap: effectiveMarginMap,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNarrowResponsiveWorkspace({
    required String greetingName,
    required _ProdukCatalogCounts counts,
    required ProdukFilterState filterState,
    required AsyncValue<List<ProdukRow>> filteredProduksAsync,
  }) {
    final hasActiveFilter =
        filterState.query.trim().isNotEmpty ||
        filterState.golongan != null ||
        filterState.quickFilter != ProdukQuickFilter.all;

    return CustomScrollView(
      slivers: <Widget>[
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.spaceMd,
            AppTokens.spaceMd,
            AppTokens.spaceMd,
            AppTokens.spaceSm,
          ),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildHeaderSection(
                  greetingName: greetingName,
                  totalCount: counts.total,
                  isWideLayout: false,
                ),
                const SizedBox(height: AppTokens.spaceSm),
                _buildSummaryQuickFilterBoxes(
                  counts: counts,
                  filterState: filterState,
                ),
                const SizedBox(height: AppTokens.spaceSm),
                _buildCategoryFilterPills(
                  counts: counts,
                  filterState: filterState,
                ),
              ],
            ),
          ),
        ),
        ...filteredProduksAsync.when<List<Widget>>(
          loading: () => <Widget>[
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                child: _buildLoadingState(),
              ),
            ),
          ],
          error: (err, _) => <Widget>[
            SliverFillRemaining(
              hasScrollBody: false,
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.spaceMd),
                child: _buildErrorState(err),
              ),
            ),
          ],
          data: (items) {
            if (items.isEmpty) {
              return <Widget>[
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Padding(
                    padding: const EdgeInsets.all(AppTokens.spaceMd),
                    child: _buildEmptyState(hasActiveFilter: hasActiveFilter),
                  ),
                ),
              ];
            }

            return <Widget>[
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(
                  AppTokens.spaceMd,
                  4,
                  AppTokens.spaceMd,
                  AppTokens.spaceXl,
                ),
                sliver: SliverList.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final produk = items[index];
                    return _ProdukMedicineCard(
                      produk: produk,
                      isSelected: _selectedProdukId == produk.id,
                      onTap: () {
                        setState(() {
                          _selectedProdukId = produk.id;
                        });
                        unawaited(_showMobileInspectionSheet(produk));
                      },
                      onEditTap: () => _handleEditProduk(produk),
                    );
                  },
                ),
              ),
            ];
          },
        ),
      ],
    );
  }

  Widget _buildKomposisiKatalogBentoPanel({
    required _ProdukCatalogCounts counts,
    required ProdukFilterState filterState,
  }) {
    final total = counts.total;
    final bebasDanTerbatas = counts.bebas + counts.bebasTerbatas;
    final alkesDanLainnya = counts.alkes + counts.kosmetik + counts.lainnya;

    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Komposisi & Kesiapan Katalog',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Ketuk kotak ringkasan untuk menyaring cepat',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: AppTokens.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppTokens.paper,
                  borderRadius: AppTokens.pillBorderRadius,
                  border: Border.all(color: AppTokens.ink, width: 1.5),
                ),
                child: Text(
                  '${RupiahUtils.format(total, pakaiSimbol: false)} item',
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),

          // 3 Kotak Ringkasan Taktil Klik-Cepat
          _buildSummaryQuickFilterBoxes(
            counts: counts,
            filterState: filterState,
          ),
          const SizedBox(height: AppTokens.spaceMd),

          // 4 Baris Capsule Progress Tracks Berarsir Diagonal
          _CompositionTrackRow(
            label: 'Obat Bebas & Terbatas',
            count: bebasDanTerbatas,
            total: total,
            fillColor: AppTokens.mint,
          ),
          const SizedBox(height: 11),
          _CompositionTrackRow(
            label: 'Obat Keras (Wajib Resep)',
            count: counts.keras,
            total: total,
            fillColor: AppTokens.rose,
          ),
          const SizedBox(height: 11),
          _CompositionTrackRow(
            label: 'Suplemen & Vitamin',
            count: counts.suplemen,
            total: total,
            fillColor: AppTokens.butter,
          ),
          const SizedBox(height: 11),
          _CompositionTrackRow(
            label: 'Alkes & Lainnya',
            count: alkesDanLainnya,
            total: total,
            fillColor: AppTokens.peach,
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryQuickFilterBoxes({
    required _ProdukCatalogCounts counts,
    required ProdukFilterState filterState,
  }) {
    final notifier = ref.read(produkFilterProvider.notifier);
    final isTotalSelected =
        filterState.golongan == null &&
        filterState.quickFilter == ProdukQuickFilter.all;
    final isWajibResepSelected =
        filterState.quickFilter == ProdukQuickFilter.wajibResep;
    final isNonBarcodeSelected =
        filterState.quickFilter == ProdukQuickFilter.tanpaBarcode;

    return Row(
      children: <Widget>[
        Expanded(
          child: _TactileSummaryFilterBox(
            label: 'Total Sediaan',
            count: counts.total,
            backgroundColor: AppTokens.mintSoft,
            activeFillColor: AppTokens.mint,
            isSelected: isTotalSelected,
            onTap: () {
              notifier.setGolongan(null);
              notifier.setQuickFilter(ProdukQuickFilter.all);
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _TactileSummaryFilterBox(
            label: 'Wajib Resep',
            count: counts.wajibResep,
            backgroundColor: AppTokens.roseSoft,
            activeFillColor: AppTokens.rose,
            isSelected: isWajibResepSelected,
            onTap: () {
              if (isWajibResepSelected) {
                notifier.setQuickFilter(ProdukQuickFilter.all);
              } else {
                notifier.setGolongan(null);
                notifier.setQuickFilter(ProdukQuickFilter.wajibResep);
              }
            },
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _TactileSummaryFilterBox(
            label: 'Non-Barcode',
            count: counts.tanpaBarcode,
            backgroundColor: AppTokens.butterSoft,
            activeFillColor: AppTokens.butter,
            isSelected: isNonBarcodeSelected,
            onTap: () {
              if (isNonBarcodeSelected) {
                notifier.setQuickFilter(ProdukQuickFilter.all);
              } else {
                notifier.setGolongan(null);
                notifier.setQuickFilter(ProdukQuickFilter.tanpaBarcode);
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildInspeksiCepatBentoPanel({
    required ProdukRow? selectedProduk,
    required Map<String, int> effectiveMarginMap,
  }) {
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadow,
      ),
      child: selectedProduk == null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Text(
                  'Inspeksi Cepat Sediaan',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),
                Container(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  decoration: BoxDecoration(
                    color: AppTokens.paper,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppTokens.borderSubtle),
                  ),
                  child: const Column(
                    children: <Widget>[
                      Icon(
                        Icons.touch_app_outlined,
                        size: 30,
                        color: AppTokens.inkMuted,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Ketuk salah satu kartu sediaan obat atau pindai barcode untuk melihat rincian kemasan, harga per box, dan kode rak.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.inkMuted,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            )
          : _ProdukInspectionCardContent(
              produk: selectedProduk,
              effectiveMarginMap: effectiveMarginMap,
              onCopyBarcode: _copyBarcodeToClipboard,
              onEdit: () => _handleEditProduk(selectedProduk),
              onDelete: () => unawaited(_handleDeleteProduk(selectedProduk)),
            ),
    );
  }

  Widget _buildLoadingState() {
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceXl),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
      ),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppTokens.primary,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Memuat katalog sediaan obat dari penyimpanan lokal...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w700,
                color: AppTokens.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(Object error) {
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceXl),
      decoration: BoxDecoration(
        color: AppTokens.roseSoft,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(
              Icons.error_outline_rounded,
              size: 36,
              color: AppTokens.dangerText,
            ),
            const SizedBox(height: 10),
            const Text(
              'Gagal memuat daftar sediaan obat',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTokens.dangerText,
              ),
            ),
            const SizedBox(height: 14),
            _PrimaryMintButton(
              label: 'Muat Ulang Katalog',
              onTap: () {
                ref.invalidate(allActiveProduksProvider);
                ref.invalidate(filteredProduksProvider);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState({required bool hasActiveFilter}) {
    return Container(
      padding: const EdgeInsets.all(AppTokens.spaceXl),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.cardRadius),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: hasActiveFilter
                    ? AppTokens.butterSoft
                    : AppTokens.mintSoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTokens.ink,
                  width: AppTokens.tactileBorderWidth,
                ),
              ),
              child: Icon(
                hasActiveFilter
                    ? Icons.search_off_rounded
                    : Icons.medication_outlined,
                size: 28,
                color: AppTokens.ink,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              hasActiveFilter
                  ? 'Tidak ada sediaan yang cocok dengan pencarian'
                  : 'Belum ada sediaan obat terdaftar di katalog',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              hasActiveFilter
                  ? 'Periksa ejaan nama obat, nomor rak, atau tampilkan kembali seluruh golongan.'
                  : 'Pindai barcode kemasan menggunakan scanner Bluetooth / kamera, atau tambahkan obat secara manual.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppTokens.inkMuted,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: <Widget>[
                if (hasActiveFilter)
                  _SecondaryTactileButton(
                    label: 'Tampilkan Semua Obat',
                    icon: Icons.filter_alt_off_rounded,
                    onTap: _resetAllFilters,
                  ),
                _PrimaryMintButton(
                  label: '+ Tambah Obat Baru',
                  onTap: _handleAddProduk,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProdukCatalogCounts {
  const _ProdukCatalogCounts({
    required this.total,
    required this.bebas,
    required this.bebasTerbatas,
    required this.keras,
    required this.suplemen,
    required this.alkes,
    required this.kosmetik,
    required this.lainnya,
    required this.wajibResep,
    required this.tanpaBarcode,
  });

  final int total;
  final int bebas;
  final int bebasTerbatas;
  final int keras;
  final int suplemen;
  final int alkes;
  final int kosmetik;
  final int lainnya;
  final int wajibResep;
  final int tanpaBarcode;
}

class _ProdukMedicineCard extends StatelessWidget {
  const _ProdukMedicineCard({
    required this.produk,
    required this.isSelected,
    required this.onTap,
    required this.onEditTap,
  });

  final ProdukRow produk;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onEditTap;

  static String formatRak(String? rawRak) {
    final trimmed = rawRak?.trim() ?? '';
    if (trimmed.isEmpty) return 'Tanpa Rak';
    if (trimmed.toLowerCase().startsWith('rak')) return trimmed;
    return 'Rak $trimmed';
  }

  @override
  Widget build(BuildContext context) {
    final golongan = GolonganObat.fromKode(produk.golongan);
    final spec = GolonganVisualSpec.of(golongan);
    final hasBarcode =
        produk.barcode != null && produk.barcode!.trim().isNotEmpty;
    final isInternalCode =
        hasBarcode && produk.barcode!.trim().startsWith('APT-');

    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      decoration: BoxDecoration(
        color: spec.cardTint,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppTokens.ink,
          width: isSelected ? 2.4 : AppTokens.tactileBorderWidth,
        ),
        boxShadow: isSelected
            ? AppTokens.tactileShadow
            : AppTokens.tactileShadowSm,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(AppTokens.spaceMd),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
              // Kotak Kode Golongan 48x48 (OB, Rx, SP, BT, AK)
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: spec.badgeFill,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppTokens.ink,
                    width: AppTokens.tactileBorderWidth,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  spec.shortCode,
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Rincian Nama, Wajib Resep, Rak, Kemasan, & Barcode
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          produk.nama,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                        ),
                        if (produk.wajibResep)
                          const WajibResepBadge(compact: true),
                        if (produk.perluCekHarga)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2.5,
                            ),
                            decoration: BoxDecoration(
                              color: AppTokens.butter,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: AppTokens.ink,
                                width: 1.2,
                              ),
                            ),
                            child: const Text(
                              'CEK HARGA',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: AppTokens.ink,
                              ),
                            ),
                          ),
                        if (isSelected)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppTokens.sky,
                              borderRadius: AppTokens.pillBorderRadius,
                              border: Border.all(
                                color: AppTokens.ink,
                                width: 1.2,
                              ),
                            ),
                            child: const Text(
                              'Dipilih',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: AppTokens.ink,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${formatRak(produk.rak)} · 1 box = ${produk.isiPerBox} ${produk.satuanDasar} · Min. ${produk.stokMinimum}',
                      style: AppTokens.tabularStyle(
                        const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.inkMuted,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Icon(
                          hasBarcode
                              ? Icons.qr_code_2_rounded
                              : Icons.label_off_outlined,
                          size: 14,
                          color: hasBarcode
                              ? AppTokens.inkMuted
                              : AppTokens.warningText,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            hasBarcode
                                ? (isInternalCode
                                      ? '${produk.barcode} (Internal)'
                                      : produk.barcode!)
                                : 'Non-Barcode · perlu kode internal',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTokens.tabularStyle(
                              TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                                color: hasBarcode
                                    ? AppTokens.inkMuted
                                    : AppTokens.warningText,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Kolom Kanan Kartu: Harga Jual per Strip + Tombol Pil Taktil Ubah
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    RupiahUtils.format(produk.hargaJual),
                    style: AppTokens.tabularStyle(
                      const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                  Text(
                    'per ${produk.satuanDasar}',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTokens.surface,
                      borderRadius: AppTokens.pillBorderRadius,
                      border: Border.all(
                        color: AppTokens.ink,
                        width: AppTokens.tactileBorderWidth,
                      ),
                      boxShadow: AppTokens.tactileShadowSm,
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: InkWell(
                        onTap: onEditTap,
                        borderRadius: AppTokens.pillBorderRadius,
                        child: Container(
                          constraints: const BoxConstraints(
                            minHeight: 34,
                            minWidth: 64,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          alignment: Alignment.center,
                          child: const Text(
                            'Ubah',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          ),
        ),
      ),
    );
  }
}

class _ProdukInspectionCardContent extends StatelessWidget {
  const _ProdukInspectionCardContent({
    required this.produk,
    required this.effectiveMarginMap,
    required this.onCopyBarcode,
    required this.onEdit,
    required this.onDelete,
  });

  final ProdukRow produk;
  final Map<String, int> effectiveMarginMap;
  final ValueChanged<String> onCopyBarcode;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final golongan = GolonganObat.fromKode(produk.golongan);
    final spec = GolonganVisualSpec.of(golongan);
    final hasBarcode =
        produk.barcode != null && produk.barcode!.trim().isNotEmpty;
    final cleanBarcode = produk.barcode?.trim() ?? '';
    final isInternalCode = hasBarcode && cleanBarcode.startsWith('APT-');
    final estimasiSatuBox = produk.hargaJual * produk.isiPerBox;
    final appliedMargin =
        produk.marginPersen ??
        effectiveMarginMap[golongan.kode] ??
        golongan.defaultMarginPersen;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            const Text(
              'Inspeksi Cepat Sediaan',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
              decoration: BoxDecoration(
                color: spec.cardTint,
                borderRadius: AppTokens.pillBorderRadius,
                border: Border.all(color: AppTokens.ink, width: 1.3),
              ),
              child: Text(
                'Kode ${spec.shortCode}',
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppTokens.spaceMd),

        // Identitas Utama Sediaan
        Container(
          padding: const EdgeInsets.all(AppTokens.spaceMd),
          decoration: BoxDecoration(
            color: spec.cardTint,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: spec.badgeFill,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppTokens.ink,
                    width: AppTokens.tactileBorderWidth,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  spec.shortCode,
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      produk.nama,
                      style: const TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    if (produk.kategori != null &&
                        produk.kategori!.trim().isNotEmpty) ...<Widget>[
                      const SizedBox(height: 2),
                      Text(
                        produk.kategori!,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTokens.inkMuted,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    GolonganBadge(
                      golongan: golongan,
                      wajibResepOverride: produk.wajibResep,
                      compact: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (produk.wajibResep) ...<Widget>[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: AppTokens.roseSoft,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTokens.ink, width: 1.4),
            ),
            child: const Row(
              children: <Widget>[
                Icon(
                  Icons.medical_information_rounded,
                  size: 18,
                  color: AppTokens.dangerText,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'SOP-03: Wajib meminta resep dokter serta mencatat nama pasien & dokter sebelum penyerahan.',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.dangerText,
                      height: 1.35,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        if (produk.perluCekHarga) ...<Widget>[
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: AppTokens.butterSoft,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppTokens.ink, width: 1.4),
            ),
            child: const Row(
              children: <Widget>[
                Icon(
                  Icons.price_change_outlined,
                  size: 18,
                  color: AppTokens.warningText,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Harga beli terakhir naik. Tinjau harga jual sediaan ini.',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.warningText,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],

        const SizedBox(height: 12),

        // Kotak Kode Barcode / Status Non-Barcode
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: hasBarcode ? AppTokens.paper : AppTokens.butterSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: AppTokens.ink,
              width: hasBarcode ? 1.4 : AppTokens.tactileBorderWidth,
            ),
          ),
          child: Row(
            children: <Widget>[
              Icon(
                hasBarcode
                    ? Icons.qr_code_2_rounded
                    : Icons.qr_code_scanner_rounded,
                size: 22,
                color: AppTokens.ink,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      hasBarcode
                          ? (isInternalCode
                                ? 'Kode Internal Apotek'
                                : 'Kode Barcode Kemasan')
                          : 'Belum Memiliki Barcode',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasBarcode
                          ? cleanBarcode
                          : 'Buat kode internal untuk cetak label',
                      style: AppTokens.tabularStyle(
                        TextStyle(
                          fontSize: hasBarcode ? 14.5 : 12.5,
                          fontWeight: FontWeight.w800,
                          color: AppTokens.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (hasBarcode)
                _SmallTactileChipButton(
                  label: 'Salin',
                  icon: Icons.copy_rounded,
                  fillColor: AppTokens.surface,
                  onTap: () => onCopyBarcode(cleanBarcode),
                )
              else
                _SmallTactileChipButton(
                  label: 'Isi / Buat Barcode',
                  icon: Icons.add_rounded,
                  fillColor: AppTokens.butter,
                  onTap: onEdit,
                ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Rincian Farmasi 2x2: Lokasi Rak, Isi Kemasan, Harga per Strip, Estimasi 1 Box
        Row(
          children: <Widget>[
            Expanded(
              child: _InspectionMetricBox(
                label: 'Lokasi Rak',
                value: _ProdukMedicineCard.formatRak(produk.rak),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _InspectionMetricBox(
                label: 'Isi Kemasan',
                value: '1 box = ${produk.isiPerBox} ${produk.satuanDasar}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: <Widget>[
            Expanded(
              child: _InspectionMetricBox(
                label: 'Harga per ${produk.satuanDasar}',
                value: RupiahUtils.format(produk.hargaJual),
                highlightColor: AppTokens.mintSoft,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _InspectionMetricBox(
                label: 'Estimasi 1 Box',
                value: RupiahUtils.format(estimasiSatuBox),
                highlightColor: AppTokens.skySoft,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // Rincian Margin, HPP Terakhir, & Batas Stok Minimum
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: AppTokens.paper,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTokens.borderSubtle),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Flexible(
                child: Text(
                  produk.hargaBeliTerakhir > 0
                      ? 'HPP ${RupiahUtils.format(produk.hargaBeliTerakhir)} · Margin $appliedMargin%'
                      : 'Target Margin $appliedMargin%',
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.ink,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'Stok Min. ${produk.stokMinimum} ${produk.satuanDasar}',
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
        ),

        const SizedBox(height: AppTokens.spaceMd),

        // Tombol Aksi Taktil: Ubah Sediaan & Hapus
        Row(
          children: <Widget>[
            Expanded(
              flex: 3,
              child: _SecondaryTactileButton(
                label: 'Ubah Sediaan',
                icon: Icons.edit_outlined,
                backgroundColor: AppTokens.mint,
                onTap: onEdit,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _SecondaryTactileButton(
                label: 'Hapus',
                icon: Icons.delete_outline_rounded,
                backgroundColor: AppTokens.roseSoft,
                textColor: AppTokens.dangerText,
                onTap: onDelete,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _InspectionMetricBox extends StatelessWidget {
  const _InspectionMetricBox({
    required this.label,
    required this.value,
    this.highlightColor,
  });

  final String label;
  final String value;
  final Color? highlightColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: highlightColor ?? AppTokens.paper,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: highlightColor != null
              ? AppTokens.ink
              : AppTokens.borderSubtle,
          width: highlightColor != null ? 1.4 : 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: AppTokens.inkMuted,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTokens.tabularStyle(
              const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TactileSummaryFilterBox extends StatelessWidget {
  const _TactileSummaryFilterBox({
    required this.label,
    required this.count,
    required this.backgroundColor,
    required this.activeFillColor,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final Color backgroundColor;
  final Color activeFillColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final formattedCount = RupiahUtils.format(count, pakaiSimbol: false);

    return Semantics(
      button: true,
      selected: isSelected,
      label: '$label: $formattedCount item',
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? activeFillColor : backgroundColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppTokens.ink,
            width: isSelected ? 2.2 : AppTokens.tactileBorderWidth,
          ),
          boxShadow: isSelected ? AppTokens.tactileShadowSm : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Container(
              constraints: const BoxConstraints(minHeight: 68),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  formattedCount,
                  style: AppTokens.tabularStyle(
                    const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.ink,
                      height: 1.1,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (isSelected) ...<Widget>[
                      const Icon(
                        Icons.check_rounded,
                        size: 12,
                        color: AppTokens.ink,
                      ),
                      const SizedBox(width: 2),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isSelected
                              ? FontWeight.w800
                              : FontWeight.w700,
                          color: AppTokens.ink,
                        ),
                      ),
                    ),
                  ],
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

class _CompositionTrackRow extends StatelessWidget {
  const _CompositionTrackRow({
    required this.label,
    required this.count,
    required this.total,
    required this.fillColor,
  });

  final String label;
  final int count;
  final int total;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    final safeDenominator = total > 0 ? total : 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.ink,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              RupiahUtils.format(count, pakaiSimbol: false),
              style: AppTokens.tabularStyle(
                const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w800,
                  color: AppTokens.ink,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
        TactileStripeProgressBar(
          numerator: count,
          denominator: safeDenominator,
          fillColor: fillColor,
          height: 14.0,
        ),
      ],
    );
  }
}

class _CategoryFilterPill extends StatelessWidget {
  const _CategoryFilterPill({
    required this.label,
    required this.isSelected,
    required this.activeFill,
    required this.activeTextColor,
    required this.inactiveFill,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool isSelected;
  final Color activeFill;
  final Color activeTextColor;
  final Color inactiveFill;
  final VoidCallback onTap;
  final IconData? icon;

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
          child: Container(
            constraints: const BoxConstraints(minHeight: 38),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                if (icon != null) ...<Widget>[
                  Icon(icon, size: 14, color: fg),
                  const SizedBox(width: 5),
                ],
                Text(
                  label,
                  style: AppTokens.tabularStyle(
                    TextStyle(
                      fontSize: 12,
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
    );
  }
}

class _PrimaryMintButton extends StatelessWidget {
  const _PrimaryMintButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTokens.mint,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            constraints: const BoxConstraints(minHeight: 48),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
            alignment: Alignment.center,
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SecondaryTactileButton extends StatelessWidget {
  const _SecondaryTactileButton({
    required this.label,
    required this.icon,
    required this.onTap,
    this.backgroundColor = AppTokens.surface,
    this.textColor = AppTokens.ink,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            constraints: const BoxConstraints(minHeight: 46),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(icon, size: 17, color: textColor),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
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

class _SmallTactileChipButton extends StatelessWidget {
  const _SmallTactileChipButton({
    required this.label,
    required this.icon,
    required this.fillColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color fillColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: Container(
            constraints: const BoxConstraints(minHeight: 38),
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(icon, size: 14, color: AppTokens.ink),
                const SizedBox(width: 5),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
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
