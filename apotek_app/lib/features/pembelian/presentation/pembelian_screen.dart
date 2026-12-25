import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/bento_kit.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../../produk/providers/produk_providers.dart';
import '../../produk/providers/supplier_providers.dart';
import '../data/pembelian_repository.dart';
import '../providers/pembelian_providers.dart';

enum _BeliView { saranPo, penerimaan, hutang }

/// Halaman Minggu 3: Saran Belanja Otomatis, PO + Kirim WhatsApp PBF,
/// Penerimaan Faktur Barang, dan Daftar Hutang Jatuh Tempo.
class PembelianScreen extends ConsumerStatefulWidget {
  const PembelianScreen({super.key});

  @override
  ConsumerState<PembelianScreen> createState() => _PembelianScreenState();
}

class _PembelianScreenState extends ConsumerState<PembelianScreen> {
  _BeliView _view = _BeliView.saranPo;
  final Map<String, int> _qtyBoxOverrides = <String, int>{};
  final Set<String> _unselectedProdukIds = <String>{};
  String? _selectedSupplierId;
  bool _busyPo = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final suppliers =
        ref.watch(allActiveSuppliersProvider).valueOrNull ?? const <SupplierRow>[];
    final produks =
        ref.watch(allActiveProduksProvider).valueOrNull ?? const <ProdukRow>[];
    final hutangAlert = ref.watch(dueSoonHutangCountProvider);

    return BentoPageScaffold(
      eyebrow: 'Halo, ${user?.nama ?? "Petugas"} · Minggu 3',
      title: 'Pembelian PBF, Penerimaan & Hutang',
      actions: <Widget>[
        BentoButton(
          label: '+ Catat Faktur Penerimaan',
          icon: Icons.local_shipping_outlined,
          onTap: (suppliers.isEmpty || produks.isEmpty)
              ? null
              : () => _openPenerimaanDialog(
                    suppliers: suppliers,
                    produks: produks,
                  ),
        ),
      ],
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            BentoPillChoice(
              label: 'Saran Belanja & PO',
              icon: Icons.shopping_bag_outlined,
              isSelected: _view == _BeliView.saranPo,
              onTap: () => setState(() => _view = _BeliView.saranPo),
            ),
            BentoPillChoice(
              label: 'Penerimaan Faktur',
              icon: Icons.inventory_outlined,
              isSelected: _view == _BeliView.penerimaan,
              onTap: () => setState(() => _view = _BeliView.penerimaan),
            ),
            BentoPillChoice(
              label: 'Hutang PBF',
              icon: Icons.account_balance_wallet_outlined,
              badgeCount: hutangAlert,
              isSelected: _view == _BeliView.hutang,
              onTap: () => setState(() => _view = _BeliView.hutang),
            ),
          ],
        ),
        const SizedBox(height: 14),
        switch (_view) {
          _BeliView.saranPo => _buildSaranDanPoView(suppliers, produks),
          _BeliView.penerimaan => _buildPenerimaanView(suppliers, produks),
          _BeliView.hutang => _buildHutangView(),
        },
      ],
    );
  }

  Widget _buildSaranDanPoView(
    List<SupplierRow> suppliers,
    List<ProdukRow> produks,
  ) {
    final saranAsync = ref.watch(saranBelanjaProvider);
    final posAsync = ref.watch(purchaseOrdersProvider);
    final outlet = ref.watch(currentOutletProvider).valueOrNull;
    final user = ref.watch(currentUserProvider);
    final isPemilik = user?.peran == PeranPengguna.pemilik.kode;

    if (_selectedSupplierId == null && suppliers.isNotEmpty) {
      _selectedSupplierId = suppliers.first.id;
    }

    final left = TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Saran Belanja Otomatis (SOP-04)',
            subtitle:
                'Obat dengan stok di bawah minimum, dihitung dari batas minimum dan rata-rata jual 30 hari.',
          ),
          const SizedBox(height: 12),
          if (suppliers.isNotEmpty)
            DropdownButtonFormField<String>(
              initialValue: _selectedSupplierId,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Pilih Mitra PBF Tujuan PO',
                isDense: true,
              ),
              items: <DropdownMenuItem<String>>[
                for (final s in suppliers)
                  DropdownMenuItem<String>(
                    value: s.id,
                    child: Text(
                      '${s.nama} (${s.terminHari == 0 ? "Tunai" : "Tempo ${s.terminHari} hr"})',
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (v) => setState(() => _selectedSupplierId = v),
            ),
          const SizedBox(height: 12),
          saranAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (items) {
              if (items.isEmpty) {
                return const BentoEmptyState(
                  title: 'Seluruh stok obat di atas batas minimum',
                  message:
                      'Belum ada obat yang perlu dipesan ke PBF saat ini.',
                  icon: Icons.check_circle_outline_rounded,
                );
              }
              var estimasi = 0;
              var selectedCount = 0;
              for (final item in items) {
                if (_unselectedProdukIds.contains(item.produk.id)) continue;
                selectedCount++;
                final box =
                    _qtyBoxOverrides[item.produk.id] ?? item.calc.usulanBox;
                estimasi +=
                    box * item.produk.isiPerBox * item.produk.hargaBeliTerakhir;
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (final s in items)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: _unselectedProdukIds.contains(s.produk.id)
                            ? AppTokens.canvasSubtle
                            : AppTokens.butterSoft,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppTokens.ink, width: 1.3),
                      ),
                      child: Row(
                        children: <Widget>[
                          Checkbox(
                            value: !_unselectedProdukIds.contains(s.produk.id),
                            onChanged: (checked) {
                              setState(() {
                                if (checked ?? false) {
                                  _unselectedProdukIds.remove(s.produk.id);
                                } else {
                                  _unselectedProdukIds.add(s.produk.id);
                                }
                              });
                            },
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  s.produk.nama,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: AppTokens.ink,
                                  ),
                                ),
                                Text(
                                  'Stok ${s.calc.stokLayakJualStrip} / Min ${s.calc.stokMinimumStrip} ${s.produk.satuanDasar} · Jual 30hr: ${s.calc.terjual30HariStrip}',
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
                          IconButton(
                            onPressed: () {
                              final cur = _qtyBoxOverrides[s.produk.id] ??
                                  s.calc.usulanBox;
                              if (cur > 1) {
                                setState(
                                  () => _qtyBoxOverrides[s.produk.id] = cur - 1,
                                );
                              }
                            },
                            icon: const Icon(Icons.remove_circle_outline, size: 20),
                          ),
                          Text(
                            '${_qtyBoxOverrides[s.produk.id] ?? s.calc.usulanBox} box',
                            style: AppTokens.tabularStyle(
                              const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                                color: AppTokens.ink,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              final cur = _qtyBoxOverrides[s.produk.id] ??
                                  s.calc.usulanBox;
                              setState(
                                () => _qtyBoxOverrides[s.produk.id] = cur + 1,
                              );
                            },
                            icon: const Icon(Icons.add_circle_outline, size: 20),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 8),
                  BentoStatTile(
                    label: 'Perkiraan Nilai PO ($selectedCount obat terpilih)',
                    valueText: RupiahUtils.format(estimasi),
                    fillColor: AppTokens.mintSoft,
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: BentoButton(
                      label: _busyPo
                          ? 'Membuat PO...'
                          : 'Buat Surat Pesanan (PO)',
                      icon: Icons.send_outlined,
                      onTap: (_busyPo ||
                              selectedCount == 0 ||
                              _selectedSupplierId == null)
                          ? null
                          : () => _submitPo(items),
                    ),
                  ),
                ],
              );
            },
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
            title: 'Daftar Surat Pesanan (PO)',
            subtitle: 'Kirim ke WhatsApp PBF setelah disetujui Pemilik',
          ),
          const SizedBox(height: 10),
          posAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (pos) {
              if (pos.isEmpty) {
                return const BentoEmptyState(
                  title: 'Belum ada PO',
                  message: 'Buat PO dari panel Saran Belanja di samping.',
                );
              }
              return Column(
                children: <Widget>[
                  for (final po in pos)
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppTokens.paper,
                        borderRadius: BorderRadius.circular(13),
                        border: Border.all(color: AppTokens.ink, width: 1.4),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  '${po.po.noPo} · ${po.supplierNama}',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w800,
                                    color: AppTokens.ink,
                                  ),
                                ),
                              ),
                              _PoStatusTag(status: po.po.status),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${po.items.length} jenis obat · Perkiraan ${RupiahUtils.format(po.estimasiTotalRupiah)}',
                            style: AppTokens.tabularStyle(
                              const TextStyle(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: <Widget>[
                              if (isPemilik &&
                                  po.po.status ==
                                      StatusPurchaseOrder
                                          .menungguPersetujuan
                                          .kode)
                                BentoButton(
                                  label: 'Setujui PO',
                                  compact: true,
                                  onTap: () async {
                                    if (user == null) return;
                                    await ref
                                        .read(pembelianRepositoryProvider)
                                        .putuskanPurchaseOrder(
                                          outletId:
                                              ref.read(activeOutletIdProvider),
                                          ownerActor: user,
                                          poId: po.po.id,
                                          setujui: true,
                                        );
                                    if (mounted) {
                                      showBentoSnack(
                                        context,
                                        'PO ${po.po.noPo} disetujui.',
                                      );
                                    }
                                  },
                                ),
                              if (po.po.status !=
                                      StatusPurchaseOrder
                                          .menungguPersetujuan
                                          .kode &&
                                  po.po.status !=
                                      StatusPurchaseOrder.ditolak.kode) ...<Widget>[
                                BentoButton(
                                  label: 'Pesan WhatsApp',
                                  icon: Icons.chat_outlined,
                                  compact: true,
                                  backgroundColor: AppTokens.sky,
                                  onTap: () => _openWaDialog(
                                    po,
                                    namaApotek: outlet?.nama ??
                                        AppConstants.defaultOutletName,
                                    alamatApotek: outlet?.alamat,
                                  ),
                                ),
                                if (po.po.status !=
                                    StatusPurchaseOrder.selesai.kode)
                                  BentoButton(
                                    label: 'Terima Barang',
                                    compact: true,
                                    backgroundColor: AppTokens.surface,
                                    onTap: () => _openPenerimaanDialog(
                                      suppliers: suppliers,
                                      produks: produks,
                                      fromPo: po,
                                    ),
                                  ),
                              ],
                            ],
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

  Future<void> _submitPo(List<SaranBelanjaItem> items) async {
    final actor = ref.read(currentUserProvider);
    final supplierId = _selectedSupplierId;
    if (actor == null || supplierId == null) return;

    final drafts = <PoDraftItemInput>[];
    for (final s in items) {
      if (_unselectedProdukIds.contains(s.produk.id)) continue;
      drafts.add(
        PoDraftItemInput(
          produkId: s.produk.id,
          qtyBox: _qtyBoxOverrides[s.produk.id] ?? s.calc.usulanBox,
          hargaPerkiraanSatuan: s.produk.hargaBeliTerakhir,
        ),
      );
    }
    if (drafts.isEmpty) return;

    String? ownerPin;
    if (actor.peran != PeranPengguna.pemilik.kode) {
      final jalur = await showJalurPersetujuanDialog(
        context,
        judul: 'Persetujuan Surat Pesanan (PO)',
        keterangan:
            'Pemesanan ke PBF wajib disetujui Pemilik sebelum dikirim via WhatsApp.',
      );
      if (jalur == null || !mounted) return;
      if (jalur == JalurPersetujuan.pinPemilik) {
        ownerPin = await showOwnerPinPrompt(context);
        if (ownerPin == null) return;
      }
    }

    setState(() => _busyPo = true);
    try {
      final po = await ref.read(pembelianRepositoryProvider).buatPurchaseOrder(
            outletId: ref.read(activeOutletIdProvider),
            actor: actor,
            supplierId: supplierId,
            items: drafts,
            ownerPin: ownerPin,
          );
      if (!mounted) return;
      showBentoSnack(
        context,
        po.status == StatusPurchaseOrder.disetujui.kode
            ? 'PO ${po.noPo} dibuat dan siap dikirim ke WhatsApp PBF.'
            : 'PO ${po.noPo} dikirim ke antrean persetujuan Pemilik.',
      );
    } on Object catch (e) {
      if (mounted) showBentoSnack(context, pesanErrorRamah(e), isError: true);
    } finally {
      if (mounted) setState(() => _busyPo = false);
    }
  }

  Future<void> _openWaDialog(
    PurchaseOrderDetail po, {
    required String namaApotek,
    String? alamatApotek,
  }) async {
    final text = ref.read(pembelianRepositoryProvider).formatPesanWhatsAppPo(
          po,
          namaApotek: namaApotek,
          alamatApotek: alamatApotek,
        );
    final actor = ref.read(currentUserProvider);
    await showDialog<void>(
      context: context,
      builder: (ctx) => BentoDialogShell(
        title: 'Pesan WhatsApp ke PBF',
        subtitle:
            '${po.supplierNama} · WA: ${po.supplierNoWa ?? "Belum diisi"}',
        icon: Icons.chat_outlined,
        iconFill: AppTokens.mint,
        actions: <Widget>[
          BentoButton(
            label: 'Tutup',
            backgroundColor: AppTokens.surface,
            onTap: () => Navigator.of(ctx).pop(),
          ),
          BentoButton(
            label: 'Salin & Tandai Terkirim',
            icon: Icons.copy_rounded,
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: text));
              if (actor != null) {
                await ref.read(pembelianRepositoryProvider).tandaiPoDikirimWa(
                      outletId: ref.read(activeOutletIdProvider),
                      actor: actor,
                      poId: po.po.id,
                    );
              }
              if (ctx.mounted) Navigator.of(ctx).pop();
              if (mounted) {
                showBentoSnack(
                  context,
                  'Pesan PO disalin ke papan klip dan ditandai terkirim.',
                );
              }
            },
          ),
        ],
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTokens.mintSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTokens.ink, width: 1.3),
          ),
          child: SelectableText(
            text,
            style: AppTokens.tabularStyle(
              const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: AppTokens.ink,
                height: 1.4,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPenerimaanView(
    List<SupplierRow> suppliers,
    List<ProdukRow> produks,
  ) {
    final listAsync = ref.watch(penerimaansProvider);
    return TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Riwayat Penerimaan Faktur PBF (SOP-05)',
            subtitle:
                'Setiap item masuk ke batch baru, menambah kartu stok, dan memantau kenaikan harga beli.',
          ),
          const SizedBox(height: 12),
          listAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (list) {
              if (list.isEmpty) {
                return const BentoEmptyState(
                  title: 'Belum ada faktur penerimaan',
                  message:
                      'Ketuk + Catat Faktur Penerimaan saat barang PBF tiba.',
                );
              }
              return Column(
                children: <Widget>[
                  for (final r in list)
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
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
                                  'Faktur ${r.penerimaan.noFaktur} · ${r.supplierNama}',
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppTokens.ink,
                                  ),
                                ),
                              ),
                              BentoTag(
                                label: JenisBayarPenerimaan.fromKode(
                                  r.penerimaan.jenisBayar,
                                ).label,
                                fill: r.penerimaan.jenisBayar == 'tempo'
                                    ? AppTokens.butter
                                    : AppTokens.mint,
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${formatTanggalIndo(r.penerimaan.tglFaktur)} · ${r.items.length} batch · Total ${RupiahUtils.format(r.penerimaan.totalRupiah)}',
                            style: AppTokens.tabularStyle(
                              const TextStyle(
                                fontSize: 11.5,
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
  }

  Widget _buildHutangView() {
    final hutangAsync = ref.watch(hutangsProvider);
    final actor = ref.watch(currentUserProvider);

    return hutangAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text(e.toString()),
      data: (list) {
        final belumLunas = list.where((h) => !h.isLunas).toList();
        final totalAktif =
            belumLunas.fold<int>(0, (s, e) => s + e.hutang.total);
        final jatuhTempoDekat =
            belumLunas.where((h) => h.isJatuhTempoDekat).length;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(
                  child: BentoStatTile(
                    label: 'Total Hutang Belum Lunas',
                    valueText: RupiahUtils.format(totalAktif),
                    fillColor: AppTokens.butterSoft,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: BentoStatTile(
                    label: 'Jatuh Tempo <= 7 Hari',
                    valueText: '$jatuhTempoDekat faktur',
                    fillColor: jatuhTempoDekat > 0
                        ? AppTokens.roseSoft
                        : AppTokens.mintSoft,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (list.isEmpty)
              const BentoEmptyState(
                title: 'Belum ada hutang faktur PBF',
                message:
                    'Faktur penerimaan bertempo akan otomatis tercatat di sini.',
              )
            else
              for (final h in list)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TactileCard(
                    compactShadow: true,
                    backgroundColor: h.isLunas
                        ? AppTokens.mintSoft
                        : (h.isJatuhTempoDekat
                              ? AppTokens.roseSoft
                              : AppTokens.surface),
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Text(
                                '${h.supplierNama} · Faktur ${h.noFaktur}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                h.isLunas
                                    ? 'LUNAS · ${formatTanggalIndo(h.hutang.tglLunas ?? h.hutang.updatedAt)}'
                                    : 'Jatuh tempo ${formatTanggalIndo(h.hutang.jatuhTempo)} (${h.sisaHariJatuhTempo < 0 ? "terlambat ${h.sisaHariJatuhTempo.abs()} hari" : "${h.sisaHariJatuhTempo} hari lagi"})',
                                style: AppTokens.tabularStyle(
                                  TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: h.isTerlambat
                                        ? AppTokens.crimson
                                        : AppTokens.inkMuted,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: <Widget>[
                            Text(
                              RupiahUtils.format(h.hutang.total),
                              style: AppTokens.tabularStyle(
                                const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            if (h.isLunas)
                              const BentoTag(
                                label: 'LUNAS',
                                fill: AppTokens.mint,
                              )
                            else
                              BentoButton(
                                label: 'Bayar Lunas',
                                compact: true,
                                onTap: actor == null
                                    ? null
                                    : () => _openLunasiDialog(h, actor),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
          ],
        );
      },
    );
  }

  Future<void> _openLunasiDialog(HutangDetail h, PenggunaRow actor) async {
    var sumber = SumberKas.rekening;
    final catatanCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => BentoDialogShell(
          title: 'Pelunasan Hutang PBF',
          subtitle:
              '${h.supplierNama} · Faktur ${h.noFaktur} · ${RupiahUtils.format(h.hutang.total)}',
          icon: Icons.payments_outlined,
          actions: <Widget>[
            BentoButton(
              label: 'Batal',
              backgroundColor: AppTokens.surface,
              onTap: () => Navigator.of(ctx).pop(),
            ),
            BentoButton(
              label: 'Tandai Lunas & Catat Pengeluaran',
              icon: Icons.check_rounded,
              onTap: () async {
                await ref.read(pembelianRepositoryProvider).lunasiHutang(
                      outletId: ref.read(activeOutletIdProvider),
                      actor: actor,
                      hutangId: h.hutang.id,
                      sumberDana: sumber,
                      catatan: catatanCtrl.text,
                    );
                if (ctx.mounted) Navigator.of(ctx).pop(true);
              },
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: 8,
                children: <Widget>[
                  for (final s in SumberKas.values)
                    BentoPillChoice(
                      label: s.label,
                      isSelected: sumber == s,
                      onTap: () => setModal(() => sumber = s),
                    ),
                ],
              ),
              const SizedBox(height: 10),
              BentoTextField(
                controller: catatanCtrl,
                label: 'Nomor Referensi Transfer / Catatan',
                hint: 'Contoh: Transfer BCA 25/12',
              ),
            ],
          ),
        ),
      ),
    );
    catatanCtrl.dispose();
    if (ok == true && mounted) {
      showBentoSnack(
        context,
        'Hutang faktur ${h.noFaktur} lunas dan pengeluaran sudah tercatat.',
      );
    }
  }

  Future<void> _openPenerimaanDialog({
    required List<SupplierRow> suppliers,
    required List<ProdukRow> produks,
    PurchaseOrderDetail? fromPo,
  }) async {
    final actor = ref.read(currentUserProvider);
    if (actor == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => _PenerimaanFakturDialog(
        suppliers: suppliers,
        produks: produks,
        actor: actor,
        fromPo: fromPo,
      ),
    );
    if (ok == true && mounted) {
      showBentoSnack(
        context,
        'Faktur penerimaan berhasil disimpan dan stok batch bertambah.',
      );
    }
  }
}

class _PoStatusTag extends StatelessWidget {
  const _PoStatusTag({required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final s = StatusPurchaseOrder.fromKode(status);
    final fill = switch (s) {
      StatusPurchaseOrder.menungguPersetujuan => AppTokens.butter,
      StatusPurchaseOrder.disetujui => AppTokens.mint,
      StatusPurchaseOrder.dikirimWa => AppTokens.sky,
      StatusPurchaseOrder.selesai => AppTokens.canvasSubtle,
      StatusPurchaseOrder.ditolak => AppTokens.rose,
    };
    return BentoTag(label: s.label, fill: fill);
  }
}

class _PenerimaanFakturDialog extends ConsumerStatefulWidget {
  const _PenerimaanFakturDialog({
    required this.suppliers,
    required this.produks,
    required this.actor,
    this.fromPo,
  });

  final List<SupplierRow> suppliers;
  final List<ProdukRow> produks;
  final PenggunaRow actor;
  final PurchaseOrderDetail? fromPo;

  @override
  ConsumerState<_PenerimaanFakturDialog> createState() =>
      _PenerimaanFakturDialogState();
}

class _PenerimaanFakturDialogState
    extends ConsumerState<_PenerimaanFakturDialog> {
  late String _supplierId =
      widget.fromPo?.po.supplierId ?? widget.suppliers.first.id;
  late ProdukRow _produk = widget.fromPo != null && widget.fromPo!.items.isNotEmpty
      ? widget.produks.firstWhere(
          (p) => p.id == widget.fromPo!.items.first.item.produkId,
          orElse: () => widget.produks.first,
        )
      : widget.produks.first;
  final _fakturCtrl = TextEditingController();
  final _batchCtrl = TextEditingController();
  late final _boxCtrl = TextEditingController(
    text: widget.fromPo != null && widget.fromPo!.items.isNotEmpty
        ? '${widget.fromPo!.items.first.item.qtyBox}'
        : '2',
  );
  late final _hargaCtrl =
      TextEditingController(text: '${_produk.hargaBeliTerakhir}');
  JenisBayarPenerimaan _jenisBayar = JenisBayarPenerimaan.tempo;
  DateTime _tglEd = DateTime.now().add(const Duration(days: 540));
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _fakturCtrl.dispose();
    _batchCtrl.dispose();
    _boxCtrl.dispose();
    _hargaCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(pembelianRepositoryProvider).catatPenerimaanBarang(
            outletId: ref.read(activeOutletIdProvider),
            actor: widget.actor,
            supplierId: _supplierId,
            poId: widget.fromPo?.po.id,
            noFaktur: _fakturCtrl.text,
            jenisBayar: _jenisBayar,
            items: <PenerimaanItemInput>[
              PenerimaanItemInput(
                produkId: _produk.id,
                noBatch: _batchCtrl.text,
                tglEd: _tglEd,
                qtyBox: parseAngka(_boxCtrl.text),
                hargaBeliPerSatuan: parseAngka(_hargaCtrl.text),
              ),
            ],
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
    final hargaBaru = parseAngka(_hargaCtrl.text);
    final naikHarga = _produk.hargaBeliTerakhir > 0 &&
        hargaBaru > _produk.hargaBeliTerakhir;

    return BentoDialogShell(
      title: 'Catat Faktur Penerimaan PBF',
      subtitle: widget.fromPo != null
          ? 'Mencocokkan dengan ${widget.fromPo!.po.noPo} (SOP-05)'
          : 'Periksa fisik, nomor batch, dan tanggal kedaluwarsa (SOP-05)',
      icon: Icons.local_shipping_outlined,
      actions: <Widget>[
        BentoButton(
          label: 'Batal',
          backgroundColor: AppTokens.surface,
          onTap: () => Navigator.of(context).pop(),
        ),
        BentoButton(
          label: _busy ? 'Menyimpan...' : 'Simpan Penerimaan',
          icon: Icons.check_rounded,
          onTap: _busy ? null : _save,
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          DropdownButtonFormField<String>(
            initialValue: _supplierId,
            isExpanded: true,
            decoration:
                const InputDecoration(labelText: 'Supplier / PBF', isDense: true),
            items: <DropdownMenuItem<String>>[
              for (final s in widget.suppliers)
                DropdownMenuItem<String>(value: s.id, child: Text(s.nama)),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _supplierId = v);
            },
          ),
          const SizedBox(height: 10),
          BentoTextField(
            controller: _fakturCtrl,
            label: 'Nomor Faktur PBF',
            hint: 'Contoh: FK-BSP-2026-0891',
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: <Widget>[
              for (final j in JenisBayarPenerimaan.values)
                BentoPillChoice(
                  label: j.label,
                  isSelected: _jenisBayar == j,
                  onTap: () => setState(() => _jenisBayar = j),
                ),
            ],
          ),
          const Divider(height: 20),
          DropdownButtonFormField<String>(
            initialValue: _produk.id,
            isExpanded: true,
            decoration:
                const InputDecoration(labelText: 'Obat Diterima', isDense: true),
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
          Row(
            children: <Widget>[
              Expanded(
                child: BentoTextField(
                  controller: _batchCtrl,
                  label: 'Nomor Batch',
                  hint: 'BX2612A',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: BentoNumberField(
                  controller: _boxCtrl,
                  label: 'Jumlah Box (x${_produk.isiPerBox})',
                  suffix: 'box',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          BentoNumberField(
            controller: _hargaCtrl,
            label: 'Harga Beli per ${_produk.satuanDasar}',
            prefix: 'Rp ',
            onChanged: (_) => setState(() {}),
          ),
          if (naikHarga) ...<Widget>[
            const SizedBox(height: 6),
            Text(
              'Harga beli naik dari ${RupiahUtils.format(_produk.hargaBeliTerakhir)} -> otomatis ditandai CEK HARGA JUAL.',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w800,
                color: AppTokens.amber,
              ),
            ),
          ],
          const SizedBox(height: 10),
          BentoButton(
            label: 'Tanggal Kedaluwarsa: ${formatTanggalIndo(_tglEd)}',
            icon: Icons.event_outlined,
            backgroundColor: AppTokens.surface,
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _tglEd,
                firstDate: DateTime.now(),
                lastDate: DateTime(2040),
              );
              if (picked != null) setState(() => _tglEd = picked);
            },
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
