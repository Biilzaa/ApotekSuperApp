import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/bento_kit.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/fefo_calculator.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/kas_repository.dart';
import '../providers/kas_providers.dart';

enum _KasView { shift, pengeluaran }

/// Halaman Minggu 5: Buka & Tutup Shift Kasir (`SOP-01`), Serah Terima Shift,
/// Pengeluaran Kas Operasional, dan Pencatatan Prive Pemilik (`SOP-06`).
class KasScreen extends ConsumerStatefulWidget {
  const KasScreen({super.key});

  @override
  ConsumerState<KasScreen> createState() => _KasScreenState();
}

class _KasScreenState extends ConsumerState<KasScreen> {
  _KasView _view = _KasView.shift;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final shiftsAsync = ref.watch(shiftsSummaryProvider);
    final activeShift = shiftsAsync.valueOrNull
        ?.where((s) => s.isBuka)
        .firstOrNull;

    return BentoPageScaffold(
      eyebrow: 'Halo, ${user?.nama ?? "Petugas"} · Minggu 5',
      title: 'Kas Shift, Pengeluaran & Prive Pemilik',
      actions: <Widget>[
        BentoButton(
          label: '+ Catat Uang Keluar / Prive',
          icon: Icons.payments_outlined,
          backgroundColor: AppTokens.butter,
          onTap: user == null
              ? null
              : () => _openPengeluaranDialog(user, activeShift?.shift.id),
        ),
        if (activeShift == null)
          BentoButton(
            label: 'Buka Shift Baru',
            icon: Icons.lock_open_rounded,
            onTap: user == null ? null : () => _openBukaShiftDialog(user),
          ),
      ],
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            BentoPillChoice(
              label: 'Shift & Rekonsiliasi Laci',
              icon: Icons.point_of_sale_rounded,
              isSelected: _view == _KasView.shift,
              onTap: () => setState(() => _view = _KasView.shift),
            ),
            BentoPillChoice(
              label: 'Pengeluaran & Prive (SOP-06)',
              icon: Icons.account_balance_wallet_outlined,
              isSelected: _view == _KasView.pengeluaran,
              onTap: () => setState(() => _view = _KasView.pengeluaran),
            ),
          ],
        ),
        const SizedBox(height: 14),
        switch (_view) {
          _KasView.shift => _buildShiftView(shiftsAsync),
          _KasView.pengeluaran => _buildPengeluaranView(),
        },
      ],
    );
  }

  Widget _buildShiftView(AsyncValue<List<ShiftSummaryDetail>> shiftsAsync) {
    final user = ref.watch(currentUserProvider);
    final activeUsers =
        ref.watch(activeUsersProvider).valueOrNull ?? const <PenggunaRow>[];

    return shiftsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text(e.toString()),
      data: (shifts) {
        final active = shifts.where((s) => s.isBuka).firstOrNull;
        final history = shifts.where((s) => !s.isBuka).toList();

        final left = active == null
            ? TactileCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    const BentoEmptyState(
                      title: 'Tidak ada shift kasir yang sedang buka',
                      message:
                          'Hitung uang tunai di laci lalu ketuk Buka Shift Baru (modal standar Rp300.000).',
                      icon: Icons.lock_clock_outlined,
                    ),
                    const SizedBox(height: 12),
                    if (user != null)
                      BentoButton(
                        label: 'Buka Shift Sekarang',
                        icon: Icons.lock_open_rounded,
                        onTap: () => _openBukaShiftDialog(user),
                      ),
                  ],
                ),
              )
            : _TutupShiftActiveCard(
                detail: active,
                actor: user,
                activeUsers: activeUsers,
              );

        final right = TactileCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const BentoPanelHeader(
                title: 'Riwayat Tutup Shift & Selisih Kas',
                subtitle:
                    'Selisih > Rp5.000 wajib disertai keterangan dan dievaluasi Pemilik.',
              ),
              const SizedBox(height: 10),
              if (history.isEmpty)
                const BentoEmptyState(
                  title: 'Belum ada riwayat shift ditutup',
                  message: 'Rekap rekonsiliasi laci akan tampil di sini.',
                )
              else
                for (final s in history)
                  Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: (s.shift.selisih ?? 0).abs() >
                              AppConstants.batasSelisihWajibKeteranganRupiah
                          ? AppTokens.roseSoft
                          : AppTokens.paper,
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
                                '${s.petugasBukaNama} · ${formatTanggalIndo(s.shift.waktuBuka, sertakanJam: true)}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                              ),
                            ),
                            BentoTag(
                              label:
                                  'Selisih ${RupiahUtils.format(s.shift.selisih ?? 0)}',
                              fill: (s.shift.selisih ?? 0) == 0
                                  ? AppTokens.mint
                                  : ((s.shift.selisih ?? 0).abs() > 5000
                                        ? AppTokens.rose
                                        : AppTokens.butter),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Seharusnya ${RupiahUtils.format(s.shift.kasSeharusnya ?? 0)} · Fisik ${RupiahUtils.format(s.shift.kasFisik ?? 0)} · QRIS ${RupiahUtils.format(s.penjualanQris)}',
                          style: AppTokens.tabularStyle(
                            const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppTokens.inkMuted,
                            ),
                          ),
                        ),
                        if ((s.shift.keterangan ?? '').isNotEmpty) ...<Widget>[
                          const SizedBox(height: 3),
                          Text(
                            'Catatan: ${s.shift.keterangan}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTokens.ink,
                            ),
                          ),
                        ],
                        const SizedBox(height: 6),
                        if (s.diterimaOlehNama != null)
                          Text(
                            'Serah terima diterima oleh: ${s.diterimaOlehNama}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: AppTokens.teal,
                            ),
                          )
                        else if (user != null)
                          BentoButton(
                            label:
                                'Konfirmasi Terima Laci (${user.nama})',
                            compact: true,
                            backgroundColor: AppTokens.skySoft,
                            onTap: () async {
                              await ref
                                  .read(kasRepositoryProvider)
                                  .konfirmasiSerahTerima(
                                    outletId: ref.read(activeOutletIdProvider),
                                    penerimaActor: user,
                                    shiftId: s.shift.id,
                                  );
                              if (mounted) {
                                showBentoSnack(
                                  context,
                                  'Serah terima uang laci dikonfirmasi oleh ${user.nama}.',
                                );
                              }
                            },
                          ),
                      ],
                    ),
                  ),
            ],
          ),
        );

        return BentoTwoColumn(left: left, right: right);
      },
    );
  }

  Widget _buildPengeluaranView() {
    final listAsync = ref.watch(pengeluaransProvider);
    return listAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text(e.toString()),
      data: (list) {
        var totalOperasional = 0;
        var totalPrive = 0;
        var totalPbf = 0;
        for (final e in list) {
          if (e.kategoriEnum.isPrive) {
            totalPrive += e.row.jumlah;
          } else if (e.kategoriEnum == KategoriPengeluaran.belanjaPbf) {
            totalPbf += e.row.jumlah;
          } else {
            totalOperasional += e.row.jumlah;
          }
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: <Widget>[
                SizedBox(
                  width: 240,
                  child: BentoStatTile(
                    label: 'Biaya Operasional',
                    valueText: RupiahUtils.format(totalOperasional),
                    fillColor: AppTokens.skySoft,
                  ),
                ),
                SizedBox(
                  width: 240,
                  child: BentoStatTile(
                    label: 'Prive Pemilik (Pribadi)',
                    valueText: RupiahUtils.format(totalPrive),
                    fillColor: AppTokens.peachSoft,
                  ),
                ),
                SizedBox(
                  width: 240,
                  child: BentoStatTile(
                    label: 'Pembayaran Belanja PBF',
                    valueText: RupiahUtils.format(totalPbf),
                    fillColor: AppTokens.mintSoft,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (list.isEmpty)
              const BentoEmptyState(
                title: 'Belum ada catatan uang keluar',
                message:
                    'Catat biaya listrik, ATK, gaji, maupun pengambilan uang pribadi (Prive) di sini.',
              )
            else
              for (final e in list)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: TactileCard(
                    compactShadow: true,
                    backgroundColor: e.kategoriEnum.isPrive
                        ? AppTokens.peachSoft
                        : AppTokens.surface,
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: <Widget>[
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Wrap(
                                spacing: 6,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: <Widget>[
                                  BentoTag(
                                    label: e.kategoriEnum.label,
                                    fill: e.kategoriEnum.isPrive
                                        ? AppTokens.peach
                                        : AppTokens.sky,
                                  ),
                                  BentoTag(
                                    label: e.sumberEnum.label,
                                    fill: AppTokens.canvasSubtle,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                e.row.keterangan ?? '-',
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                              ),
                              Text(
                                '${formatTanggalIndo(e.row.waktu, sertakanJam: true)} · Dicatat oleh ${e.petugasNama}',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppTokens.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          RupiahUtils.format(e.row.jumlah),
                          style: AppTokens.tabularStyle(
                            const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                          ),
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

  Future<void> _openBukaShiftDialog(PenggunaRow actor) async {
    final ctrl = TextEditingController(
      text: '${AppConstants.defaultModalLaciRupiah}',
    );
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => BentoDialogShell(
        title: 'Buka Shift Kasir (SOP-01)',
        subtitle: 'Hitung uang tunai awal di laci sebelum mulai melayani.',
        icon: Icons.lock_open_rounded,
        actions: <Widget>[
          BentoButton(
            label: 'Batal',
            backgroundColor: AppTokens.surface,
            onTap: () => Navigator.of(ctx).pop(false),
          ),
          BentoButton(
            label: 'Mulai Shift',
            icon: Icons.check_rounded,
            onTap: () async {
              await ref.read(kasRepositoryProvider).bukaShift(
                    outletId: ref.read(activeOutletIdProvider),
                    actor: actor,
                    modalAwal: parseAngka(ctrl.text),
                  );
              if (ctx.mounted) Navigator.of(ctx).pop(true);
            },
          ),
        ],
        child: BentoNumberField(
          controller: ctrl,
          label: 'Modal Awal Laci (Rp)',
          prefix: 'Rp ',
        ),
      ),
    );
    ctrl.dispose();
    if (ok == true && mounted) {
      showBentoSnack(context, 'Shift kasir berhasil dibuka.');
    }
  }

  Future<void> _openPengeluaranDialog(
    PenggunaRow actor,
    String? activeShiftId,
  ) async {
    var kategori = KategoriPengeluaran.atk;
    var sumber = activeShiftId != null ? SumberKas.laci : SumberKas.rekening;
    final jumlahCtrl = TextEditingController();
    final ketCtrl = TextEditingController();
    String? err;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModal) => BentoDialogShell(
          title: 'Catat Pengeluaran / Prive (SOP-06)',
          subtitle:
              'Pemilik yang mengambil uang pribadi wajib memilih kategori Prive Pemilik.',
          icon: Icons.payments_outlined,
          iconFill: AppTokens.butter,
          actions: <Widget>[
            BentoButton(
              label: 'Batal',
              backgroundColor: AppTokens.surface,
              onTap: () => Navigator.of(ctx).pop(false),
            ),
            BentoButton(
              label: 'Simpan Catatan',
              icon: Icons.check_rounded,
              onTap: () async {
                try {
                  await ref.read(kasRepositoryProvider).catatPengeluaran(
                        outletId: ref.read(activeOutletIdProvider),
                        actor: actor,
                        kategori: kategori,
                        jumlah: parseAngka(jumlahCtrl.text),
                        sumber: sumber,
                        shiftId: activeShiftId,
                        keterangan: ketCtrl.text,
                      );
                  if (ctx.mounted) Navigator.of(ctx).pop(true);
                } on Object catch (e) {
                  setModal(() => err = pesanErrorRamah(e));
                }
              },
            ),
          ],
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: <Widget>[
                  for (final k in KategoriPengeluaran.values)
                    BentoPillChoice(
                      label: k.label,
                      activeFill:
                          k.isPrive ? AppTokens.terracotta : AppTokens.ink,
                      isSelected: kategori == k,
                      onTap: () => setModal(() => kategori = k),
                    ),
                ],
              ),
              const SizedBox(height: 10),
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
              BentoNumberField(
                controller: jumlahCtrl,
                label: 'Nominal Uang Keluar (Rp)',
                prefix: 'Rp ',
              ),
              const SizedBox(height: 10),
              BentoTextField(
                controller: ketCtrl,
                label: 'Keterangan *',
                hint: 'Contoh: Beli plastik klip obat / Prive Pak Budi',
              ),
              if (err != null) ...<Widget>[
                const SizedBox(height: 8),
                Text(
                  err!,
                  style: const TextStyle(
                    color: AppTokens.dangerText,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    jumlahCtrl.dispose();
    ketCtrl.dispose();
    if (ok == true && mounted) {
      showBentoSnack(context, 'Pengeluaran berhasil dicatat.');
    }
  }
}

class _TutupShiftActiveCard extends ConsumerStatefulWidget {
  const _TutupShiftActiveCard({
    required this.detail,
    required this.actor,
    required this.activeUsers,
  });

  final ShiftSummaryDetail detail;
  final PenggunaRow? actor;
  final List<PenggunaRow> activeUsers;

  @override
  ConsumerState<_TutupShiftActiveCard> createState() =>
      _TutupShiftActiveCardState();
}

class _TutupShiftActiveCardState extends ConsumerState<_TutupShiftActiveCard> {
  final _fisikCtrl = TextEditingController();
  final _setoranCtrl = TextEditingController(text: '0');
  final _ketCtrl = TextEditingController();
  String? _penerimaId;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _fisikCtrl.text = '${widget.detail.kasSeharusnyaLive}';
  }

  @override
  void dispose() {
    _fisikCtrl.dispose();
    _setoranCtrl.dispose();
    _ketCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.detail;
    final setoran = parseAngka(_setoranCtrl.text);
    final fisik = parseAngka(_fisikCtrl.text);
    final calc = ShiftKasCalculator.hitungRekonsiliasi(
      modalAwal: d.shift.modalAwal,
      penjualanTunai: d.penjualanTunai,
      penjualanQris: d.penjualanQris,
      pengeluaranDariLaci: d.pengeluaranDariLaci,
      setoran: setoran,
      kasFisik: fisik,
    );

    return TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          BentoPanelHeader(
            title: 'Shift Aktif · Petugas ${d.petugasBukaNama}',
            subtitle:
                'Dibuka ${formatTanggalIndo(d.shift.waktuBuka, sertakanJam: true)} · ${d.jumlahTransaksi} transaksi',
            trailing: const BentoTag(label: 'SEDANG BUKA', fill: AppTokens.mint),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoStatTile(
                  label: 'Modal Awal Laci',
                  valueText: RupiahUtils.format(d.shift.modalAwal),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BentoStatTile(
                  label: 'Penjualan Tunai',
                  valueText: RupiahUtils.format(d.penjualanTunai),
                  fillColor: AppTokens.mintSoft,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoStatTile(
                  label: 'Keluar dari Laci',
                  valueText: '-${RupiahUtils.format(d.pengeluaranDariLaci)}',
                  fillColor: AppTokens.roseSoft,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BentoStatTile(
                  label: 'Mutasi QRIS (Rekening)',
                  valueText: RupiahUtils.format(d.penjualanQris),
                  fillColor: AppTokens.skySoft,
                ),
              ),
            ],
          ),
          const Divider(height: 22),
          BentoNumberField(
            controller: _setoranCtrl,
            label: 'Setoran ke Brankas / Pemilik (Rp)',
            prefix: 'Rp ',
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          BentoNumberField(
            controller: _fisikCtrl,
            label: 'Uang Tunai Fisik di Laci Saat Tutup Shift (Rp)',
            prefix: 'Rp ',
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Expanded(
                child: BentoStatTile(
                  label: 'Kas Seharusnya di Laci',
                  valueText: RupiahUtils.format(calc.kasSeharusnya),
                  fillColor: AppTokens.skySoft,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: BentoStatTile(
                  label: 'Selisih Kas',
                  valueText: RupiahUtils.format(calc.selisih),
                  fillColor: calc.wajibKeterangan
                      ? AppTokens.roseSoft
                      : AppTokens.mintSoft,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<String?>(
            initialValue: _penerimaId,
            isExpanded: true,
            decoration: const InputDecoration(
              labelText: 'Diserahterimakan kepada Petugas Shift Berikutnya',
              isDense: true,
            ),
            items: <DropdownMenuItem<String?>>[
              const DropdownMenuItem<String?>(
                value: null,
                child: Text('Menunggu konfirmasi shift berikutnya'),
              ),
              for (final u in widget.activeUsers)
                DropdownMenuItem<String?>(value: u.id, child: Text(u.nama)),
            ],
            onChanged: (v) => setState(() => _penerimaId = v),
          ),
          const SizedBox(height: 10),
          BentoTextField(
            controller: _ketCtrl,
            label: calc.wajibKeterangan
                ? 'Keterangan Penyebab Selisih > Rp5.000 (WAJIB) *'
                : 'Catatan Tutup Shift (Opsional)',
            hint: 'Contoh: Kembalian receh / uang pas',
          ),
          const SizedBox(height: 12),
          BentoButton(
            label: _busy ? 'Menutup Shift...' : 'Tutup Shift & Simpan Rekonsiliasi',
            icon: Icons.lock_outline_rounded,
            backgroundColor: AppTokens.butter,
            onTap: (_busy || widget.actor == null)
                ? null
                : () async {
                    setState(() => _busy = true);
                    try {
                      await ref.read(kasRepositoryProvider).tutupShift(
                            outletId: ref.read(activeOutletIdProvider),
                            actor: widget.actor!,
                            shiftId: d.shift.id,
                            kasFisik: fisik,
                            setoran: setoran,
                            diterimaOlehPenggunaId: _penerimaId,
                            keterangan: _ketCtrl.text,
                          );
                      if (context.mounted) {
                        showBentoSnack(
                          context,
                          'Shift berhasil ditutup dan direkonsiliasi.',
                        );
                      }
                    } on Object catch (e) {
                      if (context.mounted) {
                        showBentoSnack(
                          context,
                          pesanErrorRamah(e),
                          isError: true,
                        );
                      }
                    } finally {
                      if (mounted) setState(() => _busy = false);
                    }
                  },
          ),
        ],
      ),
    );
  }
}
