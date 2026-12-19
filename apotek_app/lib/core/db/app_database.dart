import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:uuid/uuid.dart';

import 'tables.dart';

export 'tables.dart';

part 'app_database.g.dart';

/// Database SQLite lokal utama Apotek SuperApp (offline-first).
@DriftDatabase(
  tables: <Type>[
    Outlets,
    Penggunas,
    Pengaturans,
    Suppliers,
    Produks,
    Batchs,
    MutasiStoks,
    PurchaseOrders,
    PoItems,
    Penerimaans,
    PenerimaanItems,
    Hutangs,
    Shifts,
    Penjualans,
    PenjualanItems,
    Reseps,
    Pengeluarans,
    StokOpnames,
    OpnameItems,
    Persetujuans,
    LogAktivitass,
    Outboxs,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  factory AppDatabase.forTesting(QueryExecutor executor) =>
      AppDatabase(executor);

  static const Uuid _uuid = Uuid();

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'apotek_superapp_db');
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        beforeOpen: (OpeningDetails details) async {
          await customStatement('PRAGMA foreign_keys = ON;');

          // Invarian append-only mutlak pada mutasi_stoks.
          await customStatement('''
            CREATE TRIGGER IF NOT EXISTS trg_mutasi_stoks_no_update
            BEFORE UPDATE ON mutasi_stoks
            BEGIN
              SELECT RAISE(ABORT, 'mutasi_stoks bersifat append-only dan tidak boleh diubah atau dihapus');
            END;
          ''');

          await customStatement('''
            CREATE TRIGGER IF NOT EXISTS trg_mutasi_stoks_no_delete
            BEFORE DELETE ON mutasi_stoks
            BEGIN
              SELECT RAISE(ABORT, 'mutasi_stoks bersifat append-only dan tidak boleh diubah atau dihapus');
            END;
          ''');

          // Barcode unik per outlet hanya untuk produk aktif yang memiliki barcode.
          await customStatement('''
            CREATE UNIQUE INDEX IF NOT EXISTS idx_produks_outlet_barcode_active
            ON produks(outlet_id, barcode)
            WHERE deleted_at IS NULL AND barcode IS NOT NULL AND barcode != '';
          ''');

          // Indeks performa untuk pola kueri utama (cari obat, FEFO, kartu stok, outbox).
          await customStatement('''
            CREATE INDEX IF NOT EXISTS idx_produks_outlet_nama
            ON produks(outlet_id, nama)
            WHERE deleted_at IS NULL;
          ''');

          await customStatement('''
            CREATE INDEX IF NOT EXISTS idx_batchs_outlet_produk_ed
            ON batchs(outlet_id, produk_id, tgl_ed)
            WHERE deleted_at IS NULL;
          ''');

          await customStatement('''
            CREATE INDEX IF NOT EXISTS idx_mutasi_stoks_outlet_batch
            ON mutasi_stoks(outlet_id, batch_id);
          ''');

          await customStatement('''
            CREATE INDEX IF NOT EXISTS idx_mutasi_stoks_outlet_produk
            ON mutasi_stoks(outlet_id, produk_id, created_at);
          ''');

          await customStatement('''
            CREATE INDEX IF NOT EXISTS idx_outboxs_outlet_status
            ON outboxs(outlet_id, status, created_at);
          ''');

          await customStatement('''
            CREATE INDEX IF NOT EXISTS idx_persetujuans_outlet_status
            ON persetujuans(outlet_id, status, created_at)
            WHERE deleted_at IS NULL;
          ''');
        },
      );

  /// Menjalankan aksi tulis bisnis, pencatatan antrian `outboxs`, dan
  /// pencatatan `logAktivitass` (opsional bila `logAksi` & `penggunaId` diisi)
  /// secara atomik dalam satu transaksi SQLite.
  Future<T> writeWithOutbox<T>({
    required String outletId,
    required String tabel,
    required String recordId,
    required String op,
    required Map<String, dynamic> payload,
    String? penggunaId,
    String? logAksi,
    Map<String, dynamic>? sebelum,
    required Future<T> Function() action,
  }) {
    return transaction<T>(() async {
      final result = await action();
      final now = DateTime.now().toUtc();
      final encodedPayload = _encodeJson(payload);

      await into(outboxs).insert(
        OutboxsCompanion.insert(
          id: _uuid.v4(),
          outletId: outletId,
          tabel: tabel,
          recordId: recordId,
          op: op,
          payloadJson: encodedPayload,
          percobaan: const Value(0),
          status: const Value('menunggu'),
          createdAt: now,
        ),
      );

      if (logAksi != null && penggunaId != null) {
        await into(logAktivitass).insert(
          LogAktivitassCompanion.insert(
            id: _uuid.v4(),
            outletId: outletId,
            penggunaId: penggunaId,
            aksi: logAksi,
            tabel: tabel,
            refId: recordId,
            sebelumJson: Value(sebelum != null ? _encodeJson(sebelum) : null),
            sesudahJson: Value(encodedPayload),
            createdBy: Value(penggunaId),
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      return result;
    });
  }

  /// Memantau jumlah perubahan lokal pada `outboxs` yang belum tersinkron ke cloud.
  Stream<int> watchPendingOutboxCount(String outletId) {
    final countExp = outboxs.id.count();
    final query = selectOnly(outboxs)
      ..addColumns(<Expression<Object>>[countExp])
      ..where(
        outboxs.outletId.equals(outletId) &
            outboxs.syncedAt.isNull() &
            outboxs.status.isNotValue('tersinkron'),
      );
    return query.map((TypedResult row) => row.read(countExp) ?? 0).watchSingle();
  }

  static String _encodeJson(Map<String, dynamic> data) {
    return jsonEncode(
      data,
      toEncodable: (Object? value) {
        if (value is DateTime) {
          return value.toUtc().toIso8601String();
        }
        return value.toString();
      },
    );
  }
}
