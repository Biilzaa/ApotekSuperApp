import 'dart:convert';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/bento_kit.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../auth/providers/auth_providers.dart';

/// Stream baris `pengaturans` outlet aktif.
final pengaturanOutletProvider = StreamProvider<PengaturanRow?>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final outletId = ref.watch(activeOutletIdProvider);
  return (db.select(db.pengaturans)
        ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
        ..limit(1))
      .watchSingleOrNull();
});

/// Halaman Minggu 6: Pengaturan Parameter Operasional Apotek
/// (`rancangan_dan_sop.md` Bab 10).
class PengaturanScreen extends ConsumerStatefulWidget {
  const PengaturanScreen({super.key});

  @override
  ConsumerState<PengaturanScreen> createState() => _PengaturanScreenState();
}

class _PengaturanScreenState extends ConsumerState<PengaturanScreen> {
  final _modalCtrl = TextEditingController();
  final _diskonCtrl = TextEditingController();
  final _edKuningCtrl = TextEditingController();
  final _edMerahCtrl = TextEditingController();
  final Map<GolonganObat, TextEditingController> _marginCtrls = {
    for (final g in GolonganObat.values) g: TextEditingController(),
  };
  bool _wajibFotoResep = false;
  String? _loadedId;
  bool _busy = false;

  @override
  void dispose() {
    _modalCtrl.dispose();
    _diskonCtrl.dispose();
    _edKuningCtrl.dispose();
    _edMerahCtrl.dispose();
    for (final c in _marginCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _hydrate(PengaturanRow row) {
    if (_loadedId == row.id) return;
    _loadedId = row.id;
    _modalCtrl.text = '${row.modalLaciDefault}';
    _diskonCtrl.text = '${row.batasDiskonPersen}';
    _wajibFotoResep = row.wajibFotoResep;

    var kuning = 6;
    var merah = 3;
    try {
      final ed = jsonDecode(row.peringatanEdBulanJson);
      if (ed is List && ed.length >= 2) {
        kuning = int.tryParse('${ed[0]}') ?? 6;
        merah = int.tryParse('${ed[1]}') ?? 3;
      }
    } on FormatException {
      // Gunakan default.
    }
    _edKuningCtrl.text = '$kuning';
    _edMerahCtrl.text = '$merah';

    final margins = Map<String, int>.of(GolonganObat.defaultMarginMap);
    try {
      final m = jsonDecode(row.marginPerGolonganJson);
      if (m is Map) {
        for (final e in m.entries) {
          margins[e.key.toString()] =
              int.tryParse('${e.value}') ?? margins[e.key.toString()] ?? 15;
        }
      }
    } on FormatException {
      // Gunakan default.
    }
    for (final g in GolonganObat.values) {
      _marginCtrls[g]!.text = '${margins[g.kode] ?? g.defaultMarginPersen}';
    }
  }

  Future<void> _save(PengaturanRow current, PenggunaRow actor) async {
    if (actor.peran != PeranPengguna.pemilik.kode) {
      showBentoSnack(
        context,
        'Hanya Pemilik yang dapat mengubah pengaturan apotek.',
        isError: true,
      );
      return;
    }

    setState(() => _busy = true);
    try {
      final db = ref.read(appDatabaseProvider);
      final outletId = ref.read(activeOutletIdProvider);
      final now = DateTime.now().toUtc();
      final modal = parseAngka(_modalCtrl.text);
      final diskon = parseAngka(_diskonCtrl.text).clamp(0, 100);
      final kuning = parseAngka(_edKuningCtrl.text).clamp(1, 36);
      final merah = parseAngka(_edMerahCtrl.text).clamp(1, kuning);
      final marginMap = <String, int>{
        for (final g in GolonganObat.values)
          g.kode: parseAngka(_marginCtrls[g]!.text),
      };

      final payload = <String, dynamic>{
        'id': current.id,
        'modal_laci_default': modal,
        'batas_diskon_persen': diskon,
        'peringatan_ed_bulan': <int>[kuning, merah],
        'margin_per_golongan': marginMap,
        'wajib_foto_resep': _wajibFotoResep,
      };

      await db.writeWithOutbox<void>(
        outletId: outletId,
        tabel: 'pengaturan',
        recordId: current.id,
        op: 'upsert',
        payload: payload,
        penggunaId: actor.id,
        logAksi: 'ubah_pengaturan_outlet',
        action: () async {
          await (db.update(db.pengaturans)
                ..where((p) => p.id.equals(current.id)))
              .write(
            PengaturansCompanion(
              modalLaciDefault: Value(modal),
              batasDiskonPersen: Value(diskon),
              peringatanEdBulanJson: Value(jsonEncode(<int>[kuning, merah])),
              marginPerGolonganJson: Value(jsonEncode(marginMap)),
              wajibFotoResep: Value(_wajibFotoResep),
              updatedAt: Value(now),
            ),
          );
        },
      );
      if (mounted) {
        showBentoSnack(context, 'Pengaturan operasional apotek disimpan.');
      }
    } on Object catch (e) {
      if (mounted) showBentoSnack(context, pesanErrorRamah(e), isError: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    final isPemilik = user?.peran == PeranPengguna.pemilik.kode;
    final pengAsync = ref.watch(pengaturanOutletProvider);

    return BentoPageScaffold(
      eyebrow:
          'Kebijakan Operasional · ${isPemilik ? "Mode Edit Pemilik" : "Mode Baca Pegawai"}',
      title: 'Pengaturan Parameter Apotek',
      children: <Widget>[
        pengAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(e.toString()),
          data: (row) {
            if (row == null) {
              return const BentoEmptyState(
                title: 'Data pengaturan belum tersedia',
                message: 'Jalankan inisialisasi data awal outlet.',
              );
            }
            _hydrate(row);

            final left = TactileCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  const BentoPanelHeader(
                    title: 'Kasir, Shift & Kedaluwarsa',
                    subtitle: 'Sesuai keputusan SOP Bab 10',
                  ),
                  const SizedBox(height: 12),
                  BentoNumberField(
                    controller: _modalCtrl,
                    label: 'Modal Awal Laci Standar per Shift (Rp)',
                    prefix: 'Rp ',
                  ),
                  const SizedBox(height: 10),
                  BentoNumberField(
                    controller: _diskonCtrl,
                    label: 'Batas Diskon Tanpa Izin Pemilik (%)',
                    suffix: '%',
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: BentoNumberField(
                          controller: _edKuningCtrl,
                          label: 'Peringatan Kuning ED',
                          suffix: 'bulan',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: BentoNumberField(
                          controller: _edMerahCtrl,
                          label: 'Peringatan Merah ED',
                          suffix: 'bulan',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text(
                      'Wajib Foto Resep saat Menjual Obat Keras',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        color: AppTokens.ink,
                      ),
                    ),
                    subtitle: const Text(
                      'Matikan agar foto resep bersifat opsional (SOP-03).',
                      style: TextStyle(fontSize: 11.5),
                    ),
                    value: _wajibFotoResep,
                    onChanged: isPemilik
                        ? (v) => setState(() => _wajibFotoResep = v)
                        : null,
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
                    title: 'Margin Harga Jual Default per Golongan (%)',
                    subtitle:
                        'Dipakai oleh Kalkulator Harga Jual (dibulatkan Rp500)',
                  ),
                  const SizedBox(height: 12),
                  for (final g in GolonganObat.values) ...<Widget>[
                    BentoNumberField(
                      controller: _marginCtrls[g]!,
                      label: g.label,
                      suffix: '%',
                    ),
                    const SizedBox(height: 8),
                  ],
                  if (isPemilik && user != null) ...<Widget>[
                    const SizedBox(height: 8),
                    BentoButton(
                      label: _busy ? 'Menyimpan...' : 'Simpan Pengaturan Apotek',
                      icon: Icons.save_outlined,
                      onTap: _busy ? null : () => _save(row, user),
                    ),
                  ],
                ],
              ),
            );

            return BentoTwoColumn(left: left, right: right);
          },
        ),
      ],
    );
  }
}
