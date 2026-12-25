import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/bento_kit.dart';
import '../../../app/widgets/golongan_badge.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/fefo_calculator.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/stok_repository.dart';
import '../providers/stok_providers.dart';

enum _StokView { stok, kartu, opname }

enum _StokFilter { semua, menipis, ed6, ed3, kedaluwarsa }

/// Halaman Minggu 2 (Stok per Batch, Peringatan ED, Kartu Stok, Musnah/Retur)
/// dan Minggu 6 (Stok Opname SOP-08) bergaya Bento Taktil Mode Terang.
class StokScreen extends ConsumerStatefulWidget {
  const StokScreen({super.key});

  @override
  ConsumerState<StokScreen> createState() => _StokScreenState();
}

class _StokScreenState extends ConsumerState<StokScreen> {
  _StokView _view = _StokView.stok;
  _StokFilter _filter = _StokFilter.semua;
  String _query = '';

  bool _matchFilter(ProdukStokSummary s) {
    final q = _query.trim().toLowerCase();
    if (q.isNotEmpty &&
        !s.produk.nama.toLowerCase().contains(q) &&
        !(s.produk.rak ?? '').toLowerCase().contains(q) &&
        !(s.produk.barcode ?? '').toLowerCase().contains(q)) {
      return false;
    }
    bool anyBatch(EdStatus st) =>
        s.batches.any((b) => b.saldoStrip > 0 && b.edStatus == st);
    return switch (_filter) {
      _StokFilter.semua => true,
      _StokFilter.menipis => s.isBelowMinimum,
      _StokFilter.ed6 => anyBatch(EdStatus.mendekati6Bulan),
      _StokFilter.ed3 => anyBatch(EdStatus.kritis3Bulan),
      _StokFilter.kedaluwarsa => anyBatch(EdStatus.kedaluwarsa),
    };
  }

  @override
  Widget build(BuildContext context) {
    final summariesAsync = ref.watch(produkStokSummariesProvider);
    final user = ref.watch(currentUserProvider);

    return BentoPageScaffold(
      eyebrow: 'Halo, ${user?.nama ?? "Petugas"} · Minggu 2 & 6',
      title: 'Stok, Kedaluwarsa & Opname',
      actions: <Widget>[
        if (_view == _StokView.stok)
          BentoButton(
            label: '+ Input Batch / Saldo Awal',
            onTap: () => _openTambahBatch(summariesAsync.valueOrNull ?? const []),
          ),
      ],
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            BentoPillChoice(
              label: 'Stok & Kedaluwarsa',
              icon: Icons.inventory_2_outlined,
              isSelected: _view == _StokView.stok,
              onTap: () => setState(() => _view = _StokView.stok),
            ),
            BentoPillChoice(
              label: 'Kartu Stok',
              icon: Icons.receipt_long_outlined,
              isSelected: _view == _StokView.kartu,
              onTap: () => setState(() => _view = _StokView.kartu),
            ),
            BentoPillChoice(
              label: 'Stok Opname',
              icon: Icons.fact_check_outlined,
              isSelected: _view == _StokView.opname,
              onTap: () => setState(() => _view = _StokView.opname),
            ),
          ],
        ),
        const SizedBox(height: 14),
        summariesAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => BentoEmptyState(
            title: 'Gagal memuat stok',
            message: e.toString(),
            icon: Icons.error_outline,
          ),
          data: (summaries) => switch (_view) {
            _StokView.stok => _buildStokView(summaries),
            _StokView.kartu => _KartuStokView(summaries: summaries),
            _StokView.opname => _OpnameView(summaries: summaries),
          },
        ),
      ],
    );
  }

  Widget _buildStokView(List<ProdukStokSummary> summaries) {
    final filtered = summaries.where(_matchFilter).toList();
    final totalNilai =
        summaries.fold<int>(0, (s, e) => s + e.nilaiPersediaanRupiah);
    final menipis = summaries.where((s) => s.isBelowMinimum).length;
    int countBatch(EdStatus st) => summaries.fold<int>(
          0,
          (sum, s) =>
              sum +
              s.batches.where((b) => b.saldoStrip > 0 && b.edStatus == st).length,
        );

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            hintText: 'Cari obat, rak, atau barcode...',
            prefixIcon: Icon(Icons.search_rounded),
            isDense: true,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            for (final f in _StokFilter.values)
              BentoPillChoice(
                label: switch (f) {
                  _StokFilter.semua => 'Semua (${summaries.length})',
                  _StokFilter.menipis => 'Stok Menipis · $menipis',
                  _StokFilter.ed6 =>
                    'ED <= 6 Bln · ${countBatch(EdStatus.mendekati6Bulan)}',
                  _StokFilter.ed3 =>
                    'ED <= 3 Bln · ${countBatch(EdStatus.kritis3Bulan)}',
                  _StokFilter.kedaluwarsa =>
                    'Kedaluwarsa · ${countBatch(EdStatus.kedaluwarsa)}',
                },
                isSelected: _filter == f,
                onTap: () => setState(() => _filter = f),
              ),
          ],
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          const BentoEmptyState(
            title: 'Tidak ada obat yang cocok',
            message: 'Ubah kata kunci atau filter untuk melihat stok lain.',
          )
        else
          for (final s in filtered) ...<Widget>[
            _ProdukStokCard(
              summary: s,
              onKartuStok: () {
                ref.read(kartuStokProdukFilterProvider.notifier).state =
                    s.produk.id;
                setState(() => _view = _StokView.kartu);
              },
              onMusnah: (batchItem) => _openMutasiKeluar(s, batchItem),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );

    final right = TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Ringkasan Persediaan',
            subtitle: 'Dihitung langsung dari kartu stok per batch',
          ),
          const SizedBox(height: 12),
          BentoStatTile(
            label: 'Nilai Persediaan (Harga Beli)',
            valueText: RupiahUtils.format(totalNilai),
            fillColor: AppTokens.mintSoft,
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoStatTile(
                  label: 'Stok Menipis',
                  valueText: '$menipis obat',
                  fillColor: AppTokens.butterSoft,
                  isSelected: _filter == _StokFilter.menipis,
                  onTap: () => setState(() => _filter = _StokFilter.menipis),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BentoStatTile(
                  label: 'Batch Kedaluwarsa',
                  valueText: '${countBatch(EdStatus.kedaluwarsa)} batch',
                  fillColor: AppTokens.roseSoft,
                  isSelected: _filter == _StokFilter.kedaluwarsa,
                  onTap: () =>
                      setState(() => _filter = _StokFilter.kedaluwarsa),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoStatTile(
                  label: 'ED <= 6 Bulan',
                  valueText: '${countBatch(EdStatus.mendekati6Bulan)} batch',
                  fillColor: AppTokens.butterSoft,
                  isSelected: _filter == _StokFilter.ed6,
                  onTap: () => setState(() => _filter = _StokFilter.ed6),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BentoStatTile(
                  label: 'ED <= 3 Bulan',
                  valueText: '${countBatch(EdStatus.kritis3Bulan)} batch',
                  fillColor: AppTokens.peachSoft,
                  isSelected: _filter == _StokFilter.ed3,
                  onTap: () => setState(() => _filter = _StokFilter.ed3),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const BentoNoteBox(
            title: 'SOP-07 Pengelolaan Kedaluwarsa',
            fill: AppTokens.butterSoft,
            icon: Icons.event_busy_outlined,
            lines: <String>[
              'ED <= 6 bulan: taruh di depan rak dan tawarkan lebih dulu.',
              'ED <= 3 bulan: retur ke PBF atau diskon dengan izin Pemilik.',
              'Sudah kedaluwarsa: otomatis diblokir di kasir, pisahkan ke karantina, lalu catat Pemusnahan.',
            ],
          ),
        ],
      ),
    );

    return BentoTwoColumn(left: left, right: right);
  }

  Future<void> _openTambahBatch(List<ProdukStokSummary> summaries) async {
    final actor = ref.read(currentUserProvider);
    if (actor == null || summaries.isEmpty) return;
    final result = await showDialog<bool>(
      context: context,
      builder: (ctx) => _TambahBatchDialog(
        produks: summaries.map((s) => s.produk).toList(),
        actor: actor,
      ),
    );
    if (result == true && mounted) {
      showBentoSnack(context, 'Batch stok berhasil dicatat ke kartu stok.');
    }
  }

  Future<void> _openMutasiKeluar(
    ProdukStokSummary s,
    BatchStokItem batchItem,
  ) async {
    final actor = ref.read(currentUserProvider);
    if (actor == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => _MutasiKeluarDialog(
        summary: s,
        batchItem: batchItem,
        actor: actor,
      ),
    );
    if (ok == true && mounted) {
      showBentoSnack(context, 'Pengurangan stok batch berhasil dicatat.');
    }
  }
}

class _ProdukStokCard extends StatelessWidget {
  const _ProdukStokCard({
    required this.summary,
    required this.onKartuStok,
    required this.onMusnah,
  });

  final ProdukStokSummary summary;
  final VoidCallback onKartuStok;
  final ValueChanged<BatchStokItem> onMusnah;

  @override
  Widget build(BuildContext context) {
    final p = summary.produk;
    final golongan = GolonganObat.fromKode(p.golongan);
    final spec = GolonganVisualSpec.of(golongan);
    final activeBatches =
        summary.batches.where((b) => b.saldoStrip > 0).toList();

    return TactileCard(
      compactShadow: true,
      backgroundColor: spec.cardTint,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              GolonganLeadingAvatar(golongan: golongan, size: 44),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      p.nama,
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${(p.rak ?? '').isEmpty ? 'Tanpa Rak' : 'Rak ${p.rak}'} · Min. ${p.stokMinimum} ${p.satuanDasar}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppTokens.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    StokUnitConverter.formatStokLengkap(
                      totalStrip: summary.stokLayakJualStrip,
                      isiPerBox: p.isiPerBox,
                      satuanDasar: p.satuanDasar,
                    ),
                    textAlign: TextAlign.right,
                    style: AppTokens.tabularStyle(
                      const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                  const Text(
                    'layak jual',
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                  if (summary.isBelowMinimum) ...<Widget>[
                    const SizedBox(height: 4),
                    const BentoTag(
                      label: 'STOK MENIPIS',
                      fill: AppTokens.butter,
                      icon: Icons.trending_down_rounded,
                    ),
                  ],
                ],
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (activeBatches.isEmpty)
            const Text(
              'Belum ada batch berstok. Catat penerimaan barang atau saldo awal.',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: AppTokens.inkMuted,
              ),
            )
          else
            for (final b in activeBatches)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: AppTokens.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTokens.borderStrong),
                  ),
                  child: Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 6,
                    children: <Widget>[
                      Text(
                        'Batch ${b.batch.noBatch}',
                        style: AppTokens.tabularStyle(
                          const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                        ),
                      ),
                      Text(
                        'ED ${formatTanggalIndo(b.batch.tglEd)} · ${b.saldoStrip} ${p.satuanDasar}',
                        style: AppTokens.tabularStyle(
                          const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppTokens.inkMuted,
                          ),
                        ),
                      ),
                      EdStatusBadge(status: b.edStatus),
                      BentoButton(
                        label: 'Musnah / Retur',
                        compact: true,
                        backgroundColor: AppTokens.roseSoft,
                        onTap: () => onMusnah(b),
                      ),
                    ],
                  ),
                ),
              ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.centerRight,
            child: BentoButton(
              label: 'Kartu Stok',
              icon: Icons.receipt_long_outlined,
              compact: true,
              backgroundColor: AppTokens.surface,
              onTap: onKartuStok,
            ),
          ),
        ],
      ),
    );
  }
}

class _KartuStokView extends ConsumerWidget {
  const _KartuStokView({required this.summaries});

  final List<ProdukStokSummary> summaries;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(kartuStokProdukFilterProvider);
    final entriesAsync = ref.watch(kartuStokEntriesProvider);

    return TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          BentoPanelHeader(
            title: 'Kartu Stok',
            subtitle:
                'Riwayat masuk dan keluar barang. Stok tidak bisa diedit langsung.',
            trailing: SizedBox(
              width: 240,
              child: DropdownButtonFormField<String?>(
                initialValue: selected,
                isExpanded: true,
                decoration: const InputDecoration(isDense: true),
                items: <DropdownMenuItem<String?>>[
                  const DropdownMenuItem<String?>(
                    value: null,
                    child: Text('Semua Obat'),
                  ),
                  for (final s in summaries)
                    DropdownMenuItem<String?>(
                      value: s.produk.id,
                      child: Text(
                        s.produk.nama,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (v) =>
                    ref.read(kartuStokProdukFilterProvider.notifier).state = v,
              ),
            ),
          ),
          const SizedBox(height: 12),
          entriesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (entries) {
              if (entries.isEmpty) {
                return const BentoEmptyState(
                  title: 'Belum ada mutasi stok',
                  message:
                      'Mutasi muncul otomatis dari penerimaan, penjualan, retur, opname, dan pemusnahan.',
                );
              }
              return Column(
                children: <Widget>[
                  for (final e in entries) _KartuStokRow(entry: e),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _KartuStokRow extends StatelessWidget {
  const _KartuStokRow({required this.entry});

  final KartuStokEntry entry;

  @override
  Widget build(BuildContext context) {
    final m = entry.mutasi;
    final isMasuk = m.qty >= 0;
    final jenis = JenisMutasiStok.fromKode(m.jenis);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppTokens.paper,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTokens.borderStrong),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 64,
            padding: const EdgeInsets.symmetric(vertical: 6),
            decoration: BoxDecoration(
              color: isMasuk ? AppTokens.mintSoft : AppTokens.roseSoft,
              borderRadius: BorderRadius.circular(9),
              border: Border.all(color: AppTokens.ink, width: 1.2),
            ),
            alignment: Alignment.center,
            child: Text(
              '${isMasuk ? '+' : ''}${m.qty}',
              style: AppTokens.tabularStyle(
                TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: isMasuk ? AppTokens.teal : AppTokens.crimson,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '${jenis.label} · ${entry.produkNama}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatTanggalIndo(m.createdAt, sertakanJam: true)} · Batch ${entry.noBatch} · ${entry.petugasNama}${(m.keterangan ?? '').isEmpty ? '' : ' · ${m.keterangan}'}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              const Text(
                'Saldo',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.inkMuted,
                ),
              ),
              Text(
                '${entry.saldoSetelahStrip} ${entry.satuanDasar}',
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
        ],
      ),
    );
  }
}

class _OpnameView extends ConsumerStatefulWidget {
  const _OpnameView({required this.summaries});

  final List<ProdukStokSummary> summaries;

  @override
  ConsumerState<_OpnameView> createState() => _OpnameViewState();
}

class _OpnameViewState extends ConsumerState<_OpnameView> {
  String? _rak;
  final Map<String, TextEditingController> _controllers =
      <String, TextEditingController>{};
  bool _busy = false;

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  List<(ProdukStokSummary, BatchStokItem)> get _targetBatches {
    final list = <(ProdukStokSummary, BatchStokItem)>[];
    for (final s in widget.summaries) {
      if (_rak != null && (s.produk.rak ?? '') != _rak) continue;
      for (final b in s.batches) {
        if (b.saldoStrip != 0) list.add((s, b));
      }
    }
    return list;
  }

  TextEditingController _ctrlFor(BatchStokItem b) {
    return _controllers.putIfAbsent(
      b.batch.id,
      () => TextEditingController(text: '${b.saldoStrip}'),
    );
  }

  Future<void> _submit() async {
    final actor = ref.read(currentUserProvider);
    if (actor == null || _busy) return;
    final targets = _targetBatches;
    if (targets.isEmpty) return;

    String? ownerPin;
    final isPemilik = actor.peran == PeranPengguna.pemilik.kode;
    if (!isPemilik) {
      final jalur = await showJalurPersetujuanDialog(
        context,
        judul: 'Persetujuan Hasil Opname',
        keterangan:
            'Penyesuaian stok wajib disetujui Pemilik sebelum kartu stok berubah.',
      );
      if (jalur == null || !mounted) return;
      if (jalur == JalurPersetujuan.pinPemilik) {
        ownerPin = await showOwnerPinPrompt(context);
        if (ownerPin == null) return;
      }
    }

    setState(() => _busy = true);
    try {
      final header = await ref.read(stokRepositoryProvider).buatDanAjukanStokOpname(
            outletId: ref.read(activeOutletIdProvider),
            actor: actor,
            rakFilter: _rak,
            qtyFisikPerBatchId: <String, int>{
              for (final t in targets)
                t.$2.batch.id: parseAngka(_ctrlFor(t.$2).text),
            },
            ownerPin: ownerPin,
          );
      if (!mounted) return;
      _controllers.clear();
      showBentoSnack(
        context,
        header.status == StatusStokOpname.disetujui.kode
            ? 'Stok opname disetujui dan kartu stok sudah disesuaikan.'
            : 'Hasil opname terkirim ke antrean persetujuan Pemilik.',
      );
    } on Object catch (e) {
      if (mounted) showBentoSnack(context, pesanErrorRamah(e), isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final raks = widget.summaries
        .map((s) => s.produk.rak ?? '')
        .where((r) => r.isNotEmpty)
        .toSet()
        .toList()
      ..sort();
    final targets = _targetBatches;
    var selisihQty = 0;
    var selisihRp = 0;
    for (final t in targets) {
      final fisik = parseAngka(_ctrlFor(t.$2).text);
      final d = fisik - t.$2.saldoStrip;
      selisihQty += d;
      selisihRp += d * t.$2.batch.hargaBeliPerSatuan;
    }
    final historyAsync = ref.watch(stokOpnamesProvider);

    final left = TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Hitung Fisik per Batch',
            subtitle:
                'Opname parsial per rak tiap minggu, opname penuh tiap 3 bulan (SOP-08).',
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              BentoPillChoice(
                label: 'Semua Rak',
                isSelected: _rak == null,
                onTap: () => setState(() => _rak = null),
              ),
              for (final r in raks)
                BentoPillChoice(
                  label: 'Rak $r',
                  isSelected: _rak == r,
                  onTap: () => setState(() => _rak = r),
                ),
            ],
          ),
          const SizedBox(height: 12),
          if (targets.isEmpty)
            const BentoEmptyState(
              title: 'Belum ada batch berstok di rak ini',
              message: 'Pilih rak lain atau catat batch stok terlebih dahulu.',
            )
          else
            for (final t in targets)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTokens.paper,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTokens.borderStrong),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            t.$1.produk.nama,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                          ),
                          Text(
                            'Batch ${t.$2.batch.noBatch} · Sistem ${t.$2.saldoStrip} ${t.$1.produk.satuanDasar}',
                            style: AppTokens.tabularStyle(
                              const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    SizedBox(
                      width: 96,
                      child: TextField(
                        controller: _ctrlFor(t.$2),
                        keyboardType: TextInputType.number,
                        onChanged: (_) => setState(() {}),
                        textAlign: TextAlign.right,
                        decoration: InputDecoration(
                          isDense: true,
                          suffixText: t.$1.produk.satuanDasar,
                          labelText: 'Fisik',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoStatTile(
                  label: 'Selisih Qty',
                  valueText: '${selisihQty > 0 ? '+' : ''}$selisihQty',
                  fillColor:
                      selisihQty == 0 ? AppTokens.mintSoft : AppTokens.butterSoft,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BentoStatTile(
                  label: 'Nilai Selisih',
                  valueText: RupiahUtils.format(selisihRp),
                  fillColor:
                      selisihRp < 0 ? AppTokens.roseSoft : AppTokens.mintSoft,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: BentoButton(
              label: _busy ? 'Memproses...' : 'Simpan Hasil Opname',
              icon: Icons.check_rounded,
              onTap: (_busy || targets.isEmpty) ? null : _submit,
            ),
          ),
        ],
      ),
    );

    final right = TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Riwayat Stok Opname',
            subtitle: 'Status persetujuan dan nilai selisih',
          ),
          const SizedBox(height: 10),
          historyAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (list) {
              if (list.isEmpty) {
                return const BentoEmptyState(
                  title: 'Belum ada sesi opname',
                  message: 'Sesi opname yang disimpan akan tampil di sini.',
                );
              }
              return Column(
                children: <Widget>[
                  for (final o in list)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTokens.paper,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTokens.borderStrong),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  '${o.header.rakFilter == null ? 'Semua Rak' : 'Rak ${o.header.rakFilter}'} · ${formatTanggalIndo(o.header.tanggal, sertakanJam: true)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    color: AppTokens.ink,
                                  ),
                                ),
                              ),
                              _OpnameStatusTag(status: o.header.status),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${o.items.length} batch · selisih ${o.totalSelisihQty} · ${RupiahUtils.format(o.nilaiSelisihRupiah)} · oleh ${o.pembuatNama}',
                            style: AppTokens.tabularStyle(
                              const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );

    return BentoTwoColumn(left: left, right: right);
  }
}

class _OpnameStatusTag extends StatelessWidget {
  const _OpnameStatusTag({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final s = StatusStokOpname.fromKode(status);
    final fill = switch (s) {
      StatusStokOpname.disetujui => AppTokens.mint,
      StatusStokOpname.menungguPersetujuan => AppTokens.butter,
      StatusStokOpname.ditolak => AppTokens.rose,
      StatusStokOpname.draft => AppTokens.canvasSubtle,
    };
    return BentoTag(label: s.label, fill: fill);
  }
}

class _TambahBatchDialog extends ConsumerStatefulWidget {
  const _TambahBatchDialog({required this.produks, required this.actor});

  final List<ProdukRow> produks;
  final PenggunaRow actor;

  @override
  ConsumerState<_TambahBatchDialog> createState() => _TambahBatchDialogState();
}

class _TambahBatchDialogState extends ConsumerState<_TambahBatchDialog> {
  late ProdukRow _produk = widget.produks.first;
  final _batchCtrl = TextEditingController();
  final _boxCtrl = TextEditingController(text: '1');
  final _stripCtrl = TextEditingController(text: '0');
  final _hargaCtrl = TextEditingController();
  DateTime _tglEd = DateTime.now().add(const Duration(days: 540));
  String? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _hargaCtrl.text = '${_produk.hargaBeliTerakhir}';
  }

  @override
  void dispose() {
    _batchCtrl.dispose();
    _boxCtrl.dispose();
    _stripCtrl.dispose();
    _hargaCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(stokRepositoryProvider).tambahBatchStokAwal(
            outletId: ref.read(activeOutletIdProvider),
            actor: widget.actor,
            produkId: _produk.id,
            noBatch: _batchCtrl.text,
            tglEd: _tglEd,
            qtyBox: parseAngka(_boxCtrl.text),
            qtyStrip: parseAngka(_stripCtrl.text),
            hargaBeliPerSatuan: parseAngka(_hargaCtrl.text),
            keterangan: 'Saldo awal / input batch manual',
          );
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (e) {
      setState(() {
        _busy = false;
        _error = pesanErrorRamah(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = parseAngka(_boxCtrl.text) * _produk.isiPerBox +
        parseAngka(_stripCtrl.text);
    final kurang12 = EdClassifier.isKurangDari12Bulan(
      tglEd: _tglEd,
      referenceDate: DateTime.now(),
    );
    return BentoDialogShell(
      title: 'Input Batch / Saldo Awal',
      subtitle: 'Dipakai saat stok opname awal atau koreksi batch baru.',
      icon: Icons.add_box_outlined,
      actions: <Widget>[
        BentoButton(
          label: 'Batal',
          backgroundColor: AppTokens.surface,
          onTap: () => Navigator.of(context).pop(),
        ),
        BentoButton(
          label: _busy ? 'Menyimpan...' : 'Simpan Batch',
          icon: Icons.check_rounded,
          onTap: _busy ? null : _save,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          DropdownButtonFormField<String>(
            initialValue: _produk.id,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Obat', isDense: true),
            items: <DropdownMenuItem<String>>[
              for (final p in widget.produks)
                DropdownMenuItem<String>(value: p.id, child: Text(p.nama)),
            ],
            onChanged: (id) {
              if (id == null) return;
              setState(() {
                _produk = widget.produks.firstWhere((p) => p.id == id);
                _hargaCtrl.text = '${_produk.hargaBeliTerakhir}';
              });
            },
          ),
          const SizedBox(height: 10),
          BentoTextField(
            controller: _batchCtrl,
            label: 'Nomor Batch',
            hint: 'Contoh: BX2407A',
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoNumberField(
                  controller: _boxCtrl,
                  label: 'Jumlah Box',
                  suffix: 'box',
                  onChanged: (_) => setState(() {}),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: BentoNumberField(
                  controller: _stripCtrl,
                  label: 'Tambahan ${_produk.satuanDasar}',
                  suffix: _produk.satuanDasar,
                  onChanged: (_) => setState(() {}),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Total masuk: $total ${_produk.satuanDasar} (1 box = ${_produk.isiPerBox} ${_produk.satuanDasar})',
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppTokens.teal,
            ),
          ),
          const SizedBox(height: 10),
          BentoNumberField(
            controller: _hargaCtrl,
            label: 'Harga Beli per ${_produk.satuanDasar}',
            prefix: 'Rp ',
          ),
          const SizedBox(height: 10),
          BentoButton(
            label: 'Tanggal ED: ${formatTanggalIndo(_tglEd)}',
            icon: Icons.event_outlined,
            backgroundColor: AppTokens.surface,
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _tglEd,
                firstDate: DateTime(2020),
                lastDate: DateTime(2040),
              );
              if (picked != null) setState(() => _tglEd = picked);
            },
          ),
          if (kurang12) ...<Widget>[
            const SizedBox(height: 8),
            const BentoNoteBox(
              title: 'Masa kedaluwarsa kurang dari 12 bulan',
              fill: AppTokens.butterSoft,
              icon: Icons.warning_amber_rounded,
              lines: <String>['Sesuai SOP-05, pastikan sudah disetujui Pemilik.'],
            ),
          ],
          if (_error != null) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(
                color: AppTokens.dangerText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _MutasiKeluarDialog extends ConsumerStatefulWidget {
  const _MutasiKeluarDialog({
    required this.summary,
    required this.batchItem,
    required this.actor,
  });

  final ProdukStokSummary summary;
  final BatchStokItem batchItem;
  final PenggunaRow actor;

  @override
  ConsumerState<_MutasiKeluarDialog> createState() =>
      _MutasiKeluarDialogState();
}

class _MutasiKeluarDialogState extends ConsumerState<_MutasiKeluarDialog> {
  JenisMutasiStok _jenis = JenisMutasiStok.musnah;
  late final _qtyCtrl =
      TextEditingController(text: '${widget.batchItem.saldoStrip}');
  final _alasanCtrl = TextEditingController();
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _qtyCtrl.dispose();
    _alasanCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(stokRepositoryProvider).catatMutasiKeluarBatch(
            outletId: ref.read(activeOutletIdProvider),
            actor: widget.actor,
            batchId: widget.batchItem.batch.id,
            jenis: _jenis,
            qtyStripKeluar: parseAngka(_qtyCtrl.text),
            alasan: _alasanCtrl.text,
          );
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (e) {
      setState(() {
        _busy = false;
        _error = pesanErrorRamah(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BentoDialogShell(
      title: 'Pemusnahan / Retur Batch',
      subtitle:
          '${widget.summary.produk.nama} · Batch ${widget.batchItem.batch.noBatch} · saldo ${widget.batchItem.saldoStrip}',
      icon: Icons.delete_sweep_outlined,
      iconFill: AppTokens.rose,
      actions: <Widget>[
        BentoButton(
          label: 'Batal',
          backgroundColor: AppTokens.surface,
          onTap: () => Navigator.of(context).pop(),
        ),
        BentoButton(
          label: _busy ? 'Menyimpan...' : 'Catat Pengurangan',
          backgroundColor: AppTokens.rose,
          onTap: _busy ? null : _save,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Wrap(
            spacing: 8,
            children: <Widget>[
              BentoPillChoice(
                label: 'Pemusnahan',
                isSelected: _jenis == JenisMutasiStok.musnah,
                onTap: () => setState(() => _jenis = JenisMutasiStok.musnah),
              ),
              BentoPillChoice(
                label: 'Retur ke PBF',
                isSelected: _jenis == JenisMutasiStok.returSupplier,
                onTap: () =>
                    setState(() => _jenis = JenisMutasiStok.returSupplier),
              ),
            ],
          ),
          const SizedBox(height: 10),
          BentoNumberField(
            controller: _qtyCtrl,
            label: 'Jumlah keluar (${widget.summary.produk.satuanDasar})',
          ),
          const SizedBox(height: 10),
          BentoTextField(
            controller: _alasanCtrl,
            label: 'Alasan',
            hint: 'Contoh: kedaluwarsa, kemasan rusak, retur ke PBF',
            maxLines: 2,
          ),
          if (_error != null) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: const TextStyle(
                color: AppTokens.dangerText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
