import 'dart:convert';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../app/theme/app_tokens.dart';
import '../../../app/widgets/tactile_surface.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/providers/database_provider.dart';
import '../../../core/utils/pin_hasher.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../providers/auth_providers.dart';

/// Stream daftar permintaan `persetujuans` yang masih berstatus `'menunggu'`
/// di outlet aktif, diurutkan dari yang paling baru.
final pendingPersetujuansProvider =
    StreamProvider<List<PersetujuanRow>>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final outletId = ref.watch(activeOutletIdProvider);

  final stmt = db.select(db.persetujuans)
    ..where(
      (p) =>
          p.outletId.equals(outletId) &
          p.deletedAt.isNull() &
          p.status.equals(StatusPersetujuan.menunggu.kode),
    )
    ..orderBy(<OrderingTerm Function(Persetujuans)>[
      (p) => OrderingTerm.desc(p.createdAt),
    ]);

  return stmt.watch();
});

/// Halaman Kelola Pengguna, PIN, & Antrean Persetujuan Pemilik bergaya
/// Workspace Bento Taktil Mode Terang (`DESIGN.md`).
///
/// - **Tablet (`>= 920px`)**: Bento 2 kolom berdampingan (Kolom Kiri: Daftar
///   Pengguna & PIN; Kolom Kanan: Panel Antrean Persetujuan Pemilik).
/// - **HP (`< 920px`)**: Tersusun 1 kolom bersih tanpa overflow.
class KelolaPenggunaScreen extends ConsumerStatefulWidget {
  const KelolaPenggunaScreen({super.key});

  @override
  ConsumerState<KelolaPenggunaScreen> createState() =>
      _KelolaPenggunaScreenState();
}

class _KelolaPenggunaScreenState extends ConsumerState<KelolaPenggunaScreen> {
  static const Uuid _uuid = Uuid();
  static const double _twoColumnBreakpoint = 920.0;

  final Set<String> _busyUserIds = <String>{};
  final Set<String> _busyPersetujuanIds = <String>{};

  void _showFeedback(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          backgroundColor: isError ? AppTokens.danger : AppTokens.ink,
          content: Text(message),
        ),
      );
  }

  Future<void> _openTambahPenggunaDialog(PenggunaRow actor) async {
    final outletId = ref.read(activeOutletIdProvider);
    final created = await showDialog<PenggunaRow>(
      context: context,
      builder: (context) => _TambahPenggunaDialog(
        actor: actor,
        outletId: outletId,
      ),
    );
    if (created != null && mounted) {
      _showFeedback('Petugas "${created.nama}" berhasil ditambahkan.');
    }
  }

  Future<void> _openGantiPinDialog({
    required PenggunaRow actor,
    required PenggunaRow target,
  }) async {
    final updated = await showDialog<bool>(
      context: context,
      builder: (context) => _GantiPinDialog(
        actor: actor,
        target: target,
      ),
    );
    if (updated == true && mounted) {
      _showFeedback('PIN untuk "${target.nama}" berhasil diperbarui.');
    }
  }

  Future<void> _toggleStatusAktif({
    required PenggunaRow actor,
    required PenggunaRow target,
  }) async {
    if (_busyUserIds.contains(target.id)) return;

    setState(() {
      _busyUserIds.add(target.id);
    });

    final nextAktif = !target.aktif;
    try {
      await ref.read(authRepositoryProvider).updatePinOrStatus(
            actor: actor,
            targetPenggunaId: target.id,
            aktif: nextAktif,
          );
      _showFeedback(
        nextAktif
            ? 'Akun "${target.nama}" diaktifkan kembali.'
            : 'Akun "${target.nama}" dinonaktifkan.',
      );
    } on StateError catch (e) {
      _showFeedback(e.message, isError: true);
    } on ArgumentError catch (e) {
      _showFeedback(
        e.message?.toString() ?? 'Data pengguna tidak valid.',
        isError: true,
      );
    } on Object {
      _showFeedback('Gagal memperbarui status akun pengguna.', isError: true);
    } finally {
      if (mounted) {
        setState(() {
          _busyUserIds.remove(target.id);
        });
      }
    }
  }

  Future<void> _decidePersetujuan({
    required PenggunaRow ownerActor,
    required PersetujuanRow item,
    required bool approveAndDelete,
  }) async {
    if (_busyPersetujuanIds.contains(item.id)) return;
    if (ownerActor.peran != PeranPengguna.pemilik.kode) {
      _showFeedback(
        'Hanya Pemilik yang dapat memutus permintaan persetujuan.',
        isError: true,
      );
      return;
    }

    setState(() {
      _busyPersetujuanIds.add(item.id);
    });

    final db = ref.read(appDatabaseProvider);
    final now = DateTime.now().toUtc();
    final parsedSnapshot = _decodeSnapshotMap(item.dataJson);
    final targetName = parsedSnapshot['nama']?.toString() ?? 'Data Master';

    try {
      await db.transaction(() async {
        if (approveAndDelete) {
          if (item.tabelTarget == 'produk') {
            await (db.update(db.produks)
                  ..where(
                    (p) =>
                        p.id.equals(item.refId) &
                        p.outletId.equals(item.outletId) &
                        p.deletedAt.isNull(),
                  ))
                .write(
              ProduksCompanion(
                deletedAt: Value(now),
                updatedAt: Value(now),
              ),
            );

            final softDeletePayload = <String, dynamic>{
              'id': item.refId,
              'outlet_id': item.outletId,
              'deleted_at': now.toIso8601String(),
              'updated_at': now.toIso8601String(),
            };

            await db.into(db.outboxs).insert(
                  OutboxsCompanion.insert(
                    id: _uuid.v4(),
                    outletId: item.outletId,
                    tabel: 'produk',
                    recordId: item.refId,
                    op: 'soft_delete',
                    payloadJson: jsonEncode(softDeletePayload),
                    percobaan: const Value(0),
                    status: const Value('menunggu'),
                    createdAt: now,
                  ),
                );

            await db.into(db.logAktivitass).insert(
                  LogAktivitassCompanion.insert(
                    id: _uuid.v4(),
                    outletId: item.outletId,
                    penggunaId: ownerActor.id,
                    aksi: 'setujui_hapus_produk',
                    tabel: 'produk',
                    refId: item.refId,
                    sebelumJson: Value(item.dataJson),
                    sesudahJson: Value(
                      jsonEncode(<String, dynamic>{
                        ...softDeletePayload,
                        'persetujuan_id': item.id,
                        'diputus_oleh': ownerActor.id,
                      }),
                    ),
                    createdBy: Value(ownerActor.id),
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
          } else if (item.tabelTarget == 'supplier') {
            await (db.update(db.suppliers)
                  ..where(
                    (s) =>
                        s.id.equals(item.refId) &
                        s.outletId.equals(item.outletId) &
                        s.deletedAt.isNull(),
                  ))
                .write(
              SuppliersCompanion(
                deletedAt: Value(now),
                updatedAt: Value(now),
              ),
            );

            final softDeletePayload = <String, dynamic>{
              'id': item.refId,
              'outlet_id': item.outletId,
              'deleted_at': now.toIso8601String(),
              'updated_at': now.toIso8601String(),
            };

            await db.into(db.outboxs).insert(
                  OutboxsCompanion.insert(
                    id: _uuid.v4(),
                    outletId: item.outletId,
                    tabel: 'supplier',
                    recordId: item.refId,
                    op: 'soft_delete',
                    payloadJson: jsonEncode(softDeletePayload),
                    percobaan: const Value(0),
                    status: const Value('menunggu'),
                    createdAt: now,
                  ),
                );

            await db.into(db.logAktivitass).insert(
                  LogAktivitassCompanion.insert(
                    id: _uuid.v4(),
                    outletId: item.outletId,
                    penggunaId: ownerActor.id,
                    aksi: 'setujui_hapus_supplier',
                    tabel: 'supplier',
                    refId: item.refId,
                    sebelumJson: Value(item.dataJson),
                    sesudahJson: Value(
                      jsonEncode(<String, dynamic>{
                        ...softDeletePayload,
                        'persetujuan_id': item.id,
                        'diputus_oleh': ownerActor.id,
                      }),
                    ),
                    createdBy: Value(ownerActor.id),
                    createdAt: now,
                    updatedAt: now,
                  ),
                );
          }
        }

        final nextStatus = approveAndDelete
            ? StatusPersetujuan.disetujui.kode
            : StatusPersetujuan.ditolak.kode;

        await (db.update(db.persetujuans)
              ..where(
                (p) =>
                    p.id.equals(item.id) &
                    p.outletId.equals(item.outletId),
              ))
            .write(
          PersetujuansCompanion(
            status: Value(nextStatus),
            diputusOleh: Value(ownerActor.id),
            diputusPada: Value(now),
            metode: const Value('aplikasi'),
            updatedAt: Value(now),
          ),
        );

        final persetujuanPayload = <String, dynamic>{
          'id': item.id,
          'outlet_id': item.outletId,
          'jenis': item.jenis,
          'tabel_target': item.tabelTarget,
          'ref_id': item.refId,
          'data_json': parsedSnapshot,
          'alasan': item.alasan,
          'diminta_oleh': item.dimintaOleh,
          'status': nextStatus,
          'diputus_oleh': ownerActor.id,
          'diputus_pada': now.toIso8601String(),
          'metode': 'aplikasi',
          'created_by': item.createdBy,
          'created_at': item.createdAt.toUtc().toIso8601String(),
          'updated_at': now.toIso8601String(),
          'deleted_at': item.deletedAt?.toUtc().toIso8601String(),
        };

        await db.into(db.outboxs).insert(
              OutboxsCompanion.insert(
                id: _uuid.v4(),
                outletId: item.outletId,
                tabel: 'persetujuan',
                recordId: item.id,
                op: 'upsert',
                payloadJson: jsonEncode(persetujuanPayload),
                percobaan: const Value(0),
                status: const Value('menunggu'),
                createdAt: now,
              ),
            );

        await db.into(db.logAktivitass).insert(
              LogAktivitassCompanion.insert(
                id: _uuid.v4(),
                outletId: item.outletId,
                penggunaId: ownerActor.id,
                aksi: approveAndDelete
                    ? 'setujui_persetujuan'
                    : 'tolak_persetujuan',
                tabel: 'persetujuan',
                refId: item.id,
                sesudahJson: Value(jsonEncode(persetujuanPayload)),
                createdBy: Value(ownerActor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      });

      _showFeedback(
        approveAndDelete
            ? 'Permintaan disetujui dan "$targetName" telah dihapus.'
            : 'Permintaan hapus "$targetName" ditolak.',
      );
    } on Object {
      _showFeedback(
        'Gagal memproses keputusan persetujuan. Silakan coba lagi.',
        isError: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          _busyPersetujuanIds.remove(item.id);
        });
      }
    }
  }

  static Map<String, dynamic> _decodeSnapshotMap(String rawJson) {
    try {
      final decoded = jsonDecode(rawJson);
      if (decoded is Map<String, dynamic>) return decoded;
      if (decoded is Map) {
        return <String, dynamic>{
          for (final entry in decoded.entries)
            entry.key.toString(): entry.value,
        };
      }
    } on FormatException {
      // Abaikan bila JSON rusak dan kembalikan map kosong.
    }
    return const <String, dynamic>{};
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentUser = ref.watch(currentUserProvider);
    final allUsersAsync = ref.watch(allUsersProvider);
    final pendingApprovalsAsync = ref.watch(pendingPersetujuansProvider);

    final isPemilik = currentUser?.peran == PeranPengguna.pemilik.kode;
    final userMap = <String, PenggunaRow>{
      for (final u in allUsersAsync.valueOrNull ?? const <PenggunaRow>[])
        u.id: u,
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTwoColumn = constraints.maxWidth >= _twoColumnBreakpoint;
        final horizontalPad =
            constraints.maxWidth >= AppTokens.tabletBreakpoint ? 24.0 : 16.0;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            horizontalPad,
            20,
            horizontalPad,
            28,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // Header Halaman
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        currentUser != null
                            ? 'Akses Aktif: ${currentUser.nama} (${isPemilik ? "Pemilik" : "Pegawai"})'
                            : 'Manajemen Akses Petugas & Kontrol Pemilik',
                        style: (theme.textTheme.labelMedium ??
                                const TextStyle(fontSize: 12))
                            .copyWith(
                              color: AppTokens.inkMuted,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Pengguna, PIN & Persetujuan Pemilik',
                        style: (theme.textTheme.headlineMedium ??
                                const TextStyle(fontSize: 22))
                            .copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                      ),
                    ],
                  ),
                  if (isPemilik && currentUser != null)
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        borderRadius: AppTokens.controlBorderRadius,
                        boxShadow: AppTokens.tactileShadowSm,
                      ),
                      child: FilledButton.icon(
                        onPressed: () => _openTambahPenggunaDialog(currentUser),
                        icon: const Icon(Icons.person_add_alt_1_rounded, size: 19),
                        label: const Text('Tambah Petugas'),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppTokens.spaceLg),

              if (isTwoColumn)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      flex: 11,
                      child: _buildUsersColumn(
                        theme,
                        allUsersAsync: allUsersAsync,
                        currentUser: currentUser,
                        isPemilik: isPemilik,
                      ),
                    ),
                    const SizedBox(width: AppTokens.spaceLg),
                    Expanded(
                      flex: 10,
                      child: _buildApprovalQueueColumn(
                        theme,
                        pendingApprovalsAsync: pendingApprovalsAsync,
                        currentUser: currentUser,
                        isPemilik: isPemilik,
                        userMap: userMap,
                      ),
                    ),
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _buildApprovalQueueColumn(
                      theme,
                      pendingApprovalsAsync: pendingApprovalsAsync,
                      currentUser: currentUser,
                      isPemilik: isPemilik,
                      userMap: userMap,
                    ),
                    const SizedBox(height: AppTokens.spaceLg),
                    _buildUsersColumn(
                      theme,
                      allUsersAsync: allUsersAsync,
                      currentUser: currentUser,
                      isPemilik: isPemilik,
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildUsersColumn(
    ThemeData theme, {
    required AsyncValue<List<PenggunaRow>> allUsersAsync,
    required PenggunaRow? currentUser,
    required bool isPemilik,
  }) {
    final users = allUsersAsync.valueOrNull ?? const <PenggunaRow>[];
    final activeCount = users.where((u) => u.aktif).length;
    final inactiveCount = users.length - activeCount;

    return TactileCard(
      backgroundColor: AppTokens.surface,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Daftar Pengguna & PIN Petugas',
                      style: (theme.textTheme.titleMedium ??
                              const TextStyle(fontSize: 16))
                          .copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isPemilik
                          ? 'Kelola PIN masuk dan status aktif petugas apotek.'
                          : 'Hanya Pemilik yang dapat menambah petugas atau mengganti PIN.',
                      style: (theme.textTheme.bodySmall ??
                              const TextStyle(fontSize: 12))
                          .copyWith(color: AppTokens.inkMuted),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),

          // 3 Kotak Ringkasan Nyata
          Row(
            children: <Widget>[
              Expanded(
                child: _SummaryMiniBox(
                  label: 'Total Akun',
                  value: users.length,
                  fillColor: AppTokens.skySoft,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SummaryMiniBox(
                  label: 'Petugas Aktif',
                  value: activeCount,
                  fillColor: AppTokens.mintSoft,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SummaryMiniBox(
                  label: 'Nonaktif',
                  value: inactiveCount,
                  fillColor:
                      inactiveCount > 0 ? AppTokens.roseSoft : AppTokens.paper,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),

          allUsersAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppTokens.primary,
                ),
              ),
            ),
            error: (err, _) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTokens.roseSoft,
                borderRadius: AppTokens.controlBorderRadius,
                border: Border.all(color: AppTokens.danger, width: 1.5),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.error_outline_rounded,
                    color: AppTokens.dangerText,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Gagal memuat daftar pengguna dari database lokal.',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.dangerText,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => ref.invalidate(allUsersProvider),
                    child: const Text('Ulangi'),
                  ),
                ],
              ),
            ),
            data: (rows) {
              if (rows.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(AppTokens.spaceMd),
                  decoration: BoxDecoration(
                    color: AppTokens.paper,
                    borderRadius: AppTokens.controlBorderRadius,
                    border: Border.all(color: AppTokens.ink, width: 1.4),
                  ),
                  child: const Text(
                    'Belum ada akun pengguna yang terdaftar.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppTokens.inkMuted,
                    ),
                  ),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (var i = 0; i < rows.length; i++) ...<Widget>[
                    if (i > 0) const SizedBox(height: 10),
                    _UserAccountTile(
                      user: rows[i],
                      index: i,
                      isSelf: currentUser?.id == rows[i].id,
                      canManage: isPemilik && currentUser != null,
                      isBusy: _busyUserIds.contains(rows[i].id),
                      onChangePin: currentUser == null
                          ? null
                          : () => _openGantiPinDialog(
                                actor: currentUser,
                                target: rows[i],
                              ),
                      onToggleActive: currentUser == null
                          ? null
                          : () => _toggleStatusAktif(
                                actor: currentUser,
                                target: rows[i],
                              ),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildApprovalQueueColumn(
    ThemeData theme, {
    required AsyncValue<List<PersetujuanRow>> pendingApprovalsAsync,
    required PenggunaRow? currentUser,
    required bool isPemilik,
    required Map<String, PenggunaRow> userMap,
  }) {
    final pendingList =
        pendingApprovalsAsync.valueOrNull ?? const <PersetujuanRow>[];

    return TactileCard(
      backgroundColor: AppTokens.surface,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Antrean Persetujuan Pemilik',
                      style: (theme.textTheme.titleMedium ??
                              const TextStyle(fontSize: 16))
                          .copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Permintaan penghapusan obat atau supplier PBF oleh pegawai.',
                      style: (theme.textTheme.bodySmall ??
                              const TextStyle(fontSize: 12))
                          .copyWith(color: AppTokens.inkMuted),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: pendingList.isNotEmpty
                      ? AppTokens.roseSoft
                      : AppTokens.mintSoft,
                  borderRadius: AppTokens.pillBorderRadius,
                  border: Border.all(color: AppTokens.ink, width: 1.5),
                ),
                child: Text(
                  pendingList.isNotEmpty
                      ? '${pendingList.length} Menunggu'
                      : '0 Menunggu',
                  style: AppTokens.tabularStyle(
                    TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                      color: pendingList.isNotEmpty
                          ? AppTokens.crimson
                          : AppTokens.teal,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.spaceMd),

          if (!isPemilik) ...<Widget>[
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTokens.butterSoft,
                borderRadius: AppTokens.controlBorderRadius,
                border: Border.all(color: AppTokens.ink, width: 1.4),
              ),
              child: const Row(
                children: <Widget>[
                  Icon(
                    Icons.lock_person_outlined,
                    size: 19,
                    color: AppTokens.amber,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Anda masuk sebagai Pegawai. Keputusan Setujui atau Tolak hanya aktif saat Pemilik masuk.',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
          ],

          pendingApprovalsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppTokens.primary,
                ),
              ),
            ),
            error: (err, _) => Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppTokens.roseSoft,
                borderRadius: AppTokens.controlBorderRadius,
                border: Border.all(color: AppTokens.danger, width: 1.5),
              ),
              child: Row(
                children: <Widget>[
                  const Icon(
                    Icons.error_outline_rounded,
                    color: AppTokens.dangerText,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Gagal membaca antrean persetujuan lokal.',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.dangerText,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () =>
                        ref.invalidate(pendingPersetujuansProvider),
                    child: const Text('Ulangi'),
                  ),
                ],
              ),
            ),
            data: (items) {
              if (items.isEmpty) {
                return Container(
                  padding: const EdgeInsets.all(AppTokens.spaceLg),
                  decoration: BoxDecoration(
                    color: AppTokens.mintSoft,
                    borderRadius: AppTokens.controlBorderRadius,
                    border: Border.all(color: AppTokens.ink, width: 1.5),
                  ),
                  child: const Row(
                    children: <Widget>[
                      Icon(
                        Icons.verified_outlined,
                        color: AppTokens.teal,
                        size: 24,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              'Tidak Ada Permintaan Menunggu',
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                                color: AppTokens.ink,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Seluruh permintaan penghapusan data master sudah selesai ditinjau.',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: AppTokens.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  for (var i = 0; i < items.length; i++) ...<Widget>[
                    if (i > 0) const SizedBox(height: 12),
                    _PersetujuanQueueCard(
                      item: items[i],
                      snapshot: _decodeSnapshotMap(items[i].dataJson),
                      requesterName:
                          userMap[items[i].dimintaOleh]?.nama ?? 'Pegawai',
                      isPemilik: isPemilik && currentUser != null,
                      isBusy: _busyPersetujuanIds.contains(items[i].id),
                      onApproveAndDelete: currentUser == null
                          ? null
                          : () => _decidePersetujuan(
                                ownerActor: currentUser,
                                item: items[i],
                                approveAndDelete: true,
                              ),
                      onReject: currentUser == null
                          ? null
                          : () => _decidePersetujuan(
                                ownerActor: currentUser,
                                item: items[i],
                                approveAndDelete: false,
                              ),
                    ),
                  ],
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SummaryMiniBox extends StatelessWidget {
  const _SummaryMiniBox({
    required this.label,
    required this.value,
    required this.fillColor,
  });

  final String label;
  final int value;
  final Color fillColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTokens.ink, width: 1.5),
      ),
      child: Column(
        children: <Widget>[
          Text(
            RupiahUtils.format(value, pakaiSimbol: false),
            style: AppTokens.tabularStyle(
              const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppTokens.ink,
                height: 1.1,
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: AppTokens.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _UserAccountTile extends StatelessWidget {
  const _UserAccountTile({
    required this.user,
    required this.index,
    required this.isSelf,
    required this.canManage,
    required this.isBusy,
    this.onChangePin,
    this.onToggleActive,
  });

  final PenggunaRow user;
  final int index;
  final bool isSelf;
  final bool canManage;
  final bool isBusy;
  final VoidCallback? onChangePin;
  final VoidCallback? onToggleActive;

  static String _initialsOf(String rawName) {
    final parts = rawName
        .trim()
        .split(RegExp(r'\s+'))
        .where((p) => p.isNotEmpty)
        .toList(growable: false);
    if (parts.isEmpty) return 'AP';
    if (parts.length == 1) {
      final word = parts.first.toUpperCase();
      return word.length >= 2 ? word.substring(0, 2) : word;
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final isOwnerRole = user.peran == PeranPengguna.pemilik.kode;
    final avatarFill = !user.aktif
        ? AppTokens.canvasSubtle
        : (isOwnerRole
              ? AppTokens.peach
              : (index.isEven ? AppTokens.mint : AppTokens.sky));

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: user.aktif ? AppTokens.paper : AppTokens.canvasSubtle,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTokens.ink,
          width: 1.6,
        ),
        boxShadow: user.aktif ? AppTokens.tactileShadowSm : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: avatarFill,
                  borderRadius: BorderRadius.circular(11),
                  border: Border.all(color: AppTokens.ink, width: 1.6),
                ),
                alignment: Alignment.center,
                child: Text(
                  _initialsOf(user.nama),
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
              ),
              const SizedBox(width: 12),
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
                          user.nama,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: AppTokens.ink,
                          ),
                        ),
                        if (isSelf)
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
                              'Sedang Masuk',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: AppTokens.ink,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: <Widget>[
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: isOwnerRole
                                ? AppTokens.peachSoft
                                : AppTokens.mintSoft,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: AppTokens.ink,
                              width: 1.2,
                            ),
                          ),
                          child: Text(
                            isOwnerRole ? 'Pemilik' : 'Pegawai',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: isOwnerRole
                                  ? AppTokens.terracotta
                                  : AppTokens.teal,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: user.aktif
                                ? AppTokens.mintSoft
                                : AppTokens.roseSoft,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: AppTokens.ink,
                              width: 1.2,
                            ),
                          ),
                          child: Text(
                            user.aktif ? 'Aktif' : 'Nonaktif',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: user.aktif
                                  ? AppTokens.teal
                                  : AppTokens.crimson,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (canManage) ...<Widget>[
            const SizedBox(height: 12),
            const Divider(height: 1, color: AppTokens.borderSubtle),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: <Widget>[
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(48, 44),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  onPressed: isBusy ? null : onChangePin,
                  icon: const Icon(Icons.password_rounded, size: 16),
                  label: const Text(
                    'Ganti PIN',
                    style: TextStyle(fontSize: 12.5),
                  ),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(48, 44),
                    backgroundColor: user.aktif
                        ? AppTokens.roseSoft
                        : AppTokens.mintSoft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                  ),
                  onPressed: isBusy ? null : onToggleActive,
                  icon: Icon(
                    user.aktif
                        ? Icons.person_off_outlined
                        : Icons.check_circle_outline_rounded,
                    size: 16,
                    color: user.aktif ? AppTokens.crimson : AppTokens.teal,
                  ),
                  label: Text(
                    isBusy
                        ? 'Memproses...'
                        : (user.aktif ? 'Nonaktifkan' : 'Aktifkan'),
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w800,
                      color: user.aktif ? AppTokens.crimson : AppTokens.teal,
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
}

class _PersetujuanQueueCard extends StatelessWidget {
  const _PersetujuanQueueCard({
    required this.item,
    required this.snapshot,
    required this.requesterName,
    required this.isPemilik,
    required this.isBusy,
    this.onApproveAndDelete,
    this.onReject,
  });

  final PersetujuanRow item;
  final Map<String, dynamic> snapshot;
  final String requesterName;
  final bool isPemilik;
  final bool isBusy;
  final VoidCallback? onApproveAndDelete;
  final VoidCallback? onReject;

  static String _formatWaktu(DateTime utcTime) {
    final local = utcTime.toLocal();
    final dd = local.day.toString().padLeft(2, '0');
    final mm = local.month.toString().padLeft(2, '0');
    final hh = local.hour.toString().padLeft(2, '0');
    final min = local.minute.toString().padLeft(2, '0');
    return '$dd/$mm/${local.year} $hh:$min';
  }

  @override
  Widget build(BuildContext context) {
    final isProduk = item.tabelTarget == 'produk';
    final isSupplier = item.tabelTarget == 'supplier';
    final targetBadgeLabel = isProduk
        ? 'HAPUS OBAT'
        : (isSupplier ? 'HAPUS SUPPLIER' : item.jenis.toUpperCase());

    final targetTitle =
        snapshot['nama']?.toString() ?? 'Data Master (${item.refId})';
    final barcode = snapshot['barcode']?.toString();
    final noWa = snapshot['no_wa']?.toString();
    final hargaJualRaw = snapshot['harga_jual'];
    final hargaJual = hargaJualRaw is int
        ? hargaJualRaw
        : int.tryParse(hargaJualRaw?.toString() ?? '');

    final detailParts = <String>[
      if (barcode != null && barcode.trim().isNotEmpty) 'Barcode: $barcode',
      if (hargaJual != null && hargaJual > 0)
        'Harga: ${RupiahUtils.format(hargaJual)}',
      if (noWa != null && noWa.trim().isNotEmpty) 'WA: $noWa',
    ];

    final alasanText = (item.alasan != null && item.alasan!.trim().isNotEmpty)
        ? item.alasan!.trim()
        : 'Tidak ada catatan alasan dari petugas.';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTokens.roseSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppTokens.ink,
          width: AppTokens.tactileBorderWidth,
        ),
        boxShadow: AppTokens.tactileShadowSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppTokens.ink,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  targetBadgeLabel,
                  style: const TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                _formatWaktu(item.createdAt),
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
            targetTitle,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppTokens.ink,
            ),
          ),
          if (detailParts.isNotEmpty) ...<Widget>[
            const SizedBox(height: 2),
            Text(
              detailParts.join(' · '),
              style: AppTokens.tabularStyle(
                const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.inkMuted,
                ),
              ),
            ),
          ],
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppTokens.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppTokens.ink, width: 1.3),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'Diminta oleh: $requesterName',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Alasan: $alasanText',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppTokens.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (isPemilik)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.end,
              children: <Widget>[
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(48, 44),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                  ),
                  onPressed: isBusy ? null : onReject,
                  icon: const Icon(Icons.close_rounded, size: 17),
                  label: const Text('Tolak'),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: AppTokens.controlBorderRadius,
                    boxShadow: isBusy ? null : AppTokens.tactileShadowSm,
                  ),
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(64, 44),
                      backgroundColor: AppTokens.danger,
                      foregroundColor: Colors.white,
                      iconColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                    ),
                    onPressed: isBusy ? null : onApproveAndDelete,
                    icon: isBusy
                        ? const SizedBox(
                            width: 15,
                            height: 15,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Icon(Icons.check_rounded, size: 18),
                    label: Text(
                      isBusy ? 'Memproses...' : 'Setujui & Hapus',
                    ),
                  ),
                ),
              ],
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppTokens.butterSoft,
                  borderRadius: AppTokens.pillBorderRadius,
                  border: Border.all(color: AppTokens.ink, width: 1.3),
                ),
                child: const Text(
                  'Menunggu Konfirmasi Pemilik',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: AppTokens.amber,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TambahPenggunaDialog extends ConsumerStatefulWidget {
  const _TambahPenggunaDialog({
    required this.actor,
    required this.outletId,
  });

  final PenggunaRow actor;
  final String outletId;

  @override
  ConsumerState<_TambahPenggunaDialog> createState() =>
      _TambahPenggunaDialogState();
}

class _TambahPenggunaDialogState extends ConsumerState<_TambahPenggunaDialog> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  final TextEditingController _konfirmasiPinController =
      TextEditingController();

  PeranPengguna _peran = PeranPengguna.pegawai;
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _namaController.dispose();
    _pinController.dispose();
    _konfirmasiPinController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    final nama = _namaController.text.trim();
    final pin = _pinController.text.trim();
    final konfirmasi = _konfirmasiPinController.text.trim();

    if (nama.isEmpty) {
      setState(() {
        _errorMessage = 'Nama lengkap petugas wajib diisi.';
      });
      return;
    }
    if (!PinHasher.isValidFormat(pin)) {
      setState(() {
        _errorMessage = 'PIN wajib terdiri dari 4 sampai 6 digit angka.';
      });
      return;
    }
    if (pin != konfirmasi) {
      setState(() {
        _errorMessage = 'Konfirmasi PIN belum sama dengan PIN baru.';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      final created = await ref.read(authRepositoryProvider).createPengguna(
            actor: widget.actor,
            outletId: widget.outletId,
            nama: nama,
            peran: _peran,
            pin: pin,
          );
      if (!mounted) return;
      Navigator.of(context).pop(created);
    } on ArgumentError catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.message?.toString() ?? 'Input tidak valid.';
      });
    } on StateError catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.message;
      });
    } on Object {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = 'Gagal menyimpan akun petugas baru.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Container(
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: AppTokens.cardBorderRadius,
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
            boxShadow: AppTokens.tactileShadow,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTokens.mint,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: AppTokens.ink, width: 1.6),
                      ),
                      child: const Icon(
                        Icons.person_add_alt_1_rounded,
                        color: AppTokens.ink,
                        size: 21,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Tambah Petugas Baru',
                        style: (theme.textTheme.titleLarge ??
                                const TextStyle(fontSize: 18))
                            .copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppTokens.ink,
                            ),
                      ),
                    ),
                    IconButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),

                const Text(
                  'Nama Petugas',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _namaController,
                  enabled: !_isSubmitting,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    hintText: 'Contoh: Siti Rahma',
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                const Text(
                  'Peran Akses',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _RoleSelectButton(
                        label: 'Pegawai',
                        isSelected: _peran == PeranPengguna.pegawai,
                        selectedFill: AppTokens.mintSoft,
                        onTap: _isSubmitting
                            ? null
                            : () => setState(() {
                                  _peran = PeranPengguna.pegawai;
                                }),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _RoleSelectButton(
                        label: 'Pemilik',
                        isSelected: _peran == PeranPengguna.pemilik,
                        selectedFill: AppTokens.peachSoft,
                        onTap: _isSubmitting
                            ? null
                            : () => setState(() {
                                  _peran = PeranPengguna.pemilik;
                                }),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),

                const Text(
                  'PIN Masuk (4-6 Digit Angka)',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _pinController,
                  enabled: !_isSubmitting,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    hintText: 'Masukkan 4 sampai 6 digit angka',
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                const Text(
                  'Ulangi PIN Masuk',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _konfirmasiPinController,
                  enabled: !_isSubmitting,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    hintText: 'Ketik ulang PIN yang sama',
                  ),
                ),

                if (_errorMessage != null) ...<Widget>[
                  const SizedBox(height: AppTokens.spaceSm),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTokens.roseSoft,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTokens.danger, width: 1.4),
                    ),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.dangerText,
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 10,
                  runSpacing: 8,
                  children: <Widget>[
                    OutlinedButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(),
                      child: const Text('Batal'),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: AppTokens.controlBorderRadius,
                        boxShadow:
                            _isSubmitting ? null : AppTokens.tactileShadowSm,
                      ),
                      child: FilledButton.icon(
                        onPressed: _isSubmitting ? null : _submit,
                        icon: const Icon(Icons.check_rounded, size: 18),
                        label: Text(
                          _isSubmitting ? 'Menyimpan...' : 'Simpan Petugas',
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

class _GantiPinDialog extends ConsumerStatefulWidget {
  const _GantiPinDialog({
    required this.actor,
    required this.target,
  });

  final PenggunaRow actor;
  final PenggunaRow target;

  @override
  ConsumerState<_GantiPinDialog> createState() => _GantiPinDialogState();
}

class _GantiPinDialogState extends ConsumerState<_GantiPinDialog> {
  final TextEditingController _pinBaruController = TextEditingController();
  final TextEditingController _konfirmasiController = TextEditingController();

  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _pinBaruController.dispose();
    _konfirmasiController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_isSubmitting) return;

    final pin = _pinBaruController.text.trim();
    final konfirmasi = _konfirmasiController.text.trim();

    if (!PinHasher.isValidFormat(pin)) {
      setState(() {
        _errorMessage = 'PIN baru wajib terdiri dari 4 sampai 6 digit angka.';
      });
      return;
    }
    if (pin != konfirmasi) {
      setState(() {
        _errorMessage = 'Konfirmasi PIN belum cocok dengan PIN baru.';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    try {
      await ref.read(authRepositoryProvider).updatePinOrStatus(
            actor: widget.actor,
            targetPenggunaId: widget.target.id,
            newPin: pin,
          );
      if (!mounted) return;
      Navigator.of(context).pop(true);
    } on ArgumentError catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.message?.toString() ?? 'Format PIN tidak valid.';
      });
    } on StateError catch (e) {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = e.message;
      });
    } on Object {
      if (!mounted) return;
      setState(() {
        _isSubmitting = false;
        _errorMessage = 'Gagal memperbarui PIN pengguna.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      backgroundColor: Colors.transparent,
      elevation: 0,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Container(
          decoration: BoxDecoration(
            color: AppTokens.surface,
            borderRadius: AppTokens.cardBorderRadius,
            border: Border.all(
              color: AppTokens.ink,
              width: AppTokens.tactileBorderWidth,
            ),
            boxShadow: AppTokens.tactileShadow,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppTokens.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppTokens.sky,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(color: AppTokens.ink, width: 1.6),
                      ),
                      child: const Icon(
                        Icons.password_rounded,
                        color: AppTokens.ink,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Ganti PIN Petugas',
                            style: (theme.textTheme.titleMedium ??
                                    const TextStyle(fontSize: 17))
                                .copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppTokens.ink,
                                ),
                          ),
                          Text(
                            widget.target.nama,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: AppTokens.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      icon: const Icon(Icons.close_rounded, size: 20),
                    ),
                  ],
                ),
                const SizedBox(height: AppTokens.spaceMd),

                const Text(
                  'PIN Baru (4-6 Digit Angka)',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _pinBaruController,
                  enabled: !_isSubmitting,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    hintText: 'Masukkan 4 sampai 6 digit angka',
                  ),
                ),
                const SizedBox(height: AppTokens.spaceMd),

                const Text(
                  'Ulangi PIN Baru',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTokens.ink,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _konfirmasiController,
                  enabled: !_isSubmitting,
                  obscureText: true,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _submit(),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  decoration: const InputDecoration(
                    hintText: 'Ketik ulang PIN baru',
                  ),
                ),

                if (_errorMessage != null) ...<Widget>[
                  const SizedBox(height: AppTokens.spaceSm),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTokens.roseSoft,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: AppTokens.danger, width: 1.4),
                    ),
                    child: Text(
                      _errorMessage!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTokens.dangerText,
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: AppTokens.spaceLg),
                Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 10,
                  runSpacing: 8,
                  children: <Widget>[
                    OutlinedButton(
                      onPressed: _isSubmitting
                          ? null
                          : () => Navigator.of(context).pop(false),
                      child: const Text('Batal'),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: AppTokens.controlBorderRadius,
                        boxShadow:
                            _isSubmitting ? null : AppTokens.tactileShadowSm,
                      ),
                      child: FilledButton.icon(
                        onPressed: _isSubmitting ? null : _submit,
                        icon: const Icon(Icons.save_outlined, size: 18),
                        label: Text(
                          _isSubmitting ? 'Menyimpan...' : 'Simpan PIN Baru',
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

class _RoleSelectButton extends StatelessWidget {
  const _RoleSelectButton({
    required this.label,
    required this.isSelected,
    required this.selectedFill,
    this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color selectedFill;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? selectedFill : AppTokens.paper,
      shape: RoundedRectangleBorder(
        borderRadius: AppTokens.controlBorderRadius,
        side: BorderSide(
          color: AppTokens.ink,
          width: isSelected ? 2.0 : 1.4,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: AppTokens.controlBorderRadius,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 46),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(
                  isSelected
                      ? Icons.radio_button_checked_rounded
                      : Icons.radio_button_off_rounded,
                  size: 18,
                  color: AppTokens.ink,
                ),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight:
                        isSelected ? FontWeight.w800 : FontWeight.w700,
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
