import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/command_search_bar.dart';
import '../../../app/widgets/owner_pin_dialog.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../providers/supplier_providers.dart';
import 'supplier_form_dialog.dart';

/// Filter cepat termin pembayaran pada daftar Master Supplier / PBF.
enum _SupplierTerminFilter {
  semua,
  tunai,
  tempo,
  siapWa,
}

/// Halaman Master Supplier & Pedagang Besar Farmasi (PBF) bergaya Bento Taktil
/// Mode Terang sesuai `DESIGN.md`.
class SupplierListScreen extends ConsumerStatefulWidget {
  const SupplierListScreen({super.key});

  @override
  ConsumerState<SupplierListScreen> createState() => _SupplierListScreenState();
}

class _SupplierListScreenState extends ConsumerState<SupplierListScreen> {
  static const double _bentoTwoColumnBreakpoint = 960.0;

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  _SupplierTerminFilter _terminFilter = _SupplierTerminFilter.semua;
  String? _selectedSupplierId;

  @override
  void initState() {
    super.initState();
    final initialQuery = ref.read(supplierSearchQueryProvider);
    if (initialQuery.isNotEmpty) {
      _searchController.text = initialQuery;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Color _avatarColorForSupplier(String idOrName) {
    var hash = 0;
    for (final unit in idOrName.codeUnits) {
      hash = (hash * 31 + unit) & 0x7FFFFFFF;
    }
    const palette = <Color>[
      AppTokens.peach,
      AppTokens.sky,
      AppTokens.mint,
    ];
    return palette[hash % palette.length];
  }

  List<SupplierRow> _applyTerminFilter(List<SupplierRow> baseList) {
    switch (_terminFilter) {
      case _SupplierTerminFilter.semua:
        return baseList;
      case _SupplierTerminFilter.tunai:
        return baseList.where((s) => s.terminHari == 0).toList();
      case _SupplierTerminFilter.tempo:
        return baseList.where((s) => s.terminHari > 0).toList();
      case _SupplierTerminFilter.siapWa:
        return baseList
            .where((s) => s.noWa != null && s.noWa!.trim().isNotEmpty)
            .toList();
    }
  }

  _SupplierSummaryCounts _computeCounts(List<SupplierRow> allSuppliers) {
    var tunai = 0;
    var tempo = 0;
    var siapWa = 0;

    for (final s in allSuppliers) {
      if (s.terminHari == 0) {
        tunai++;
      } else {
        tempo++;
      }
      if (s.noWa != null && s.noWa!.trim().isNotEmpty) {
        siapWa++;
      }
    }

    return _SupplierSummaryCounts(
      total: allSuppliers.length,
      tunai: tunai,
      tempo: tempo,
      siapWa: siapWa,
    );
  }

  SupplierRow? _resolveSelectedSupplier({
    required List<SupplierRow> visibleList,
    required List<SupplierRow> allList,
  }) {
    if (_selectedSupplierId != null) {
      for (final s in visibleList) {
        if (s.id == _selectedSupplierId) return s;
      }
      for (final s in allList) {
        if (s.id == _selectedSupplierId) return s;
      }
    }
    if (visibleList.isNotEmpty) return visibleList.first;
    if (allList.isNotEmpty) return allList.first;
    return null;
  }

  Future<void> _handleAddSupplier() async {
    final created = await SupplierFormDialog.show(context);
    if (!mounted || created == null) return;

    setState(() {
      _selectedSupplierId = created.id;
    });
    _showSnackBar('Mitra PBF baru disimpan: ${created.nama}');
  }

  Future<void> _handleEditSupplier(SupplierRow supplier) async {
    final updated = await SupplierFormDialog.show(
      context,
      existingSupplier: supplier,
    );
    if (!mounted || updated == null) return;

    setState(() {
      _selectedSupplierId = updated.id;
    });
    _showSnackBar('Data PBF diperbarui: ${updated.nama}');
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

  Future<bool> _handleDeleteSupplier(SupplierRow supplier) async {
    final actor = await _resolveActiveActor();
    if (!mounted) return false;
    if (actor == null) {
      _showSnackBar('Sesi petugas belum aktif. Silakan masuk terlebih dahulu.');
      return false;
    }

    final repo = ref.read(supplierRepositoryProvider);
    DeleteMasterOutcome? executedOutcome;

    await OwnerApprovalDeleteDialog.show(
      context,
      itemTitle: supplier.nama,
      itemTypeLabel: 'Supplier / PBF',
      onExecuteDelete: ({String? ownerPin, String? alasan}) async {
        final result = await repo.deleteSupplier(
          id: supplier.id,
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
        _selectedSupplierId == supplier.id) {
      setState(() {
        _selectedSupplierId = null;
      });
    }

    _showSnackBar(outcome.message);
    return outcome.status == DeleteMasterStatus.deletedImmediately;
  }

  Future<void> _copyWaNumber(String noWa) async {
    await Clipboard.setData(ClipboardData(text: noWa));
    if (!mounted) return;
    _showSnackBar('Nomor WhatsApp "$noWa" disalin ke papan klip.');
  }

  void _resetAllFilters() {
    _searchController.clear();
    ref.read(supplierSearchQueryProvider.notifier).state = '';
    setState(() {
      _terminFilter = _SupplierTerminFilter.semua;
    });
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

  Future<void> _showMobileDetailSheet(SupplierRow initialSupplier) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return Consumer(
          builder: (context, sheetRef, _) {
            final allList =
                sheetRef.watch(allActiveSuppliersProvider).valueOrNull ??
                const <SupplierRow>[];
            SupplierRow? latest;
            for (final item in allList) {
              if (item.id == initialSupplier.id) {
                latest = item;
                break;
              }
            }
            final displayed = latest ?? initialSupplier;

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
                    _SupplierDetailCardContent(
                      supplier: displayed,
                      avatarFill: _avatarColorForSupplier(displayed.id),
                      onCopyWa: _copyWaNumber,
                      onEdit: () async {
                        Navigator.of(sheetContext).pop();
                        await _handleEditSupplier(displayed);
                      },
                      onDelete: () async {
                        Navigator.of(sheetContext).pop();
                        await _handleDeleteSupplier(displayed);
                      },
                    ),
                    const SizedBox(height: AppTokens.spaceMd),
                    const _SopPbfGuidanceBox(),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final searchQuery = ref.watch(supplierSearchQueryProvider);
    final allSuppliersAsync = ref.watch(allActiveSuppliersProvider);
    final filteredSuppliersAsync = ref.watch(filteredSuppliersProvider);

    if (searchQuery.isEmpty &&
        _searchController.text.isNotEmpty &&
        !_searchFocusNode.hasFocus) {
      _searchController.clear();
    }

    final allSuppliers =
        allSuppliersAsync.valueOrNull ?? const <SupplierRow>[];
    final counts = _computeCounts(allSuppliers);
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
                  _buildTerminFilterPills(counts),
                  const SizedBox(height: AppTokens.spaceMd),
                  Expanded(
                    child: _buildWideBentoWorkspace(
                      filteredSuppliersAsync: filteredSuppliersAsync,
                      allSuppliers: allSuppliers,
                      counts: counts,
                      searchQuery: searchQuery,
                    ),
                  ),
                ],
              ),
            );
          }

          return _buildNarrowResponsiveWorkspace(
            greetingName: greetingName,
            counts: counts,
            searchQuery: searchQuery,
            filteredSuppliersAsync: filteredSuppliersAsync,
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
          'Halo, $greetingName · $formattedTotal Mitra PBF Aktif',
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
          'Master Supplier & Pedagang Besar Farmasi',
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.3,
            color: AppTokens.ink,
          ),
        ),
      ],
    );

    final addBtn = _SupplierPrimaryMintButton(
      label: '+ Tambah Supplier',
      onTap: _handleAddSupplier,
    );

    final commandBar = CommandSearchBar(
      controller: _searchController,
      focusNode: _searchFocusNode,
      hintText: 'Cari nama PBF, nomor WhatsApp, atau alamat...',
      showScannerReadyIndicator: false,
      onChanged: (val) {
        ref.read(supplierSearchQueryProvider.notifier).state = val;
      },
      onClear: () {
        ref.read(supplierSearchQueryProvider.notifier).state = '';
      },
      primaryAction: addBtn,
    );

    if (isWideLayout) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Expanded(flex: 5, child: greetingBlock),
          const SizedBox(width: AppTokens.spaceLg),
          Expanded(flex: 5, child: commandBar),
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

  Widget _buildTerminFilterPills(_SupplierSummaryCounts counts) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: <Widget>[
        _SupplierFilterPill(
          label:
              'Semua (${RupiahUtils.format(counts.total, pakaiSimbol: false)})',
          isSelected: _terminFilter == _SupplierTerminFilter.semua,
          activeFill: AppTokens.ink,
          activeTextColor: AppTokens.surface,
          onTap: () => setState(() {
            _terminFilter = _SupplierTerminFilter.semua;
          }),
        ),
        _SupplierFilterPill(
          label:
              'Tunai / COD · ${RupiahUtils.format(counts.tunai, pakaiSimbol: false)}',
          isSelected: _terminFilter == _SupplierTerminFilter.tunai,
          activeFill: AppTokens.mint,
          activeTextColor: AppTokens.ink,
          onTap: () => setState(() {
            _terminFilter = _terminFilter == _SupplierTerminFilter.tunai
                ? _SupplierTerminFilter.semua
                : _SupplierTerminFilter.tunai;
          }),
        ),
        _SupplierFilterPill(
          label:
              'Faktur Tempo · ${RupiahUtils.format(counts.tempo, pakaiSimbol: false)}',
          isSelected: _terminFilter == _SupplierTerminFilter.tempo,
          activeFill: AppTokens.butter,
          activeTextColor: AppTokens.ink,
          onTap: () => setState(() {
            _terminFilter = _terminFilter == _SupplierTerminFilter.tempo
                ? _SupplierTerminFilter.semua
                : _SupplierTerminFilter.tempo;
          }),
        ),
        _SupplierFilterPill(
          label:
              'Siap WhatsApp · ${RupiahUtils.format(counts.siapWa, pakaiSimbol: false)}',
          isSelected: _terminFilter == _SupplierTerminFilter.siapWa,
          activeFill: AppTokens.sky,
          activeTextColor: AppTokens.ink,
          onTap: () => setState(() {
            _terminFilter = _terminFilter == _SupplierTerminFilter.siapWa
                ? _SupplierTerminFilter.semua
                : _SupplierTerminFilter.siapWa;
          }),
        ),
      ],
    );
  }

  Widget _buildWideBentoWorkspace({
    required AsyncValue<List<SupplierRow>> filteredSuppliersAsync,
    required List<SupplierRow> allSuppliers,
    required _SupplierSummaryCounts counts,
    required String searchQuery,
  }) {
    final baseList =
        filteredSuppliersAsync.valueOrNull ?? const <SupplierRow>[];
    final visibleList = _applyTerminFilter(baseList);
    final selectedSupplier = _resolveSelectedSupplier(
      visibleList: visibleList,
      allList: allSuppliers,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Kiri (flex 7): Daftar Kartu PBF Taktil
        Expanded(
          flex: 7,
          child: filteredSuppliersAsync.when(
            loading: () => _buildLoadingState(),
            error: (err, _) => _buildErrorState(err),
            data: (rows) {
              final items = _applyTerminFilter(rows);
              if (items.isEmpty) {
                return _buildEmptyState(
                  hasActiveFilter:
                      searchQuery.trim().isNotEmpty ||
                      _terminFilter != _SupplierTerminFilter.semua,
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.only(bottom: AppTokens.spaceLg),
                itemCount: items.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  final supplier = items[index];
                  final isSelected = selectedSupplier?.id == supplier.id;
                  return _SupplierBentoCard(
                    supplier: supplier,
                    avatarFill: _avatarColorForSupplier(supplier.id),
                    isSelected: isSelected,
                    onTap: () {
                      setState(() {
                        _selectedSupplierId = supplier.id;
                      });
                    },
                    onEditTap: () => _handleEditSupplier(supplier),
                    onDeleteTap: () =>
                        unawaited(_handleDeleteSupplier(supplier)),
                  );
                },
              );
            },
          ),
        ),
        const SizedBox(width: AppTokens.spaceLg),

        // Kanan (flex 5): Ringkasan Mitra PBF + Detail Cepat Supplier Terpilih
        Expanded(
          flex: 5,
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: AppTokens.spaceLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                _buildRingkasanMitraBentoPanel(counts),
                const SizedBox(height: AppTokens.spaceMd),
                _buildDetailCepatBentoPanel(selectedSupplier),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildNarrowResponsiveWorkspace({
    required String greetingName,
    required _SupplierSummaryCounts counts,
    required String searchQuery,
    required AsyncValue<List<SupplierRow>> filteredSuppliersAsync,
  }) {
    final hasActiveFilter =
        searchQuery.trim().isNotEmpty ||
        _terminFilter != _SupplierTerminFilter.semua;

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
                _buildSummaryQuickBoxes(counts),
                const SizedBox(height: AppTokens.spaceSm),
                _buildTerminFilterPills(counts),
              ],
            ),
          ),
        ),
        ...filteredSuppliersAsync.when<List<Widget>>(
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
          data: (rows) {
            final items = _applyTerminFilter(rows);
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
                    final supplier = items[index];
                    return _SupplierBentoCard(
                      supplier: supplier,
                      avatarFill: _avatarColorForSupplier(supplier.id),
                      isSelected: _selectedSupplierId == supplier.id,
                      onTap: () {
                        setState(() {
                          _selectedSupplierId = supplier.id;
                        });
                        unawaited(_showMobileDetailSheet(supplier));
                      },
                      onEditTap: () => _handleEditSupplier(supplier),
                      onDeleteTap: () =>
                          unawaited(_handleDeleteSupplier(supplier)),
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

  Widget _buildSummaryQuickBoxes(_SupplierSummaryCounts counts) {
    return Row(
      children: <Widget>[
        Expanded(
          child: _SupplierSummaryBox(
            label: 'Total PBF',
            count: counts.total,
            backgroundColor: AppTokens.skySoft,
            activeColor: AppTokens.sky,
            isSelected: _terminFilter == _SupplierTerminFilter.semua,
            onTap: () => setState(() {
              _terminFilter = _SupplierTerminFilter.semua;
            }),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _SupplierSummaryBox(
            label: 'Tunai / COD',
            count: counts.tunai,
            backgroundColor: AppTokens.mintSoft,
            activeColor: AppTokens.mint,
            isSelected: _terminFilter == _SupplierTerminFilter.tunai,
            onTap: () => setState(() {
              _terminFilter = _terminFilter == _SupplierTerminFilter.tunai
                  ? _SupplierTerminFilter.semua
                  : _SupplierTerminFilter.tunai;
            }),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _SupplierSummaryBox(
            label: 'Faktur Tempo',
            count: counts.tempo,
            backgroundColor: AppTokens.butterSoft,
            activeColor: AppTokens.butter,
            isSelected: _terminFilter == _SupplierTerminFilter.tempo,
            onTap: () => setState(() {
              _terminFilter = _terminFilter == _SupplierTerminFilter.tempo
                  ? _SupplierTerminFilter.semua
                  : _SupplierTerminFilter.tempo;
            }),
          ),
        ),
      ],
    );
  }

  Widget _buildRingkasanMitraBentoPanel(_SupplierSummaryCounts counts) {
    final safeTotal = counts.total > 0 ? counts.total : 1;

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
                      'Ringkasan Mitra PBF',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Komposisi termin pembayaran & kesiapan PO',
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
                  '${RupiahUtils.format(counts.total, pakaiSimbol: false)} PBF',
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
          _buildSummaryQuickBoxes(counts),
          const SizedBox(height: AppTokens.spaceMd),

          // Capsule Progress Tracks nyata
          _SupplierTrackRow(
            label: 'Pembayaran Tunai / COD (0 Hari)',
            count: counts.tunai,
            denominator: safeTotal,
            fillColor: AppTokens.mint,
          ),
          const SizedBox(height: 11),
          _SupplierTrackRow(
            label: 'Faktur Tempo (Hutang Dagang)',
            count: counts.tempo,
            denominator: safeTotal,
            fillColor: AppTokens.butter,
          ),
          const SizedBox(height: 11),
          _SupplierTrackRow(
            label: 'Nomor WhatsApp Tersedia untuk PO',
            count: counts.siapWa,
            denominator: safeTotal,
            fillColor: AppTokens.sky,
          ),

          const SizedBox(height: AppTokens.spaceMd),
          const _SopPbfGuidanceBox(),
        ],
      ),
    );
  }

  Widget _buildDetailCepatBentoPanel(SupplierRow? selected) {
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
      child: selected == null
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Text(
                  'Detail Cepat Supplier Terpilih',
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
                        Icons.local_shipping_outlined,
                        size: 30,
                        color: AppTokens.inkMuted,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Pilih salah satu kartu mitra PBF di sebelah kiri untuk meninjau kontak WhatsApp, termin faktur, dan catatan pengiriman.',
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
          : _SupplierDetailCardContent(
              supplier: selected,
              avatarFill: _avatarColorForSupplier(selected.id),
              onCopyWa: _copyWaNumber,
              onEdit: () => _handleEditSupplier(selected),
              onDelete: () => unawaited(_handleDeleteSupplier(selected)),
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
              'Memuat daftar mitra PBF dari penyimpanan lokal...',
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
              'Gagal memuat daftar supplier / PBF',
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
            _SupplierPrimaryMintButton(
              label: 'Muat Ulang Data PBF',
              onTap: () {
                ref.invalidate(allActiveSuppliersProvider);
                ref.invalidate(filteredSuppliersProvider);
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
                    : AppTokens.peachSoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: AppTokens.ink,
                  width: AppTokens.tactileBorderWidth,
                ),
              ),
              child: Icon(
                hasActiveFilter
                    ? Icons.search_off_rounded
                    : Icons.local_shipping_outlined,
                size: 28,
                color: AppTokens.ink,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              hasActiveFilter
                  ? 'Tidak ada mitra PBF yang sesuai pencarian'
                  : 'Belum ada mitra PBF / Supplier terdaftar',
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
                  ? 'Coba kata kunci lain atau tampilkan kembali seluruh mitra PBF.'
                  : 'Catat distributor resmi beserta nomor WhatsApp dan termin pembayaran faktur untuk menyiapkan pembuatan PO.',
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
                  _SupplierSecondaryButton(
                    label: 'Tampilkan Semua PBF',
                    icon: Icons.filter_alt_off_rounded,
                    onTap: _resetAllFilters,
                  ),
                _SupplierPrimaryMintButton(
                  label: '+ Tambah Supplier',
                  onTap: _handleAddSupplier,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SupplierSummaryCounts {
  const _SupplierSummaryCounts({
    required this.total,
    required this.tunai,
    required this.tempo,
    required this.siapWa,
  });

  final int total;
  final int tunai;
  final int tempo;
  final int siapWa;
}

class _SupplierBentoCard extends StatelessWidget {
  const _SupplierBentoCard({
    required this.supplier,
    required this.avatarFill,
    required this.isSelected,
    required this.onTap,
    required this.onEditTap,
    required this.onDeleteTap,
  });

  final SupplierRow supplier;
  final Color avatarFill;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onEditTap;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    final initials = SupplierFormDialog.extractInitials(supplier.nama);
    final isTunai = supplier.terminHari == 0;
    final hasWa = supplier.noWa != null && supplier.noWa!.trim().isNotEmpty;
    final hasAlamat =
        supplier.alamat != null && supplier.alamat!.trim().isNotEmpty;
    final hasCatatan =
        supplier.catatan != null && supplier.catatan!.trim().isNotEmpty;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      decoration: BoxDecoration(
        color: isSelected ? AppTokens.skySoft : AppTokens.surface,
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
              // Kotak Inisial 2 Huruf (peach / sky / mint)
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: avatarFill,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppTokens.ink,
                    width: AppTokens.tactileBorderWidth,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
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

              // Informasi Nama, Termin, WA, Alamat, & Catatan
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Wrap(
                      spacing: 8,
                      runSpacing: 5,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: <Widget>[
                        Text(
                          supplier.nama,
                          style: const TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                        ),
                        _TerminBadge(terminHari: supplier.terminHari),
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
                    const SizedBox(height: 6),
                    Row(
                      children: <Widget>[
                        Icon(
                          hasWa
                              ? Icons.chat_outlined
                              : Icons.phone_disabled_outlined,
                          size: 14.5,
                          color: hasWa ? AppTokens.primary : AppTokens.inkMuted,
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            hasWa
                                ? 'WA: ${supplier.noWa!.trim()}'
                                : 'Nomor WhatsApp belum diisi',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTokens.tabularStyle(
                              TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                color: hasWa
                                    ? AppTokens.ink
                                    : AppTokens.inkMuted,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (hasAlamat) ...<Widget>[
                      const SizedBox(height: 4),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(
                              Icons.location_on_outlined,
                              size: 14.5,
                              color: AppTokens.inkMuted,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Expanded(
                            child: Text(
                              supplier.alamat!.trim(),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                    if (hasCatatan) ...<Widget>[
                      const SizedBox(height: 4),
                      Text(
                        supplier.catatan!.trim(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: isTunai
                              ? AppTokens.primary
                              : AppTokens.inkMuted,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Tombol Ubah & Hapus
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _CardPillActionButton(
                    label: 'Ubah',
                    fillColor: AppTokens.surface,
                    textColor: AppTokens.ink,
                    onTap: onEditTap,
                  ),
                  const SizedBox(height: 6),
                  _CardPillActionButton(
                    label: 'Hapus',
                    fillColor: AppTokens.roseSoft,
                    textColor: AppTokens.dangerText,
                    onTap: onDeleteTap,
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

class _TerminBadge extends StatelessWidget {
  const _TerminBadge({required this.terminHari});

  final int terminHari;

  @override
  Widget build(BuildContext context) {
    final isTunai = terminHari == 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3.5),
      decoration: BoxDecoration(
        color: isTunai ? AppTokens.mintSoft : AppTokens.butterSoft,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTokens.ink, width: 1.3),
      ),
      child: Text(
        isTunai ? 'Tunai' : 'Tempo $terminHari Hari',
        style: AppTokens.tabularStyle(
          const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: AppTokens.ink,
          ),
        ),
      ),
    );
  }
}

class _SupplierDetailCardContent extends StatelessWidget {
  const _SupplierDetailCardContent({
    required this.supplier,
    required this.avatarFill,
    required this.onCopyWa,
    required this.onEdit,
    required this.onDelete,
  });

  final SupplierRow supplier;
  final Color avatarFill;
  final ValueChanged<String> onCopyWa;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final initials = SupplierFormDialog.extractInitials(supplier.nama);
    final hasWa = supplier.noWa != null && supplier.noWa!.trim().isNotEmpty;
    final cleanWa = supplier.noWa?.trim() ?? '';
    final hasAlamat =
        supplier.alamat != null && supplier.alamat!.trim().isNotEmpty;
    final hasCatatan =
        supplier.catatan != null && supplier.catatan!.trim().isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const Text(
          'Detail Cepat Supplier Terpilih',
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
                  color: avatarFill,
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: AppTokens.ink,
                    width: AppTokens.tactileBorderWidth,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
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
                      supplier.nama,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    const SizedBox(height: 6),
                    _TerminBadge(terminHari: supplier.terminHari),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Kontak WhatsApp PBF
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: hasWa ? AppTokens.mintSoft : AppTokens.butterSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTokens.ink, width: 1.5),
          ),
          child: Row(
            children: <Widget>[
              const Icon(Icons.chat_outlined, size: 20, color: AppTokens.ink),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Nomor WhatsApp Pemesanan PO',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hasWa ? cleanWa : 'Belum diisi',
                      style: AppTokens.tabularStyle(
                        const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: AppTokens.ink,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (hasWa)
                _CardPillActionButton(
                  label: 'Salin WA',
                  fillColor: AppTokens.surface,
                  textColor: AppTokens.ink,
                  onTap: () => onCopyWa(cleanWa),
                )
              else
                _CardPillActionButton(
                  label: 'Isi Nomor',
                  fillColor: AppTokens.butter,
                  textColor: AppTokens.ink,
                  onTap: onEdit,
                ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Alamat & Catatan
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTokens.paper,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppTokens.borderSubtle),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Text(
                'Alamat Kantor / Gudang',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.inkMuted,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                hasAlamat ? supplier.alamat!.trim() : 'Alamat belum dicatat',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: hasAlamat ? AppTokens.ink : AppTokens.inkMuted,
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: Divider(height: 1, color: AppTokens.borderSubtle),
              ),
              const Text(
                'Catatan Produk & Pengiriman',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.inkMuted,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                hasCatatan
                    ? supplier.catatan!.trim()
                    : 'Belum ada catatan khusus untuk PBF ini',
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: hasCatatan ? AppTokens.ink : AppTokens.inkMuted,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: AppTokens.spaceMd),

        Row(
          children: <Widget>[
            Expanded(
              flex: 3,
              child: _SupplierSecondaryButton(
                label: 'Ubah Supplier',
                icon: Icons.edit_outlined,
                backgroundColor: AppTokens.mint,
                onTap: onEdit,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _SupplierSecondaryButton(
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

class _SopPbfGuidanceBox extends StatelessWidget {
  const _SopPbfGuidanceBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTokens.skySoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTokens.ink, width: 1.4),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(Icons.fact_check_outlined, size: 17, color: AppTokens.ink),
              SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Pengingat SOP Pemesanan & Penerimaan PBF',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 6),
          Text(
            '• SOP-04: Cek Saran Belanja saat buka shift pagi. Kirim PO via WhatsApp setelah disetujui pemilik.\n'
            '• SOP-05: Periksa fisik barang, nomor batch, dan kedaluwarsa (>= 12 bulan) sebelum tanda tangan faktur.',
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: AppTokens.ink,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _SupplierSummaryBox extends StatelessWidget {
  const _SupplierSummaryBox({
    required this.label,
    required this.count,
    required this.backgroundColor,
    required this.activeColor,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final Color backgroundColor;
  final Color activeColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final formattedCount = RupiahUtils.format(count, pakaiSimbol: false);
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? activeColor : backgroundColor,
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
            constraints: const BoxConstraints(minHeight: 66),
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
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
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

class _SupplierTrackRow extends StatelessWidget {
  const _SupplierTrackRow({
    required this.label,
    required this.count,
    required this.denominator,
    required this.fillColor,
  });

  final String label;
  final int count;
  final int denominator;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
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
          denominator: denominator,
          fillColor: fillColor,
          height: 14.0,
        ),
      ],
    );
  }
}

class _SupplierFilterPill extends StatelessWidget {
  const _SupplierFilterPill({
    required this.label,
    required this.isSelected,
    required this.activeFill,
    required this.activeTextColor,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color activeFill;
  final Color activeTextColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? activeTextColor : AppTokens.ink;
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? activeFill : AppTokens.surface,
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
            child: Text(
              label,
              style: AppTokens.tabularStyle(
                TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: fg,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CardPillActionButton extends StatelessWidget {
  const _CardPillActionButton({
    required this.label,
    required this.fillColor,
    required this.textColor,
    required this.onTap,
  });

  final String label;
  final Color fillColor;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: fillColor,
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
          onTap: onTap,
          borderRadius: AppTokens.pillBorderRadius,
          child: Container(
            constraints: const BoxConstraints(minHeight: 34, minWidth: 66),
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
            alignment: Alignment.center,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: textColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SupplierPrimaryMintButton extends StatelessWidget {
  const _SupplierPrimaryMintButton({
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

class _SupplierSecondaryButton extends StatelessWidget {
  const _SupplierSecondaryButton({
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
