import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/bento_kit.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/persetujuan_repository.dart';
import '../providers/persetujuan_providers.dart';

enum _KontrolView { persetujuan, logAudit }

/// Halaman Minggu 5: Pusat Persetujuan Pemilik via HP/Tablet (untuk seluruh 6
/// aksi sensitif) + Jejak Audit Log Aktivitas + Status Sinkronisasi Cloud.
class PersetujuanScreen extends ConsumerStatefulWidget {
  const PersetujuanScreen({super.key});

  @override
  ConsumerState<PersetujuanScreen> createState() => _PersetujuanScreenState();
}

class _PersetujuanScreenState extends ConsumerState<PersetujuanScreen> {
  _KontrolView _view = _KontrolView.persetujuan;
  bool _onlyMenunggu = true;
  bool _busySync = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final isPemilik = user?.peran == PeranPengguna.pemilik.kode;
    final outboxCount = ref.watch(pendingOutboxCountProvider).valueOrNull ?? 0;

    return BentoPageScaffold(
      eyebrow:
          'Akses Aktif: ${user?.nama ?? "Petugas"} (${isPemilik ? "Pemilik" : "Pegawai"}) · Minggu 5',
      title: 'Persetujuan Pemilik & Log Aktivitas',
      actions: <Widget>[
        BentoButton(
          label: _busySync
              ? 'Menyinkronkan...'
              : 'Sinkron Cloud ($outboxCount antrean)',
          icon: Icons.cloud_sync_outlined,
          backgroundColor: AppTokens.skySoft,
          onTap: _busySync ? null : _runSync,
        ),
      ],
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: <Widget>[
            BentoPillChoice(
              label: 'Persetujuan Pemilik',
              icon: Icons.verified_user_outlined,
              isSelected: _view == _KontrolView.persetujuan,
              onTap: () => setState(() => _view = _KontrolView.persetujuan),
            ),
            BentoPillChoice(
              label: 'Log Aktivitas (Audit)',
              icon: Icons.history_edu_outlined,
              isSelected: _view == _KontrolView.logAudit,
              onTap: () => setState(() => _view = _KontrolView.logAudit),
            ),
          ],
        ),
        const SizedBox(height: 14),
        switch (_view) {
          _KontrolView.persetujuan =>
            _buildPersetujuanView(isPemilik: isPemilik),
          _KontrolView.logAudit => _buildLogAuditView(),
        },
      ],
    );
  }

  Future<void> _runSync() async {
    setState(() => _busySync = true);
    try {
      final res = await ref.read(syncOutboxServiceProvider).pushPendingOutbox(
            outletId: ref.read(activeOutletIdProvider),
          );
      if (mounted) showBentoSnack(context, res.pesan);
    } finally {
      if (mounted) setState(() => _busySync = false);
    }
  }

  Widget _buildPersetujuanView({required bool isPemilik}) {
    final listAsync = ref.watch(allPersetujuansProvider);
    final actor = ref.watch(currentUserProvider);

    return listAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Text(e.toString()),
      data: (all) {
        final menungguCount = all
            .where((p) => p.row.status == StatusPersetujuan.menunggu.kode)
            .length;
        final shown = _onlyMenunggu
            ? all
                .where((p) => p.row.status == StatusPersetujuan.menunggu.kode)
                .toList()
            : all;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                BentoPillChoice(
                  label: 'Menunggu Keputusan ($menungguCount)',
                  isSelected: _onlyMenunggu,
                  onTap: () => setState(() => _onlyMenunggu = true),
                ),
                BentoPillChoice(
                  label: 'Semua Riwayat (${all.length})',
                  isSelected: !_onlyMenunggu,
                  onTap: () => setState(() => _onlyMenunggu = false),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (!isPemilik)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: BentoNoteBox(
                  title: 'Mode Pantau Pegawai',
                  fill: AppTokens.butterSoft,
                  icon: Icons.info_outline_rounded,
                  lines: <String>[
                    'Anda dapat memantau status permintaan di sini. Tombol Setujui & Tolak hanya aktif saat Pemilik masuk.',
                  ],
                ),
              ),
            if (shown.isEmpty)
              const BentoEmptyState(
                title: 'Tidak ada permintaan persetujuan yang tertunda',
                message:
                    'Permintaan PO, batal struk, diskon > 5%, ubah harga, opname, dan hapus master tampil di sini.',
                icon: Icons.task_alt_rounded,
              )
            else
              for (final item in shown)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _PersetujuanCard(
                    item: item,
                    canDecide: isPemilik &&
                        actor != null &&
                        item.row.status == StatusPersetujuan.menunggu.kode,
                    onDecide: (approve) async {
                      if (actor == null) return;
                      try {
                        await ref.read(persetujuanRepositoryProvider).putuskan(
                              outletId: ref.read(activeOutletIdProvider),
                              ownerActor: actor,
                              item: item.row,
                              setujui: approve,
                            );
                        if (mounted) {
                          showBentoSnack(
                            context,
                            approve
                                ? 'Permintaan disetujui dan langsung dijalankan.'
                                : 'Permintaan ditolak.',
                          );
                        }
                      } on Object catch (e) {
                        if (mounted) {
                          showBentoSnack(
                            context,
                            pesanErrorRamah(e),
                            isError: true,
                          );
                        }
                      }
                    },
                  ),
                ),
          ],
        );
      },
    );
  }

  Widget _buildLogAuditView() {
    final logsAsync = ref.watch(logAktivitasProvider);
    return TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const BentoPanelHeader(
            title: 'Jejak Audit Log Aktivitas',
            subtitle:
                'Setiap aksi mencatat siapa pelakunya, kapan terjadi, dan perubahan datanya.',
          ),
          const SizedBox(height: 12),
          logsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (logs) {
              if (logs.isEmpty) {
                return const BentoEmptyState(
                  title: 'Belum ada log aktivitas',
                  message: 'Seluruh perubahan data akan tercatat otomatis.',
                );
              }
              return Column(
                children: <Widget>[
                  for (final l in logs)
                    Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppTokens.paper,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: AppTokens.borderStrong),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Row(
                            children: <Widget>[
                              BentoTag(
                                label: l.row.aksi,
                                fill: AppTokens.skySoft,
                              ),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  '${l.penggunaNama} · Tabel ${l.row.tabel}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w800,
                                    color: AppTokens.ink,
                                  ),
                                ),
                              ),
                              Text(
                                formatTanggalIndo(
                                  l.row.createdAt,
                                  sertakanJam: true,
                                ),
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
                          if ((l.row.sesudahJson ?? '').isNotEmpty) ...<Widget>[
                            const SizedBox(height: 4),
                            Text(
                              l.row.sesudahJson!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTokens.tabularStyle(
                                const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: AppTokens.inkMuted,
                                ),
                              ),
                            ),
                          ],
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
}

class _PersetujuanCard extends StatelessWidget {
  const _PersetujuanCard({
    required this.item,
    required this.canDecide,
    required this.onDecide,
  });

  final PersetujuanItemDetail item;
  final bool canDecide;
  final ValueChanged<bool> onDecide;

  String _ringkasanSnapshot(Map<String, dynamic> s) {
    if (s.containsKey('no_po')) {
      final total = int.tryParse('${s['estimasi_total'] ?? 0}') ?? 0;
      return '${s['no_po']} · ${s['supplier_nama'] ?? "PBF"} · ${s['total_item'] ?? 0} item · ${RupiahUtils.format(total)}';
    }
    if (s.containsKey('no_struk')) {
      final total = int.tryParse('${s['total'] ?? 0}') ?? 0;
      return 'Struk ${s['no_struk']} · Total ${RupiahUtils.format(total)}';
    }
    if (s.containsKey('rak_filter')) {
      final rp = int.tryParse('${s['nilai_selisih_rupiah'] ?? 0}') ?? 0;
      return 'Opname ${s['rak_filter']} · ${s['jumlah_batch']} batch · Selisih ${s['total_selisih_qty']} (${RupiahUtils.format(rp)})';
    }
    if (s.containsKey('nama')) {
      return '${s['nama']}';
    }
    if (s.containsKey('diskon_persen')) {
      final total = int.tryParse('${s['total'] ?? 0}') ?? 0;
      return 'Keranjang Kasir · Diskon ${s['diskon_persen']}% · Total ${RupiahUtils.format(total)}';
    }
    return item.row.refId;
  }

  @override
  Widget build(BuildContext context) {
    final status = StatusPersetujuan.fromKode(item.row.status);
    final bg = switch (status) {
      StatusPersetujuan.menunggu => AppTokens.roseSoft,
      StatusPersetujuan.disetujui => AppTokens.mintSoft,
      StatusPersetujuan.ditolak => AppTokens.canvasSubtle,
    };

    return TactileCard(
      compactShadow: true,
      backgroundColor: bg,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              BentoTag(
                label: item.row.jenis.toUpperCase(),
                fill: AppTokens.ink,
                textColor: Colors.white,
              ),
              const SizedBox(width: 8),
              BentoTag(
                label:
                    '${status.label}${item.row.metode != null ? " (${item.row.metode!.toUpperCase()})" : ""}',
                fill: AppTokens.surface,
              ),
              const Spacer(),
              Text(
                formatTanggalIndo(item.row.createdAt, sertakanJam: true),
                style: AppTokens.tabularStyle(
                  const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.inkMuted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            _ringkasanSnapshot(item.snapshot),
            style: const TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Diminta oleh: ${item.pemohonNama}${(item.row.alasan ?? '').isEmpty ? '' : ' · Alasan: ${item.row.alasan}'}',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTokens.inkMuted,
            ),
          ),
          if (canDecide) ...<Widget>[
            const SizedBox(height: 10),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 8,
              children: <Widget>[
                BentoButton(
                  label: 'Tolak',
                  icon: Icons.close_rounded,
                  compact: true,
                  backgroundColor: AppTokens.surface,
                  onTap: () => onDecide(false),
                ),
                BentoButton(
                  label: 'Setujui & Jalankan',
                  icon: Icons.check_rounded,
                  compact: true,
                  onTap: () => onDecide(true),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
