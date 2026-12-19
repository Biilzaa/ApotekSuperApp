import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../auth/data/auth_repository.dart';
import 'produk_repository.dart';

export 'produk_repository.dart' show DeleteMasterOutcome, DeleteMasterStatus;

/// Repositori master supplier / Pedagang Besar Farmasi (PBF).
class SupplierRepository {
  SupplierRepository(this._db, [AuthRepository? authRepository])
      : _authRepository = authRepository ?? AuthRepository(_db);

  final AppDatabase _db;
  final AuthRepository _authRepository;
  static const Uuid _uuid = Uuid();

  /// Memantau daftar supplier aktif (`deletedAt == null`), difilter berdasarkan
  /// nama, nomor WhatsApp, atau alamat, diurutkan berdasarkan nama A-Z.
  Stream<List<SupplierRow>> watchSuppliers({
    required String outletId,
    String query = '',
  }) {
    final normalizedQuery = query.trim().toLowerCase();
    final stmt = _db.select(_db.suppliers)
      ..where((s) => s.outletId.equals(outletId) & s.deletedAt.isNull());

    return stmt.watch().map((rows) {
      final filtered = normalizedQuery.isEmpty
          ? List<SupplierRow>.of(rows)
          : rows.where((s) {
              final matchNama = s.nama.toLowerCase().contains(normalizedQuery);
              final matchWa =
                  (s.noWa ?? '').toLowerCase().contains(normalizedQuery);
              final matchAlamat =
                  (s.alamat ?? '').toLowerCase().contains(normalizedQuery);
              return matchNama || matchWa || matchAlamat;
            }).toList();

      filtered.sort(
        (a, b) => a.nama.toLowerCase().compareTo(b.nama.toLowerCase()),
      );
      return filtered;
    });
  }

  /// Menambahkan supplier / PBF baru beserta pencatatan `outbox` dan `log_aktivitas`.
  Future<SupplierRow> createSupplier({
    required String outletId,
    required PenggunaRow actor,
    required String nama,
    String? noWa,
    int terminHari = 0,
    String? alamat,
    String? catatan,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw ArgumentError.value(
        nama,
        'nama',
        'Nama supplier tidak boleh kosong',
      );
    }
    if (terminHari < 0) {
      throw ArgumentError.value(
        terminHari,
        'terminHari',
        'Termin hari tidak boleh negatif',
      );
    }

    final id = _uuid.v4();
    final now = DateTime.now().toUtc();
    final row = SupplierRow(
      id: id,
      outletId: outletId,
      nama: cleanNama,
      noWa: _nullIfBlank(noWa),
      terminHari: terminHari,
      alamat: _nullIfBlank(alamat),
      catatan: _nullIfBlank(catatan),
      createdBy: actor.id,
      createdAt: now,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<SupplierRow>(
      outletId: outletId,
      tabel: 'supplier',
      recordId: id,
      op: 'upsert',
      payload: _supplierPayload(row),
      penggunaId: actor.id,
      logAksi: 'tambah_supplier',
      action: () async {
        await _db.into(_db.suppliers).insert(
              SuppliersCompanion.insert(
                id: row.id,
                outletId: row.outletId,
                nama: row.nama,
                noWa: Value(row.noWa),
                terminHari: Value(row.terminHari),
                alamat: Value(row.alamat),
                catatan: Value(row.catatan),
                createdBy: Value(row.createdBy),
                createdAt: row.createdAt,
                updatedAt: row.updatedAt,
              ),
            );
        return row;
      },
    );
  }

  /// Memperbarui data master supplier beserta pencatatan `outbox` dan `log_aktivitas`.
  Future<SupplierRow> updateSupplier({
    required String id,
    required PenggunaRow actor,
    required String nama,
    String? noWa,
    int terminHari = 0,
    String? alamat,
    String? catatan,
  }) async {
    final cleanNama = nama.trim();
    if (cleanNama.isEmpty) {
      throw ArgumentError.value(
        nama,
        'nama',
        'Nama supplier tidak boleh kosong',
      );
    }
    if (terminHari < 0) {
      throw ArgumentError.value(
        terminHari,
        'terminHari',
        'Termin hari tidak boleh negatif',
      );
    }

    final lama = await (_db.select(_db.suppliers)
          ..where(
            (s) =>
                s.id.equals(id) &
                s.outletId.equals(actor.outletId) &
                s.deletedAt.isNull(),
          ))
        .getSingleOrNull();

    if (lama == null) {
      throw StateError('Supplier tidak ditemukan atau sudah dihapus');
    }

    final now = DateTime.now().toUtc();
    final updated = SupplierRow(
      id: lama.id,
      outletId: lama.outletId,
      nama: cleanNama,
      noWa: _nullIfBlank(noWa),
      terminHari: terminHari,
      alamat: _nullIfBlank(alamat),
      catatan: _nullIfBlank(catatan),
      createdBy: lama.createdBy,
      createdAt: lama.createdAt,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<SupplierRow>(
      outletId: lama.outletId,
      tabel: 'supplier',
      recordId: lama.id,
      op: 'upsert',
      payload: _supplierPayload(updated),
      penggunaId: actor.id,
      logAksi: 'ubah_supplier',
      sebelum: _supplierPayload(lama),
      action: () async {
        await (_db.update(_db.suppliers)..where((s) => s.id.equals(lama.id)))
            .write(
          SuppliersCompanion(
            nama: Value(updated.nama),
            noWa: Value(updated.noWa),
            terminHari: Value(updated.terminHari),
            alamat: Value(updated.alamat),
            catatan: Value(updated.catatan),
            updatedAt: Value(updated.updatedAt),
          ),
        );
        return updated;
      },
    );
  }

  /// Menghapus master supplier (soft-delete) yang wajib melalui mekanisme `persetujuan`:
  /// - Langsung disetujui & dihapus bila [actor] adalah pemilik atau [ownerPin] valid.
  /// - Dicatat berstatus `menunggu` (data belum dihapus) bila [actor] pegawai tanpa [ownerPin].
  Future<DeleteMasterOutcome> deleteSupplier({
    required String id,
    required PenggunaRow actor,
    String? ownerPin,
    String? alasan,
  }) async {
    if (!actor.aktif || actor.deletedAt != null) {
      throw StateError('Akun pengguna tidak aktif');
    }

    final target = await (_db.select(_db.suppliers)
          ..where(
            (s) =>
                s.id.equals(id) &
                s.outletId.equals(actor.outletId) &
                s.deletedAt.isNull(),
          ))
        .getSingleOrNull();

    if (target == null) {
      throw StateError('Supplier tidak ditemukan atau sudah dihapus');
    }

    PenggunaRow? approver;
    if (actor.peran == PeranPengguna.pemilik.kode) {
      approver = actor;
    } else if (ownerPin != null && ownerPin.isNotEmpty) {
      approver = await _authRepository.verifyOwnerPin(
        outletId: target.outletId,
        ownerPin: ownerPin,
      );
      if (approver == null) {
        throw ArgumentError('PIN Pemilik tidak sesuai');
      }
    }

    final cleanAlasan = _nullIfBlank(alasan);
    final persetujuanId = _uuid.v4();
    final now = DateTime.now().toUtc();
    final snapshotData = <String, dynamic>{
      'id': target.id,
      'nama': target.nama,
      'no_wa': target.noWa,
      'termin_hari': target.terminHari,
    };

    if (approver != null) {
      final resolvedApprover = approver;
      return _db.transaction<DeleteMasterOutcome>(() async {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: persetujuanId,
                outletId: target.outletId,
                jenis: JenisPersetujuan.hapusMaster.kode,
                tabelTarget: const Value('supplier'),
                refId: target.id,
                dataJson: jsonEncode(snapshotData),
                alasan: Value(cleanAlasan),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.disetujui.kode,
                diputusOleh: Value(resolvedApprover.id),
                diputusPada: Value(now),
                metode: const Value('pin'),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        final persetujuanPayload = <String, dynamic>{
          'id': persetujuanId,
          'outlet_id': target.outletId,
          'jenis': JenisPersetujuan.hapusMaster.kode,
          'tabel_target': 'supplier',
          'ref_id': target.id,
          'data_json': snapshotData,
          'alasan': cleanAlasan,
          'diminta_oleh': actor.id,
          'status': StatusPersetujuan.disetujui.kode,
          'diputus_oleh': resolvedApprover.id,
          'diputus_pada': now.toIso8601String(),
          'metode': 'pin',
          'created_by': actor.id,
          'created_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
          'deleted_at': null,
        };

        await _db.into(_db.outboxs).insert(
              OutboxsCompanion.insert(
                id: _uuid.v4(),
                outletId: target.outletId,
                tabel: 'persetujuan',
                recordId: persetujuanId,
                op: 'upsert',
                payloadJson: jsonEncode(persetujuanPayload),
                percobaan: const Value(0),
                status: const Value('menunggu'),
                createdAt: now,
              ),
            );

        await (_db.update(_db.suppliers)..where((s) => s.id.equals(target.id)))
            .write(
          SuppliersCompanion(
            deletedAt: Value(now),
            updatedAt: Value(now),
          ),
        );

        final softDeletePayload = <String, dynamic>{
          'id': target.id,
          'outlet_id': target.outletId,
          'deleted_at': now.toIso8601String(),
          'updated_at': now.toIso8601String(),
        };

        await _db.into(_db.outboxs).insert(
              OutboxsCompanion.insert(
                id: _uuid.v4(),
                outletId: target.outletId,
                tabel: 'supplier',
                recordId: target.id,
                op: 'soft_delete',
                payloadJson: jsonEncode(softDeletePayload),
                percobaan: const Value(0),
                status: const Value('menunggu'),
                createdAt: now,
              ),
            );

        await _db.into(_db.logAktivitass).insert(
              LogAktivitassCompanion.insert(
                id: _uuid.v4(),
                outletId: target.outletId,
                penggunaId: actor.id,
                aksi: 'hapus_supplier',
                tabel: 'supplier',
                refId: target.id,
                sebelumJson: Value(jsonEncode(_supplierPayload(target))),
                sesudahJson: Value(
                  jsonEncode(<String, dynamic>{
                    ...softDeletePayload,
                    'persetujuan_id': persetujuanId,
                    'diputus_oleh': resolvedApprover.id,
                    'metode': 'pin',
                  }),
                ),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        return DeleteMasterOutcome(
          status: DeleteMasterStatus.deletedImmediately,
          persetujuanId: persetujuanId,
          message: 'Supplier "${target.nama}" berhasil dihapus.',
        );
      });
    }

    final pendingPayload = <String, dynamic>{
      'id': persetujuanId,
      'outlet_id': target.outletId,
      'jenis': JenisPersetujuan.hapusMaster.kode,
      'tabel_target': 'supplier',
      'ref_id': target.id,
      'data_json': snapshotData,
      'alasan': cleanAlasan,
      'diminta_oleh': actor.id,
      'status': StatusPersetujuan.menunggu.kode,
      'diputus_oleh': null,
      'diputus_pada': null,
      'metode': null,
      'created_by': actor.id,
      'created_at': now.toIso8601String(),
      'updated_at': now.toIso8601String(),
      'deleted_at': null,
    };

    return _db.writeWithOutbox<DeleteMasterOutcome>(
      outletId: target.outletId,
      tabel: 'persetujuan',
      recordId: persetujuanId,
      op: 'upsert',
      payload: pendingPayload,
      penggunaId: actor.id,
      logAksi: 'minta_hapus_supplier',
      action: () async {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: persetujuanId,
                outletId: target.outletId,
                jenis: JenisPersetujuan.hapusMaster.kode,
                tabelTarget: const Value('supplier'),
                refId: target.id,
                dataJson: jsonEncode(snapshotData),
                alasan: Value(cleanAlasan),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.menunggu.kode,
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        return DeleteMasterOutcome(
          status: DeleteMasterStatus.pendingOwnerApproval,
          persetujuanId: persetujuanId,
          message:
              'Permintaan hapus "${target.nama}" dikirim untuk menunggu persetujuan pemilik.',
        );
      },
    );
  }

  static String? _nullIfBlank(String? value) {
    if (value == null) return null;
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }

  static Map<String, dynamic> _supplierPayload(SupplierRow row) {
    return <String, dynamic>{
      'id': row.id,
      'outlet_id': row.outletId,
      'nama': row.nama,
      'no_wa': row.noWa,
      'termin_hari': row.terminHari,
      'alamat': row.alamat,
      'catatan': row.catatan,
      'created_by': row.createdBy,
      'created_at': row.createdAt.toUtc().toIso8601String(),
      'updated_at': row.updatedAt.toUtc().toIso8601String(),
      'deleted_at': row.deletedAt?.toUtc().toIso8601String(),
    };
  }
}
