import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/bento_kit.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/providers/auth_providers.dart';
import '../data/dashboard_repository.dart';

/// Halaman Minggu 6: Dashboard Harian Pemilik Apotek (nyaman di HP Pemilik
/// maupun Tablet) sesuai `rancangan_dan_sop.md` Bab 4.8.
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({
    super.key,
    this.onNavigate,
  });

  final ValueChanged<String>? onNavigate;

  void _go(BuildContext context, String path) {
    if (onNavigate != null) {
      onNavigate!(path);
      return;
    }
    GoRouter.maybeOf(context)?.go(path);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final summaryAsync = ref.watch(dashboardSummaryProvider);

    return BentoPageScaffold(
      eyebrow:
          'Pantauan Harian · ${user?.nama ?? "Pemilik"} · ${formatTanggalIndo(DateTime.now())}',
      title: 'Dashboard Harian Apotek',
      actions: <Widget>[
        BentoButton(
          label: 'Buka Meja Kasir',
          icon: Icons.point_of_sale_rounded,
          onTap: () => _go(context, '/kasir'),
        ),
      ],
      children: <Widget>[
        summaryAsync.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(32),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Text(e.toString()),
          data: (s) => _buildContent(context, s),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, DashboardOwnerSummary s) {
    final marginText = s.omzetHariIni > 0
        ? 'HPP ${RupiahUtils.format(s.hppHariIni)} (${((s.labaKotorHariIni * 100) ~/ s.omzetHariIni)}% laba kotor)'
        : 'Belum ada penjualan hari ini';

    final kpiGrid = LayoutBuilder(
      builder: (ctx, c) {
        final wide = c.maxWidth >= 700;
        final tiles = <Widget>[
          BentoStatTile(
            label: 'Omzet Penjualan Hari Ini',
            valueText: RupiahUtils.format(s.omzetHariIni),
            subtitle: '${s.jumlahTransaksiHariIni} struk selesai',
            fillColor: AppTokens.mintSoft,
          ),
          BentoStatTile(
            label: 'Laba Kotor Hari Ini',
            valueText: RupiahUtils.format(s.labaKotorHariIni),
            subtitle: marginText,
            fillColor: AppTokens.skySoft,
          ),
          BentoStatTile(
            label: 'Biaya Operasional Hari Ini',
            valueText: RupiahUtils.format(s.pengeluaranOperasionalHariIni),
            subtitle: 'Prive Pemilik: ${RupiahUtils.format(s.priveHariIni)}',
            fillColor: AppTokens.peachSoft,
          ),
        ];
        if (wide) {
          return Row(
            children: <Widget>[
              Expanded(child: tiles[0]),
              const SizedBox(width: 10),
              Expanded(child: tiles[1]),
              const SizedBox(width: 10),
              Expanded(child: tiles[2]),
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            tiles[0],
            const SizedBox(height: 8),
            tiles[1],
            const SizedBox(height: 8),
            tiles[2],
          ],
        );
      },
    );

    final left = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        TactileCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const BentoPanelHeader(
                title: 'Kotak Peringatan & Keputusan Cepat',
                subtitle: 'Ketuk kartu untuk langsung menindaklanjuti',
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: BentoStatTile(
                      label: 'Persetujuan Tertunda',
                      valueText: '${s.persetujuanTertundaCount} antrean',
                      subtitle: 'PO, diskon, batal, opname',
                      fillColor: s.persetujuanTertundaCount > 0
                          ? AppTokens.roseSoft
                          : AppTokens.paper,
                      onTap: () => _go(context, '/persetujuan'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: BentoStatTile(
                      label: 'Stok Menipis (< Min)',
                      valueText: '${s.stokMenipisCount} obat',
                      subtitle: 'Buka Saran Belanja PBF',
                      fillColor: s.stokMenipisCount > 0
                          ? AppTokens.butterSoft
                          : AppTokens.paper,
                      onTap: () => _go(context, '/pembelian'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Expanded(
                    child: BentoStatTile(
                      label: 'Peringatan Kedaluwarsa',
                      valueText: '${s.totalPeringatanEd} batch',
                      subtitle:
                          '${s.batchMendekatiEdCount} mendekati · ${s.batchSudahEdCount} sudah ED',
                      fillColor: s.batchSudahEdCount > 0
                          ? AppTokens.roseSoft
                          : (s.batchMendekatiEdCount > 0
                                ? AppTokens.butterSoft
                                : AppTokens.paper),
                      onTap: () => _go(context, '/stok'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: BentoStatTile(
                      label: 'Hutang <= 7 Hari',
                      valueText: '${s.hutangJatuhTempo7HariCount} faktur',
                      subtitle:
                          RupiahUtils.format(s.hutangJatuhTempo7HariRupiah),
                      fillColor: s.hutangJatuhTempo7HariCount > 0
                          ? AppTokens.roseSoft
                          : AppTokens.paper,
                      onTap: () => _go(context, '/pembelian'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        TactileCard(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              BentoPanelHeader(
                title: 'Komposisi Pembayaran Hari Ini',
                subtitle:
                    'Tunai ${RupiahUtils.format(s.omzetTunaiHariIni)} · QRIS ${RupiahUtils.format(s.omzetQrisHariIni)}',
              ),
              const SizedBox(height: 10),
              TactileStripeProgressBar(
                numerator: s.omzetTunaiHariIni,
                denominator: s.omzetHariIni > 0 ? s.omzetHariIni : 1,
                fillColor: AppTokens.mint,
              ),
            ],
          ),
        ),
      ],
    );

    final right = TactileCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          BentoPanelHeader(
            title: 'Selisih Kas per Shift & Petugas',
            subtitle: 'Pantauan kejujuran laci kasir (SOP-01)',
            trailing: BentoButton(
              label: 'Buka Kas',
              compact: true,
              backgroundColor: AppTokens.surface,
              onTap: () => _go(context, '/kas'),
            ),
          ),
          const SizedBox(height: 12),
          if (s.recentShifts.isEmpty)
            const BentoEmptyState(
              title: 'Belum ada data shift',
              message: 'Rekap buka & tutup shift petugas tampil di sini.',
            )
          else
            for (final item in s.recentShifts)
              Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: item.shift.status == StatusShift.buka.kode
                      ? AppTokens.mintSoft
                      : ((item.shift.selisih ?? 0).abs() > 5000
                            ? AppTokens.roseSoft
                            : AppTokens.paper),
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: AppTokens.borderStrong),
                ),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Petugas: ${item.petugasNama}',
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                          ),
                          Text(
                            formatTanggalIndo(
                              item.shift.waktuBuka,
                              sertakanJam: true,
                            ),
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppTokens.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    BentoTag(
                      label: item.shift.status == StatusShift.buka.kode
                          ? 'SEDANG BUKA'
                          : 'Selisih ${RupiahUtils.format(item.shift.selisih ?? 0)}',
                      fill: item.shift.status == StatusShift.buka.kode
                          ? AppTokens.mint
                          : ((item.shift.selisih ?? 0) == 0
                                ? AppTokens.mintSoft
                                : AppTokens.butter),
                    ),
                  ],
                ),
              ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        kpiGrid,
        const SizedBox(height: 14),
        BentoTwoColumn(left: left, right: right),
      ],
    );
  }
}
