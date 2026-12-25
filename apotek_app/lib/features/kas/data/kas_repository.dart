import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/fefo_calculator.dart';
import '../../../core/utils/rupiah_utils.dart';

/// Ringkasan shift kasir beserta perhitungan kas laci real-time (`SOP-01`).
class ShiftSummaryDetail {
  const ShiftSummaryDetail({
    required this.shift,
    required this.petugasBukaNama,
    required this.petugasTutupNama,
    required this.diterimaOlehNama,
    required this.penjualanTunai,
    required this.penjualanQris,
    required this.jumlahTransaksi,
    required this.pengeluaranDariLaci,
  });

  final ShiftRow shift;
  final String petugasBukaNama;
  final String? petugasTutupNama;
  final String? diterimaOlehNama;
  final int penjualanTunai;
  final int penjualanQris;
  final int jumlahTransaksi;
  final int pengeluaranDariLaci;

  bool get isBuka => shift.status == StatusShift.buka.kode;

  int get kasSeharusnyaLive => ShiftKasCalculator.hitungKasSeharusnya(
        modalAwal: shift.modalAwal,
        penjualanTunai: penjualanTunai,
        pengeluaranDariLaci: pengeluaranDariLaci,
        setoran: shift.setoran,
      );
}

/// Rincian catatan pengeluaran kas/rekening termasuk Prive pemilik (`SOP-06`).
class PengeluaranDetail {
  const PengeluaranDetail({
    required this.row,
    required this.petugasNama,
  });

  final PengeluaranRow row;
  final String petugasNama;

  KategoriPengeluaran get kategoriEnum =>
      KategoriPengeluaran.fromKode(row.kategori);
  SumberKas get sumberEnum => SumberKas.fromKode(row.sumber);
}

/// Repositori Minggu 5: Buka & Tutup Shift Kasir, Rekonsiliasi Uang Laci,
/// Serah Terima Shift, Pengeluaran Operasional, dan Prive Pemilik.
class KasRepository {
  KasRepository(this._db);

  final AppDatabase _db;
  static const Uuid _uuid = Uuid();

  /// Memantau daftar seluruh shift (aktif di paling atas, lalu riwayat terbaru)
  /// lengkap dengan perhitungan penjualan tunai, QRIS, dan pengeluaran laci.
  Stream<List<ShiftSummaryDetail>> watchShifts(String outletId) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.shifts,
        _db.penjualans,
        _db.pengeluarans,
        _db.penggunas,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final shifts = await (_db.select(_db.shifts)
            ..where((s) => s.outletId.equals(outletId) & s.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(Shifts)>[
              (s) => OrderingTerm.desc(s.waktuBuka),
            ]))
          .get();
      if (shifts.isEmpty) return const <ShiftSummaryDetail>[];

      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      final sales = await (_db.select(_db.penjualans)
            ..where(
              (p) =>
                  p.outletId.equals(outletId) &
                  p.deletedAt.isNull() &
                  p.status.equals(StatusPenjualan.selesai.kode),
            ))
          .get();
      final expenses = await (_db.select(_db.pengeluarans)
            ..where(
              (e) =>
                  e.outletId.equals(outletId) &
                  e.deletedAt.isNull() &
                  e.sumber.equals(SumberKas.laci.kode),
            ))
          .get();

      final tunaiByShift = <String, int>{};
      final qrisByShift = <String, int>{};
      final trxCountByShift = <String, int>{};
      for (final s in sales) {
        trxCountByShift[s.shiftId] = (trxCountByShift[s.shiftId] ?? 0) + 1;
        if (s.metode == MetodePembayaran.qris.kode) {
          qrisByShift[s.shiftId] = (qrisByShift[s.shiftId] ?? 0) + s.total;
        } else {
          tunaiByShift[s.shiftId] = (tunaiByShift[s.shiftId] ?? 0) + s.total;
        }
      }

      final expLaciByShift = <String, int>{};
      for (final e in expenses) {
        if (e.shiftId != null) {
          expLaciByShift[e.shiftId!] =
              (expLaciByShift[e.shiftId!] ?? 0) + e.jumlah;
        }
      }

      return shifts
          .map(
            (sh) => ShiftSummaryDetail(
              shift: sh,
              petugasBukaNama: users[sh.penggunaBuka] ?? 'Petugas',
              petugasTutupNama:
                  sh.penggunaTutup != null ? users[sh.penggunaTutup!] : null,
              diterimaOlehNama:
                  sh.diterimaOleh != null ? users[sh.diterimaOleh!] : null,
              penjualanTunai: tunaiByShift[sh.id] ?? 0,
              penjualanQris: qrisByShift[sh.id] ?? 0,
              jumlahTransaksi: trxCountByShift[sh.id] ?? 0,
              pengeluaranDariLaci: expLaciByShift[sh.id] ?? 0,
            ),
          )
          .toList();
    });
  }

  /// Membuka shift kasir baru (`SOP-01`). Menolak bila masih ada shift yang belum ditutup.
  Future<ShiftRow> bukaShift({
    required String outletId,
    required PenggunaRow actor,
    int? modalAwal,
  }) async {
    final openShift = await (_db.select(_db.shifts)
          ..where(
            (s) =>
                s.outletId.equals(outletId) &
                s.deletedAt.isNull() &
                s.status.equals(StatusShift.buka.kode),
          )
          ..limit(1))
        .getSingleOrNull();
    if (openShift != null) {
      throw StateError(
        'Masih ada shift yang sedang buka. Tutup shift sebelumnya terlebih dahulu (SOP-01).',
      );
    }

    final peng = await (_db.select(_db.pengaturans)
          ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
          ..limit(1))
        .getSingleOrNull();
    final modal =
        modalAwal ?? peng?.modalLaciDefault ?? AppConstants.defaultModalLaciRupiah;
    if (modal < 0) {
      throw ArgumentError('Modal awal laci tidak boleh negatif.');
    }

    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    final row = ShiftRow(
      id: id,
      outletId: outletId,
      penggunaBuka: actor.id,
      waktuBuka: now,
      modalAwal: modal,
      penggunaTutup: null,
      waktuTutup: null,
      kasFisik: null,
      kasSeharusnya: null,
      setoran: 0,
      selisih: null,
      diterimaOleh: null,
      keterangan: null,
      status: StatusShift.buka.kode,
      createdBy: actor.id,
      createdAt: now,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<ShiftRow>(
      outletId: outletId,
      tabel: 'shift',
      recordId: id,
      op: 'insert',
      payload: <String, dynamic>{
        'id': id,
        'pengguna_buka': actor.id,
        'modal_awal': modal,
        'status': row.status,
      },
      penggunaId: actor.id,
      logAksi: 'buka_shift',
      action: () async {
        await _db.into(_db.shifts).insert(
              ShiftsCompanion.insert(
                id: row.id,
                outletId: outletId,
                penggunaBuka: actor.id,
                waktuBuka: now,
                modalAwal: modal,
                status: Value(row.status),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
        return row;
      },
    );
  }

  /// Menutup shift kasir dan merekonsiliasi uang fisik di laci (`SOP-01`).
  /// Wajib mengisi [keterangan] bila `|selisih| > Rp5.000`.
  Future<RekonsiliasiShiftCalc> tutupShift({
    required String outletId,
    required PenggunaRow actor,
    required String shiftId,
    required int kasFisik,
    int setoran = 0,
    String? diterimaOlehPenggunaId,
    String? keterangan,
  }) async {
    if (kasFisik < 0 || setoran < 0) {
      throw ArgumentError('Nominal kas fisik dan setoran tidak boleh negatif.');
    }

    final now = DateTime.now().toUtc();
    return _db.transaction<RekonsiliasiShiftCalc>(() async {
      final shift = await (_db.select(_db.shifts)
            ..where(
              (s) => s.id.equals(shiftId) & s.outletId.equals(outletId),
            )
            ..limit(1))
          .getSingleOrNull();
      if (shift == null) throw StateError('Data shift tidak ditemukan.');
      if (shift.status != StatusShift.buka.kode) {
        throw StateError('Shift ini sudah ditutup sebelumnya.');
      }

      final sales = await (_db.select(_db.penjualans)
            ..where(
              (p) =>
                  p.shiftId.equals(shiftId) &
                  p.deletedAt.isNull() &
                  p.status.equals(StatusPenjualan.selesai.kode),
            ))
          .get();
      var tunai = 0;
      var qris = 0;
      for (final s in sales) {
        if (s.metode == MetodePembayaran.qris.kode) {
          qris += s.total;
        } else {
          tunai += s.total;
        }
      }

      final laciExpenses = await (_db.select(_db.pengeluarans)
            ..where(
              (e) =>
                  e.shiftId.equals(shiftId) &
                  e.deletedAt.isNull() &
                  e.sumber.equals(SumberKas.laci.kode),
            ))
          .get();
      final keluarLaci =
          laciExpenses.fold<int>(0, (sum, e) => sum + e.jumlah);

      final calc = ShiftKasCalculator.hitungRekonsiliasi(
        modalAwal: shift.modalAwal,
        penjualanTunai: tunai,
        penjualanQris: qris,
        pengeluaranDariLaci: keluarLaci,
        setoran: setoran,
        kasFisik: kasFisik,
      );

      final cleanKet =
          (keterangan != null && keterangan.trim().isNotEmpty) ? keterangan.trim() : null;
      if (calc.wajibKeterangan && cleanKet == null) {
        throw ArgumentError(
          'Selisih kas ${RupiahUtils.format(calc.selisih)} melebihi Rp5.000. Wajib isi keterangan penyebab selisih (SOP-01).',
        );
      }

      await (_db.update(_db.shifts)..where((s) => s.id.equals(shiftId))).write(
        ShiftsCompanion(
          penggunaTutup: Value(actor.id),
          waktuTutup: Value(now),
          kasFisik: Value(kasFisik),
          kasSeharusnya: Value(calc.kasSeharusnya),
          setoran: Value(setoran),
          selisih: Value(calc.selisih),
          diterimaOleh: Value(diterimaOlehPenggunaId),
          keterangan: Value(cleanKet),
          status: Value(StatusShift.tutup.kode),
          updatedAt: Value(now),
        ),
      );

      final encoded = jsonEncode(<String, dynamic>{
        'id': shiftId,
        'kas_seharusnya': calc.kasSeharusnya,
        'kas_fisik': kasFisik,
        'setoran': setoran,
        'selisih': calc.selisih,
        'diterima_oleh': diterimaOlehPenggunaId,
      });
      await _db.into(_db.outboxs).insert(
            OutboxsCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              tabel: 'shift',
              recordId: shiftId,
              op: 'upsert',
              payloadJson: encoded,
              createdAt: now,
            ),
          );
      await _db.into(_db.logAktivitass).insert(
            LogAktivitassCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              penggunaId: actor.id,
              aksi: 'tutup_shift',
              tabel: 'shift',
              refId: shiftId,
              sesudahJson: Value(encoded),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      return calc;
    });
  }

  /// Konfirmasi serah terima uang laci oleh petugas shift berikutnya (`SOP-01` langkah 6).
  Future<void> konfirmasiSerahTerima({
    required String outletId,
    required PenggunaRow penerimaActor,
    required String shiftId,
  }) async {
    final now = DateTime.now().toUtc();
    await _db.writeWithOutbox<void>(
      outletId: outletId,
      tabel: 'shift',
      recordId: shiftId,
      op: 'upsert',
      payload: <String, dynamic>{
        'id': shiftId,
        'diterima_oleh': penerimaActor.id,
      },
      penggunaId: penerimaActor.id,
      logAksi: 'serah_terima_shift',
      action: () async {
        await (_db.update(_db.shifts)
              ..where(
                (s) => s.id.equals(shiftId) & s.outletId.equals(outletId),
              ))
            .write(
          ShiftsCompanion(
            diterimaOleh: Value(penerimaActor.id),
            updatedAt: Value(now),
          ),
        );
      },
    );
  }

  /// Mencatat pengeluaran uang keluar (biaya operasional maupun Prive Pemilik) (`SOP-06`).
  Future<PengeluaranRow> catatPengeluaran({
    required String outletId,
    required PenggunaRow actor,
    required KategoriPengeluaran kategori,
    required int jumlah,
    required SumberKas sumber,
    String? shiftId,
    required String keterangan,
    String? fotoNotaUrl,
  }) async {
    if (jumlah <= 0) {
      throw ArgumentError('Jumlah pengeluaran harus lebih dari Rp0.');
    }
    if (keterangan.trim().isEmpty) {
      throw ArgumentError('Keterangan pengeluaran / prive wajib diisi.');
    }

    final now = DateTime.now().toUtc();
    final id = _uuid.v4();

    return _db.transaction<PengeluaranRow>(() async {
      String? effectiveShiftId = shiftId;
      if (sumber == SumberKas.laci && effectiveShiftId == null) {
        final open = await (_db.select(_db.shifts)
              ..where(
                (s) =>
                    s.outletId.equals(outletId) &
                    s.deletedAt.isNull() &
                    s.status.equals(StatusShift.buka.kode),
              )
              ..limit(1))
            .getSingleOrNull();
        effectiveShiftId = open?.id;
      }

      final row = PengeluaranRow(
        id: id,
        outletId: outletId,
        shiftId: effectiveShiftId,
        kategori: kategori.kode,
        jumlah: jumlah,
        sumber: sumber.kode,
        waktu: now,
        keterangan: keterangan.trim(),
        fotoNotaUrl: fotoNotaUrl,
        hutangId: null,
        createdBy: actor.id,
        createdAt: now,
        updatedAt: now,
        deletedAt: null,
      );

      await _db.into(_db.pengeluarans).insert(
            PengeluaransCompanion.insert(
              id: row.id,
              outletId: outletId,
              shiftId: Value(effectiveShiftId),
              kategori: row.kategori,
              jumlah: row.jumlah,
              sumber: row.sumber,
              waktu: now,
              keterangan: Value(row.keterangan),
              fotoNotaUrl: Value(fotoNotaUrl),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      final encoded = jsonEncode(<String, dynamic>{
        'id': id,
        'kategori': row.kategori,
        'jumlah': row.jumlah,
        'sumber': row.sumber,
        'keterangan': row.keterangan,
      });
      await _db.into(_db.outboxs).insert(
            OutboxsCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              tabel: 'pengeluaran',
              recordId: id,
              op: 'insert',
              payloadJson: encoded,
              createdAt: now,
            ),
          );
      await _db.into(_db.logAktivitass).insert(
            LogAktivitassCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              penggunaId: actor.id,
              aksi: kategori.isPrive ? 'catat_prive_pemilik' : 'catat_pengeluaran',
              tabel: 'pengeluaran',
              refId: id,
              sesudahJson: Value(encoded),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );
      return row;
    });
  }

  /// Memantau riwayat pengeluaran operasional & Prive Pemilik.
  Stream<List<PengeluaranDetail>> watchPengeluarans(String outletId) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.pengeluarans,
        _db.penggunas,
      },
    );
    return trigger.watch().asyncMap((_) async {
      final rows = await (_db.select(_db.pengeluarans)
            ..where((e) => e.outletId.equals(outletId) & e.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(Pengeluarans)>[
              (e) => OrderingTerm.desc(e.waktu),
            ]))
          .get();
      if (rows.isEmpty) return const <PengeluaranDetail>[];

      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      return rows
          .map(
            (r) => PengeluaranDetail(
              row: r,
              petugasNama:
                  (r.createdBy != null ? users[r.createdBy!] : null) ?? 'Petugas',
            ),
          )
          .toList();
    });
  }
}
