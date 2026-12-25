import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../data/kasir_repository.dart';
import '../providers/kasir_providers.dart';

enum _KasirView { pos, riwayat }

/// Halaman Minggu 4: Meja Kasir Penjualan Offline-First (FEFO otomatis, blokir
/// obat kedaluwarsa, wajib resep obat keras, kontrol diskon > 5% / ubah harga,
/// Tunai & QRIS, struk thermal 58mm, serta riwayat & pembatalan via pembalik).
class KasirScreen extends ConsumerStatefulWidget {
  const KasirScreen({super.key});

  @override
  ConsumerState<KasirScreen> createState() => _KasirScreenState();
}

class _KasirScreenState extends ConsumerState<KasirScreen> {
  _KasirView _view = _KasirView.pos;
  String _query = '';
  bool _onlySellable = false;
  bool _busyPay = false;
  final _diskonCtrl = TextEditingController(text: '0');
  final _dibayarCtrl = TextEditingController();
  final _pasienCtrl = TextEditingController();
  final _dokterCtrl = TextEditingController();

  @override
  void dispose() {
    _diskonCtrl.dispose();
    _dibayarCtrl.dispose();
    _pasienCtrl.dispose();
    _dokterCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final shiftAsync = ref.watch(activeShiftKasirProvider);

    return BentoPageScaffold(
      eyebrow: 'Halo, ${user?.nama ?? "Kasir"} · Mode Offline-First · Minggu 4',
      title: 'Meja Kasir & Struk Penjualan (FEFO)',
      actions: <Widget>[
        shiftAsync.when(
          loading: () => const SizedBox.shrink(),
          error: (_, _) => const SizedBox.shrink(),
          data: (shift) => shift != null
              ? BentoTag(
                  label:
                      'Shift Aktif · Modal ${RupiahUtils.format(shift.modalAwal)}',
                  fill: AppTokens.mint,
                  icon: Icons.point_of_sale_rounded,
                )
              : BentoButton(
                  label: 'Buka Shift (Modal Rp300.000)',
                  icon: Icons.lock_open_rounded,
                  backgroundColor: AppTokens.butter,
                  onTap: user == null ? null : () => _bukaShiftCepat(user),
                ),
        ),
      ],
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            BentoPillChoice(
              label: 'Meja Kasir (POS)',
              icon: Icons.shopping_cart_checkout_rounded,
              isSelected: _view == _KasirView.pos,
              onTap: () => setState(() => _view = _KasirView.pos),
            ),
            BentoPillChoice(
              label: 'Riwayat Struk & Pembatalan',
              icon: Icons.receipt_outlined,
              isSelected: _view == _KasirView.riwayat,
              onTap: () => setState(() => _view = _KasirView.riwayat),
            ),
          ],
        ),
        const SizedBox(height: 14),
        switch (_view) {
          _KasirView.pos => _buildPosView(shiftAsync.valueOrNull),
          _KasirView.riwayat => _buildRiwayatView(),
        },
      ],
    );
  }

  Future<void> _bukaShiftCepat(PenggunaRow actor) async {
    try {
      await ref.read(kasirRepositoryProvider).bukaShiftCepat(
            outletId: ref.read(activeOutletIdProvider),
            actor: actor,
          );
      if (mounted) {
        showBentoSnack(context, 'Shift kasir dibuka dengan modal Rp300.000.');
      }
    } on Object catch (e) {
      if (mounted) showBentoSnack(context, pesanErrorRamah(e), isError: true);
    }
  }

  Widget _buildPosView(ShiftRow? activeShift) {
    final katalogAsync = ref.watch(katalogKasirProvider);
    final cart = ref.watch(kasirCartProvider);
    final user = ref.watch(currentUserProvider);

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        if (activeShift == null)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: TactileCard(
              backgroundColor: AppTokens.butterSoft,
              padding: const EdgeInsets.all(14),
              child: Row(
                children: <Widget>[
                  const Icon(Icons.info_outline_rounded, color: AppTokens.amber),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Shift kasir belum dibuka. Ketuk Buka Shift agar penjualan tercatat per petugas jaga (SOP-01).',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  BentoButton(
                    label: 'Buka Shift',
                    compact: true,
                    onTap: user == null ? null : () => _bukaShiftCepat(user),
                  ),
                ],
              ),
            ),
          ),
        TextField(
          onChanged: (v) => setState(() => _query = v),
          decoration: const InputDecoration(
            hintText: 'Scan barcode atau ketik nama obat...',
            prefixIcon: Icon(Icons.qr_code_scanner_rounded),
            isDense: true,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: <Widget>[
            BentoPillChoice(
              label: 'Semua Obat',
              isSelected: !_onlySellable,
              onTap: () => setState(() => _onlySellable = false),
            ),
            BentoPillChoice(
              label: 'Tersedia Layak Jual',
              isSelected: _onlySellable,
              onTap: () => setState(() => _onlySellable = true),
            ),
          ],
        ),
        const SizedBox(height: 12),
        katalogAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(e.toString()),
          data: (items) {
            final q = _query.trim().toLowerCase();
            final filtered = items.where((i) {
              if (_onlySellable && !i.bisaDijual) return false;
              if (q.isEmpty) return true;
              return i.produk.nama.toLowerCase().contains(q) ||
                  (i.produk.barcode ?? '').toLowerCase().contains(q) ||
                  (i.produk.rak ?? '').toLowerCase().contains(q);
            }).toList();

            if (filtered.isEmpty) {
              return const BentoEmptyState(
                title: 'Obat tidak ditemukan',
                message: 'Periksa kata kunci atau tambah stok batch lebih dulu.',
              );
            }

            return Column(
              children: <Widget>[
                for (final item in filtered)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _KasirKatalogCard(
                      item: item,
                      onAddStrip: () => ref
                          .read(kasirCartProvider.notifier)
                          .addItem(
                            item.produk,
                            addStrip: 1,
                            maxLayakJual: item.stokLayakJualStrip,
                          ),
                      onAddBox: () => ref
                          .read(kasirCartProvider.notifier)
                          .addItem(
                            item.produk,
                            addStrip: item.produk.isiPerBox,
                            maxLayakJual: item.stokLayakJualStrip,
                          ),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );

    final katalogMap = {
      for (final k in katalogAsync.valueOrNull ?? const <KasirProdukItem>[])
        k.produk.id: k,
    };

    final right = TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          BentoPanelHeader(
            title: 'Keranjang & Pembayaran',
            subtitle: '${cart.lines.length} jenis obat dipilih',
            trailing: cart.lines.isEmpty
                ? null
                : BentoButton(
                    label: 'Kosongkan',
                    compact: true,
                    backgroundColor: AppTokens.roseSoft,
                    onTap: () {
                      ref.read(kasirCartProvider.notifier).clear();
                      _diskonCtrl.text = '0';
                      _dibayarCtrl.clear();
                      _pasienCtrl.clear();
                      _dokterCtrl.clear();
                    },
                  ),
          ),
          const SizedBox(height: 12),
          if (cart.lines.isEmpty)
            const BentoEmptyState(
              title: 'Keranjang kasir masih kosong',
              message:
                  'Ketuk obat di kiri atau scan barcode untuk menambahkan secara FEFO.',
              icon: Icons.shopping_basket_outlined,
            )
          else ...<Widget>[
            for (final line in cart.lines)
              _CartLineTile(
                line: line,
                katalogItem: katalogMap[line.produk.id],
                onChangedQty: (qty) => ref
                    .read(kasirCartProvider.notifier)
                    .setQty(
                      line.produk.id,
                      qty,
                      maxLayakJual:
                          katalogMap[line.produk.id]?.stokLayakJualStrip ?? 9999,
                    ),
                onOverrideHarga: () => _openUbahHargaDialog(line),
              ),
            if (cart.adaWajibResep) ...<Widget>[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTokens.roseSoft,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppTokens.ink, width: 1.4),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const Text(
                      'WAJIB RESEP DOKTER (SOP-03)',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.crimson,
                      ),
                    ),
                    const SizedBox(height: 8),
                    BentoTextField(
                      controller: _pasienCtrl,
                      label: 'Nama Pasien *',
                      hint: 'Contoh: Ibu Sari',
                    ),
                    const SizedBox(height: 8),
                    BentoTextField(
                      controller: _dokterCtrl,
                      label: 'Nama Dokter *',
                      hint: 'Contoh: dr. Hendra, Sp.PD',
                    ),
                  ],
                ),
              ),
            ],
            const Divider(height: 22),
            Row(
              children: <Widget>[
                Expanded(
                  child: BentoNumberField(
                    controller: _diskonCtrl,
                    label: 'Diskon (%)',
                    suffix: '%',
                    onChanged: (v) => ref
                        .read(kasirCartProvider.notifier)
                        .setDiskonPersen(parseAngka(v)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Metode Bayar',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          color: AppTokens.ink,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Wrap(
                        spacing: 6,
                        children: <Widget>[
                          for (final m in MetodePembayaran.values)
                            BentoPillChoice(
                              label: m.label,
                              isSelected: cart.metode == m,
                              onTap: () => ref
                                  .read(kasirCartProvider.notifier)
                                  .setMetode(m),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (cart.diskonPersen > AppConstants.defaultBatasDiskonPersen ||
                cart.adaUbahHarga) ...<Widget>[
              const SizedBox(height: 8),
              const BentoTag(
                label: 'Diskon > 5% / Ubah Harga: Perlu PIN atau Izin Pemilik',
                fill: AppTokens.butter,
                icon: Icons.verified_user_outlined,
              ),
            ],
            if (cart.metode == MetodePembayaran.tunai) ...<Widget>[
              const SizedBox(height: 10),
              BentoNumberField(
                controller: _dibayarCtrl,
                label: 'Uang Tunai Diterima (Rp)',
                prefix: 'Rp ',
                onChanged: (v) => ref
                    .read(kasirCartProvider.notifier)
                    .setDibayar(parseAngka(v)),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: <Widget>[
                  for (final nominal in <int>[
                    cart.total,
                    20000,
                    50000,
                    100000,
                  ])
                    BentoButton(
                      label: nominal == cart.total
                          ? 'Uang Pas'
                          : RupiahUtils.format(nominal),
                      compact: true,
                      backgroundColor: AppTokens.surface,
                      onTap: () {
                        _dibayarCtrl.text = '$nominal';
                        ref
                            .read(kasirCartProvider.notifier)
                            .setDibayar(nominal);
                      },
                    ),
                ],
              ),
            ],
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTokens.mintSoft,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: AppTokens.ink, width: 1.5),
              ),
              child: Column(
                children: <Widget>[
                  _TotalRow(
                    label: 'Subtotal',
                    value: RupiahUtils.format(cart.subtotal),
                  ),
                  if (cart.diskonRupiah > 0)
                    _TotalRow(
                      label: 'Diskon (${cart.diskonPersen}%)',
                      value: '-${RupiahUtils.format(cart.diskonRupiah)}',
                    ),
                  _TotalRow(
                    label: 'TOTAL BAYAR',
                    value: RupiahUtils.format(cart.total),
                    bold: true,
                  ),
                  if (cart.metode == MetodePembayaran.tunai)
                    _TotalRow(
                      label: 'Kembalian',
                      value: RupiahUtils.format(cart.kembalian),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            BentoButton(
              label: _busyPay ? 'Memproses...' : 'Bayar & Cetak Struk',
              icon: Icons.print_outlined,
              onTap: (_busyPay || activeShift == null)
                  ? null
                  : () => _handleCheckout(activeShift),
            ),
          ],
        ],
      ),
    );

    return BentoTwoColumn(left: left, right: right);
  }

  Future<void> _openUbahHargaDialog(KasirCartLine line) async {
    final ctrl = TextEditingController(text: '${line.hargaEfektif}');
    final baru = await showDialog<int?>(
      context: context,
      builder: (ctx) => BentoDialogShell(
        title: 'Ubah Harga Jual Saat Transaksi',
        subtitle:
            '${line.produk.nama} · Harga standar ${RupiahUtils.format(line.produk.hargaJual)}',
        icon: Icons.sell_outlined,
        iconFill: AppTokens.butter,
        actions: <Widget>[
          BentoButton(
            label: 'Kembalikan Standar',
            backgroundColor: AppTokens.surface,
            onTap: () => Navigator.of(ctx).pop(-1),
          ),
          BentoButton(
            label: 'Terapkan Harga',
            onTap: () => Navigator.of(ctx).pop(parseAngka(ctrl.text)),
          ),
        ],
        child: BentoNumberField(
          controller: ctrl,
          label: 'Harga Jual per ${line.produk.satuanDasar}',
          prefix: 'Rp ',
        ),
      ),
    );
    ctrl.dispose();
    if (baru == null) return;
    ref
        .read(kasirCartProvider.notifier)
        .setHargaOverride(line.produk.id, baru < 0 ? null : baru);
  }

  Future<void> _handleCheckout(ShiftRow shift) async {
    final actor = ref.read(currentUserProvider);
    final cart = ref.read(kasirCartProvider);
    if (actor == null || cart.lines.isEmpty) return;

    final perluIzin =
        (cart.diskonPersen > AppConstants.defaultBatasDiskonPersen ||
            cart.adaUbahHarga) &&
        actor.peran != PeranPengguna.pemilik.kode &&
        cart.approvedPersetujuanId == null;

    String? ownerPin;
    if (perluIzin) {
      final jalur = await showJalurPersetujuanDialog(
        context,
        judul: 'Persetujuan Diskon / Ubah Harga',
        keterangan:
            'Diskon di atas 5% atau perubahan harga jual membutuhkan izin Pemilik.',
      );
      if (jalur == null || !mounted) return;
      if (jalur == JalurPersetujuan.pinPemilik) {
        ownerPin = await showOwnerPinPrompt(context);
        if (ownerPin == null) return;
      } else {
        final jenis = cart.adaUbahHarga
            ? JenisPersetujuan.ubahHargaJual
            : JenisPersetujuan.diskonLebih;
        final req = await ref
            .read(kasirRepositoryProvider)
            .ajukanPersetujuanKasir(
              outletId: ref.read(activeOutletIdProvider),
              actor: actor,
              jenis: jenis,
              data: <String, dynamic>{
                'subtotal': cart.subtotal,
                'diskon_persen': cart.diskonPersen,
                'total': cart.total,
              },
              alasan: 'Permintaan kasir dari meja tablet',
            );
        ref.read(kasirCartProvider.notifier).setApprovedTicket(req.id);
        if (mounted) {
          showBentoSnack(
            context,
            'Permintaan dikirim ke HP Pemilik. Setelah disetujui, ketuk Bayar kembali.',
          );
        }
        return;
      }
    }

    setState(() => _busyPay = true);
    try {
      final dibayar = cart.metode == MetodePembayaran.qris
          ? cart.total
          : (cart.dibayarRupiah > 0 ? cart.dibayarRupiah : cart.total);
      final detail = await ref.read(kasirRepositoryProvider).prosesPenjualan(
            outletId: ref.read(activeOutletIdProvider),
            actor: actor,
            shiftId: shift.id,
            items: cart.lines
                .map(
                  (l) => KasirCartLineInput(
                    produkId: l.produk.id,
                    qtyStrip: l.qtyStrip,
                    hargaJualOverride: l.hargaJualOverride,
                  ),
                )
                .toList(),
            diskonPersen: cart.diskonPersen,
            metode: cart.metode,
            dibayarRupiah: dibayar,
            resep: cart.adaWajibResep
                ? ResepInput(
                    namaPasien: _pasienCtrl.text,
                    namaDokter: _dokterCtrl.text,
                  )
                : null,
            ownerPin: ownerPin,
            approvedPersetujuanId: cart.approvedPersetujuanId,
          );

      ref.read(kasirCartProvider.notifier).clear();
      _diskonCtrl.text = '0';
      _dibayarCtrl.clear();
      _pasienCtrl.clear();
      _dokterCtrl.clear();
      if (!mounted) return;
      await _openStrukDialog(detail);
    } on Object catch (e) {
      if (mounted) showBentoSnack(context, pesanErrorRamah(e), isError: true);
    } finally {
      if (mounted) setState(() => _busyPay = false);
    }
  }

  Future<void> _openStrukDialog(PenjualanStrukDetail detail) async {
    final outlet = ref.read(currentOutletProvider).valueOrNull;
    final text = StrukThermalFormatter.formatStruk58mmText(
      detail,
      namaApotek: outlet?.nama ?? AppConstants.defaultOutletName,
      alamatApotek: outlet?.alamat,
    );
    await showDialog<void>(
      context: context,
      builder: (ctx) => BentoDialogShell(
        title: 'Struk Penjualan 58mm (${detail.penjualan.noStruk})',
        subtitle: 'Siap cetak printer thermal Bluetooth atau kirim WhatsApp',
        icon: Icons.receipt_long_rounded,
        maxWidth: 420,
        actions: <Widget>[
          BentoButton(
            label: 'Salin Struk / WA',
            icon: Icons.copy_rounded,
            backgroundColor: AppTokens.sky,
            onTap: () async {
              await Clipboard.setData(ClipboardData(text: text));
              if (mounted) {
                showBentoSnack(context, 'Teks struk 58mm disalin.');
              }
            },
          ),
          BentoButton(
            label: 'Transaksi Baru',
            icon: Icons.check_rounded,
            onTap: () => Navigator.of(ctx).pop(),
          ),
        ],
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppTokens.paper,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppTokens.ink, width: 1.4),
          ),
          child: SelectableText(
            text,
            style: AppTokens.tabularStyle(
              const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTokens.ink,
                height: 1.35,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRiwayatView() {
    final listAsync = ref.watch(riwayatPenjualanProvider);
    final actor = ref.watch(currentUserProvider);

    return TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Riwayat Struk & Pembatalan Transaksi',
            subtitle:
                'Transaksi final tidak pernah dihapus; pembatalan membuat mutasi pembalik per batch.',
          ),
          const SizedBox(height: 12),
          listAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (list) {
              if (list.isEmpty) {
                return const BentoEmptyState(
                  title: 'Belum ada transaksi penjualan',
                  message: 'Struk yang selesai dibayar akan tampil di sini.',
                );
              }
              return Column(
                children: <Widget>[
                  for (final d in list)
                    Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: d.penjualan.status ==
                                StatusPenjualan.dibatalkan.kode
                            ? AppTokens.roseSoft
                            : AppTokens.paper,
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
                                  '${d.penjualan.noStruk} · ${RupiahUtils.format(d.penjualan.total)}',
                                  style: AppTokens.tabularStyle(
                                    const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                      color: AppTokens.ink,
                                    ),
                                  ),
                                ),
                                Text(
                                  '${formatTanggalIndo(d.penjualan.waktu, sertakanJam: true)} · ${MetodePembayaran.fromKode(d.penjualan.metode).label} · Kasir ${d.kasirNama}',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppTokens.inkMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Wrap(
                            spacing: 6,
                            children: <Widget>[
                              BentoButton(
                                label: 'Struk',
                                compact: true,
                                backgroundColor: AppTokens.surface,
                                onTap: () => _openStrukDialog(d),
                              ),
                              if (d.penjualan.status ==
                                  StatusPenjualan.selesai.kode)
                                BentoButton(
                                  label: 'Batalkan',
                                  compact: true,
                                  backgroundColor: AppTokens.roseSoft,
                                  textColor: AppTokens.crimson,
                                  onTap: actor == null
                                      ? null
                                      : () => _openBatalDialog(d, actor),
                                )
                              else
                                const BentoTag(
                                  label: 'DIBATALKAN',
                                  fill: AppTokens.rose,
                                ),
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
  }

  Future<void> _openBatalDialog(
    PenjualanStrukDetail d,
    PenggunaRow actor,
  ) async {
    final alasanCtrl = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => BentoDialogShell(
        title: 'Batalkan Transaksi ${d.penjualan.noStruk}',
        subtitle:
            'Stok akan dikembalikan ke batch asal melalui mutasi pembalik.',
        icon: Icons.undo_rounded,
        iconFill: AppTokens.rose,
        actions: <Widget>[
          BentoButton(
            label: 'Tutup',
            backgroundColor: AppTokens.surface,
            onTap: () => Navigator.of(ctx).pop(false),
          ),
          BentoButton(
            label: 'Lanjutkan Pembatalan',
            backgroundColor: AppTokens.rose,
            onTap: () => Navigator.of(ctx).pop(true),
          ),
        ],
        child: BentoTextField(
          controller: alasanCtrl,
          label: 'Alasan Pembatalan *',
          hint: 'Contoh: Pelanggan salah pilih dosis obat',
          maxLines: 2,
        ),
      ),
    );
    final alasan = alasanCtrl.text;
    alasanCtrl.dispose();
    if (ok != true || !mounted) return;

    String? ownerPin;
    if (actor.peran != PeranPengguna.pemilik.kode) {
      final jalur = await showJalurPersetujuanDialog(
        context,
        judul: 'Persetujuan Batal Transaksi',
        keterangan: 'Pembatalan struk penjualan wajib disetujui Pemilik.',
      );
      if (jalur == null || !mounted) return;
      if (jalur == JalurPersetujuan.pinPemilik) {
        ownerPin = await showOwnerPinPrompt(context);
        if (ownerPin == null) return;
      }
    }

    try {
      final langsung = await ref
          .read(kasirRepositoryProvider)
          .ajukanAtauEksekusiBatalPenjualan(
            outletId: ref.read(activeOutletIdProvider),
            actor: actor,
            penjualanId: d.penjualan.id,
            alasan: alasan,
            ownerPin: ownerPin,
          );
      if (mounted) {
        showBentoSnack(
          context,
          langsung
              ? 'Struk ${d.penjualan.noStruk} dibatalkan dan stok batch dikembalikan.'
              : 'Permintaan batal struk dikirim ke antrean persetujuan Pemilik.',
        );
      }
    } on Object catch (e) {
      if (mounted) showBentoSnack(context, pesanErrorRamah(e), isError: true);
    }
  }
}

class _KasirKatalogCard extends StatelessWidget {
  const _KasirKatalogCard({
    required this.item,
    required this.onAddStrip,
    required this.onAddBox,
  });

  final KasirProdukItem item;
  final VoidCallback onAddStrip;
  final VoidCallback onAddBox;

  @override
  Widget build(BuildContext context) {
    final p = item.produk;
    final golongan = GolonganObat.fromKode(p.golongan);
    final spec = GolonganVisualSpec.of(golongan);

    return TactileCard(
      compactShadow: true,
      backgroundColor: item.bisaDijual ? spec.cardTint : AppTokens.canvasSubtle,
      padding: const EdgeInsets.all(12),
      onTap: item.bisaDijual ? onAddStrip : null,
      child: Row(
        children: <Widget>[
          GolonganLeadingAvatar(golongan: golongan, size: 42),
          const SizedBox(width: 10),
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
                      p.nama,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    if (p.wajibResep) const WajibResepBadge(compact: true),
                  ],
                ),
                const SizedBox(height: 3),
                if (item.bisaDijual)
                  Text(
                    'Stok ${item.stokLayakJualStrip} ${p.satuanDasar} · FEFO Batch ${item.nearestSellableNoBatch} (ED ${formatTanggalIndo(item.nearestSellableEd!)})',
                    style: AppTokens.tabularStyle(
                      const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.teal,
                      ),
                    ),
                  )
                else if (item.hanyaStokKedaluwarsa)
                  Text(
                    'DIBLOKIR: ${item.stokKedaluwarsaDiblokirStrip} ${p.satuanDasar} sudah kedaluwarsa',
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: AppTokens.crimson,
                    ),
                  )
                else
                  const Text(
                    'Stok habis (0)',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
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
                RupiahUtils.format(p.hargaJual),
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              if (item.bisaDijual)
                Wrap(
                  spacing: 6,
                  children: <Widget>[
                    BentoButton(
                      label: '+1 ${p.satuanDasar}',
                      compact: true,
                      onTap: onAddStrip,
                    ),
                    if (p.isiPerBox > 1)
                      BentoButton(
                        label: '+1 Box',
                        compact: true,
                        backgroundColor: AppTokens.surface,
                        onTap: onAddBox,
                      ),
                  ],
                )
              else
                EdStatusBadge(
                  status: item.hanyaStokKedaluwarsa
                      ? EdStatus.kedaluwarsa
                      : EdStatus.kritis3Bulan,
                  customLabel: item.hanyaStokKedaluwarsa
                      ? 'ED DIBLOKIR'
                      : 'HABIS',
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({
    required this.line,
    required this.katalogItem,
    required this.onChangedQty,
    required this.onOverrideHarga,
  });

  final KasirCartLine line;
  final KasirProdukItem? katalogItem;
  final ValueChanged<int> onChangedQty;
  final VoidCallback onOverrideHarga;

  @override
  Widget build(BuildContext context) {
    final alloc = katalogItem != null
        ? FefoAllocator.allocate(
            candidates: katalogItem!.candidates,
            qtyStripDibutuhkan: line.qtyStrip,
            referenceDate: DateTime.now(),
          )
        : null;

    return Container(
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
                  line.produk.nama,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
              Text(
                RupiahUtils.format(line.subtotal),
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
          if (alloc != null && alloc.slices.isNotEmpty)
            Text(
              'FEFO: ${alloc.slices.map((s) => "${s.noBatch} (${s.qtyStrip})").join(" + ")}',
              style: AppTokens.tabularStyle(
                const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppTokens.teal,
                ),
              ),
            ),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              BentoButton(
                label: '${RupiahUtils.format(line.hargaEfektif)} / ${line.produk.satuanDasar}',
                compact: true,
                backgroundColor: line.hargaJualOverride != null
                    ? AppTokens.butter
                    : AppTokens.surface,
                onTap: onOverrideHarga,
              ),
              const Spacer(),
              IconButton(
                onPressed: () => onChangedQty(line.qtyStrip - 1),
                icon: const Icon(Icons.remove_circle_outline, size: 20),
              ),
              Text(
                '${line.qtyStrip}',
                style: AppTokens.tabularStyle(
                  const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
                ),
              ),
              IconButton(
                onPressed: () => onChangedQty(line.qtyStrip + 1),
                icon: const Icon(Icons.add_circle_outline, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(
            label,
            style: TextStyle(
              fontSize: bold ? 14 : 12.5,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
              color: AppTokens.ink,
            ),
          ),
          Text(
            value,
            style: AppTokens.tabularStyle(
              TextStyle(
                fontSize: bold ? 16 : 13,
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
