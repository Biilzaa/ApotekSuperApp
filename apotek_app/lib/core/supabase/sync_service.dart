import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../db/app_database.dart';
import 'supabase_config.dart';

/// Hasil eksekusi satu siklus sinkronisasi antrean `outboxs`.
class SyncRunResult {
  const SyncRunResult({
    required this.modeOfflineMurni,
    required this.diproses,
    required this.berhasil,
    required this.gagal,
    required this.sisaMenunggu,
    required this.pesan,
  });

  final bool modeOfflineMurni;
  final int diproses;
  final int berhasil;
  final int gagal;
  final int sisaMenunggu;
  final String pesan;
}

/// Layanan sinkronisasi antrean `outboxs` lokal ke Supabase Cloud (`rencana_teknis.md` Bab 2).
///
/// Tetap aman 100% ketika perangkat berjalan tanpa koneksi internet atau saat
/// kredensial cloud belum dihubungkan (mode offline murni).
class SyncOutboxService {
  SyncOutboxService(this._db);

  final AppDatabase _db;

  /// Menjalankan pengiriman antrean perubahan lokal ke cloud bila terkonfigurasi.
  Future<SyncRunResult> pushPendingOutbox({
    required String outletId,
    int batchLimit = 50,
  }) async {
    final pending = await (_db.select(_db.outboxs)
          ..where(
            (o) =>
                o.outletId.equals(outletId) &
                o.syncedAt.isNull() &
                o.status.isNotValue('tersinkron'),
          )
          ..orderBy(<OrderingTerm Function(Outboxs)>[
            (o) => OrderingTerm.asc(o.createdAt),
          ])
          ..limit(batchLimit))
        .get();

    if (!SupabaseConfig.isConfigured) {
      return SyncRunResult(
        modeOfflineMurni: true,
        diproses: 0,
        berhasil: 0,
        gagal: 0,
        sisaMenunggu: pending.length,
        pesan:
            'Data tersimpan aman di perangkat (${pending.length} antrean lokal). Sinkron cloud aktif otomatis setelah akun Supabase dihubungkan.',
      );
    }

    if (pending.isEmpty) {
      return const SyncRunResult(
        modeOfflineMurni: false,
        diproses: 0,
        berhasil: 0,
        gagal: 0,
        sisaMenunggu: 0,
        pesan: 'Seluruh data lokal sudah tersinkron ke cloud.',
      );
    }

    var ok = 0;
    var fail = 0;
    final now = DateTime.now().toUtc();
    final client = Supabase.instance.client;

    for (final item in pending) {
      try {
        final payload = jsonDecode(item.payloadJson);
        await client.rpc<void>(
          'sync_push',
          params: <String, dynamic>{
            'p_outlet_id': item.outletId,
            'p_tabel': item.tabel,
            'p_record_id': item.recordId,
            'p_op': item.op,
            'p_payload': payload,
          },
        );
        await (_db.update(_db.outboxs)..where((o) => o.id.equals(item.id)))
            .write(
          OutboxsCompanion(
            status: const Value('tersinkron'),
            syncedAt: Value(now),
            percobaan: Value(item.percobaan + 1),
            lastError: const Value(null),
          ),
        );
        ok++;
      } on Object catch (e) {
        fail++;
        await (_db.update(_db.outboxs)..where((o) => o.id.equals(item.id)))
            .write(
          OutboxsCompanion(
            percobaan: Value(item.percobaan + 1),
            lastError: Value(e.toString()),
          ),
        );
      }
    }

    return SyncRunResult(
      modeOfflineMurni: false,
      diproses: pending.length,
      berhasil: ok,
      gagal: fail,
      sisaMenunggu: pending.length - ok,
      pesan: fail == 0
          ? 'Berhasil menyinkronkan $ok perubahan ke cloud.'
          : '$ok tersinkron, $fail masih tertunda (akan dicoba ulang saat sinyal stabil).',
    );
  }
}
