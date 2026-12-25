import 'dart:convert';
import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../app/widgets/bento_kit.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/fefo_calculator.dart';
import '../../../core/utils/rupiah_utils.dart';
import '../../auth/data/auth_repository.dart';

/// Item katalog di Meja Kasir beserta status alokasi batch FEFO real-time.
class KasirProdukItem {
  const KasirProdukItem({
    required this.produk,
    required this.stokLayakJualStrip,
    required this.stokKedaluwarsaDiblokirStrip,
    required this.nearestSellableEd,
    required this.nearestSellableNoBatch,
    required this.nearestEdStatus,
    required this.candidates,
  });

  final ProdukRow produk;
  final int stokLayakJualStrip;
  final int stokKedaluwarsaDiblokirStrip;
  final DateTime? nearestSellableEd;
  final String? nearestSellableNoBatch;
  final EdStatus? nearestEdStatus;
  final List<FefoBatchCandidate> candidates;

  bool get bisaDijual => stokLayakJualStrip > 0;
  bool get hanyaStokKedaluwarsa =>
      stokLayakJualStrip == 0 && stokKedaluwarsaDiblokirStrip > 0;
}

/// Baris input keranjang penjualan kasir.
class KasirCartLineInput {
  const KasirCartLineInput({
    required this.produkId,
    required this.qtyStrip,
    this.hargaJualOverride,
    this.diskonItemRupiah = 0,
  });

  final String produkId;
  final int qtyStrip;
  final int? hargaJualOverride;
  final int diskonItemRupiah;
}

/// Data resep dokter sederhana untuk transaksi yang memuat Obat Keras (`SOP-03`).
class ResepInput {
  const ResepInput({
    required this.namaPasien,
    required this.namaDokter,
    this.fotoUrl,
    this.catatan,
  });

  final String namaPasien;
  final String namaDokter;
  final String? fotoUrl;
  final String? catatan;
}

/// Baris rincian struk penjualan per potongan batch FEFO.
class PenjualanStrukItem {
  const PenjualanStrukItem({
    required this.item,
    required this.produkNama,
    required this.satuanDasar,
    required this.noBatch,
    required this.tglEd,
  });

  final PenjualanItemRow item;
  final String produkNama;
  final String satuanDasar;
  final String noBatch;
  final DateTime tglEd;
}

/// Paket lengkap transaksi penjualan untuk pratinjau struk 58mm & riwayat.
class PenjualanStrukDetail {
  const PenjualanStrukDetail({
    required this.penjualan,
    required this.items,
    required this.kasirNama,
    required this.resep,
  });

  final PenjualanRow penjualan;
  final List<PenjualanStrukItem> items;
  final String kasirNama;
  final ResepRow? resep;

  int get totalHpp =>
      items.fold<int>(0, (s, e) => s + (e.item.hpp * e.item.qty));

  int get labaKotor => penjualan.total - totalHpp;
}

/// Pembuat teks struk thermal 58mm (32 kolom) dan byte ESC/POS siap cetak.
class StrukThermalFormatter {
  StrukThermalFormatter._();

  static const int _width = 32;

  static String _lr(String left, String right) {
    final space = _width - left.length - right.length;
    if (space >= 1) return '$left${' ' * space}$right';
    return '$left $right';
  }

  static String formatStruk58mmText(
    PenjualanStrukDetail d, {
    required String namaApotek,
    String? alamatApotek,
  }) {
    final p = d.penjualan;
    final sep = '-' * _width;
    final buf = StringBuffer()
      ..writeln(namaApotek.toUpperCase())
      ..writeln(
        (alamatApotek != null && alamatApotek.trim().isNotEmpty)
            ? alamatApotek.trim()
            : 'Struk Resmi Apotek',
      )
      ..writeln(sep)
      ..writeln(_lr('No', p.noStruk))
      ..writeln(_lr('Waktu', formatTanggalIndo(p.waktu, sertakanJam: true)))
      ..writeln(_lr('Kasir', d.kasirNama))
      ..writeln(_lr('Status', p.status.toUpperCase()))
      ..writeln(sep);

    for (final i in d.items) {
      buf
        ..writeln('${i.produkNama} [${i.noBatch}]')
        ..writeln(
          _lr(
            '  ${i.item.qty} ${i.satuanDasar} x ${RupiahUtils.format(i.item.harga)}',
            RupiahUtils.format(i.item.subtotal),
          ),
        );
    }

    buf
      ..writeln(sep)
      ..writeln(_lr('Subtotal', RupiahUtils.format(p.subtotal)));
    if (p.diskonRupiah > 0) {
      buf.writeln(
        _lr('Diskon (${p.diskonPersen}%)', '-${RupiahUtils.format(p.diskonRupiah)}'),
      );
    }
    buf
      ..writeln(_lr('TOTAL', RupiahUtils.format(p.total)))
      ..writeln(
        _lr(
          MetodePembayaran.fromKode(p.metode).label.toUpperCase(),
          RupiahUtils.format(p.dibayar),
        ),
      )
      ..writeln(_lr('Kembali', RupiahUtils.format(p.kembali)));

    if (d.resep != null) {
      buf
        ..writeln(sep)
        ..writeln('RESEP DOKTER')
        ..writeln('Pasien: ${d.resep!.namaPasien}')
        ..writeln('Dokter: ${d.resep!.namaDokter}');
    }

    buf
      ..writeln(sep)
      ..writeln('Semoga lekas sembuh.');
    return buf.toString().trim();
  }

  /// Menghasilkan byte perintah printer thermal Bluetooth 58mm standar ESC/POS.
  static Uint8List buildEscPos58mmBytes(
    PenjualanStrukDetail d, {
    required String namaApotek,
    String? alamatApotek,
  }) {
    final text = formatStruk58mmText(
      d,
      namaApotek: namaApotek,
      alamatApotek: alamatApotek,
    );
    final builder = BytesBuilder()
      ..add(const <int>[0x1B, 0x40]) // ESC @ Initialize
      ..add(utf8.encode('$text\n\n\n'))
      ..add(const <int>[0x1D, 0x56, 0x01]); // GS V 1 Partial cut
    return builder.toBytes();
  }
}

/// Repositori Minggu 4: Kasir Penjualan Offline-First dengan FEFO otomatis,
/// blokir obat kedaluwarsa, wajib resep obat keras, kontrol diskon > 5% / ubah harga,
/// pembayaran Tunai & QRIS, struk 58mm, dan pembatalan transaksi via pembalik.
class KasirRepository {
  KasirRepository(this._db, [AuthRepository? authRepository])
      : _authRepository = authRepository ?? AuthRepository(_db);

  final AppDatabase _db;
  final AuthRepository _authRepository;
  static const Uuid _uuid = Uuid();

  /// Memantau katalog kasir beserta batch FEFO terdekat per produk.
  Stream<List<KasirProdukItem>> watchKatalogKasir({
    required String outletId,
    DateTime? referenceDate,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.produks,
        _db.batchs,
        _db.mutasiStoks,
        _db.pengaturans,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final refDate = referenceDate ?? DateTime.now();
      final today = EdClassifier.dateOnly(refDate);

      final produks = await (_db.select(_db.produks)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull()))
          .get();
      final batchs = await (_db.select(_db.batchs)
            ..where((b) => b.outletId.equals(outletId) & b.deletedAt.isNull()))
          .get();
      final mutasis = await (_db.select(_db.mutasiStoks)
            ..where((m) => m.outletId.equals(outletId) & m.deletedAt.isNull()))
          .get();

      final saldoMap = <String, int>{};
      for (final m in mutasis) {
        saldoMap[m.batchId] = (saldoMap[m.batchId] ?? 0) + m.qty;
      }

      final batchesByProduk = <String, List<BatchRow>>{};
      for (final b in batchs) {
        (batchesByProduk[b.produkId] ??= <BatchRow>[]).add(b);
      }

      final items = <KasirProdukItem>[];
      for (final p in produks) {
        final rawBatches = batchesByProduk[p.id] ?? const <BatchRow>[];
        final candidates = rawBatches
            .map(
              (b) => FefoBatchCandidate(
                batchId: b.id,
                noBatch: b.noBatch,
                tglEd: b.tglEd,
                hargaBeliPerSatuan: b.hargaBeliPerSatuan,
                saldoStrip: saldoMap[b.id] ?? 0,
                createdAt: b.createdAt,
              ),
            )
            .toList();

        var layak = 0;
        var expBlocked = 0;
        FefoBatchCandidate? nearest;

        for (final c in candidates) {
          if (c.saldoStrip <= 0) continue;
          if (!EdClassifier.dateOnly(c.tglEd).isAfter(today)) {
            expBlocked += c.saldoStrip;
          } else {
            layak += c.saldoStrip;
            if (nearest == null ||
                EdClassifier.dateOnly(c.tglEd)
                    .isBefore(EdClassifier.dateOnly(nearest.tglEd))) {
              nearest = c;
            }
          }
        }

        items.add(
          KasirProdukItem(
            produk: p,
            stokLayakJualStrip: layak,
            stokKedaluwarsaDiblokirStrip: expBlocked,
            nearestSellableEd: nearest?.tglEd,
            nearestSellableNoBatch: nearest?.noBatch,
            nearestEdStatus: nearest != null
                ? EdClassifier.classify(
                    tglEd: nearest.tglEd,
                    referenceDate: refDate,
                  )
                : (expBlocked > 0 ? EdStatus.kedaluwarsa : null),
            candidates: candidates,
          ),
        );
      }

      items.sort(
        (a, b) =>
            a.produk.nama.toLowerCase().compareTo(b.produk.nama.toLowerCase()),
      );
      return items;
    });
  }

  /// Memantau shift kasir yang sedang berstatus `'buka'` di [outletId].
  Stream<ShiftRow?> watchActiveShift(String outletId) {
    return (_db.select(_db.shifts)
          ..where(
            (s) =>
                s.outletId.equals(outletId) &
                s.deletedAt.isNull() &
                s.status.equals(StatusShift.buka.kode),
          )
          ..orderBy(<OrderingTerm Function(Shifts)>[
            (s) => OrderingTerm.desc(s.waktuBuka),
          ])
          ..limit(1))
        .watchSingleOrNull();
  }

  /// Membuka shift kasir cepat menggunakan modal laci standar dari `pengaturans`.
  Future<ShiftRow> bukaShiftCepat({
    required String outletId,
    required PenggunaRow actor,
    int? modalAwal,
  }) async {
    final existing = await (_db.select(_db.shifts)
          ..where(
            (s) =>
                s.outletId.equals(outletId) &
                s.deletedAt.isNull() &
                s.status.equals(StatusShift.buka.kode),
          )
          ..limit(1))
        .getSingleOrNull();
    if (existing != null) return existing;

    final peng = await (_db.select(_db.pengaturans)
          ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
          ..limit(1))
        .getSingleOrNull();
    final resolvedModal =
        modalAwal ?? peng?.modalLaciDefault ?? AppConstants.defaultModalLaciRupiah;
    if (resolvedModal < 0) {
      throw ArgumentError('Modal awal laci tidak boleh negatif.');
    }

    final now = DateTime.now().toUtc();
    final shiftId = _uuid.v4();
    final row = ShiftRow(
      id: shiftId,
      outletId: outletId,
      penggunaBuka: actor.id,
      waktuBuka: now,
      modalAwal: resolvedModal,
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
      recordId: shiftId,
      op: 'insert',
      payload: <String, dynamic>{
        'id': shiftId,
        'pengguna_buka': actor.id,
        'modal_awal': resolvedModal,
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
                modalAwal: resolvedModal,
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

  /// Mengajukan permintaan izin diskon > batas atau ubah harga jual ke HP Pemilik.
  Future<PersetujuanRow> ajukanPersetujuanKasir({
    required String outletId,
    required PenggunaRow actor,
    required JenisPersetujuan jenis,
    required Map<String, dynamic> data,
    String? alasan,
  }) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    final row = PersetujuanRow(
      id: id,
      outletId: outletId,
      jenis: jenis.kode,
      tabelTarget: 'keranjang_kasir',
      refId: id,
      dataJson: jsonEncode(data),
      alasan: alasan,
      dimintaOleh: actor.id,
      status: StatusPersetujuan.menunggu.kode,
      diputusOleh: null,
      diputusPada: null,
      metode: null,
      createdBy: actor.id,
      createdAt: now,
      updatedAt: now,
      deletedAt: null,
    );

    return _db.writeWithOutbox<PersetujuanRow>(
      outletId: outletId,
      tabel: 'persetujuan',
      recordId: id,
      op: 'insert',
      payload: data,
      penggunaId: actor.id,
      logAksi: 'ajukan_${jenis.kode}',
      action: () async {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: row.id,
                outletId: outletId,
                jenis: row.jenis,
                tabelTarget: Value(row.tabelTarget),
                refId: row.refId,
                dataJson: row.dataJson,
                alasan: Value(alasan),
                dimintaOleh: actor.id,
                status: row.status,
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
        return row;
      },
    );
  }

  /// Memproses transaksi penjualan kasir dengan pengambilan stok FEFO otomatis,
  /// blokir batch kedaluwarsa, wajib resep obat keras, kontrol diskon > 5% / ubah harga,
  /// dan pencatatan HPP per batch.
  Future<PenjualanStrukDetail> prosesPenjualan({
    required String outletId,
    required PenggunaRow actor,
    required String shiftId,
    required List<KasirCartLineInput> items,
    int diskonPersen = 0,
    required MetodePembayaran metode,
    required int dibayarRupiah,
    ResepInput? resep,
    String? catatan,
    String? ownerPin,
    String? approvedPersetujuanId,
    DateTime? nowOverride,
  }) async {
    if (items.isEmpty) {
      throw ArgumentError('Keranjang kasir masih kosong.');
    }
    if (diskonPersen < 0 || diskonPersen > 100) {
      throw ArgumentError('Diskon persen harus antara 0% sampai 100%.');
    }

    PenggunaRow? verifiedOwner;
    if (actor.peran == PeranPengguna.pemilik.kode) {
      verifiedOwner = actor;
    } else if (ownerPin != null && ownerPin.trim().isNotEmpty) {
      verifiedOwner = await _authRepository.verifyOwnerPin(
        outletId: outletId,
        ownerPin: ownerPin.trim(),
      );
      if (verifiedOwner == null) {
        throw ArgumentError('PIN Pemilik tidak sesuai.');
      }
    }

    final now = (nowOverride ?? DateTime.now()).toUtc();
    final owner = verifiedOwner;

    return _db.transaction<PenjualanStrukDetail>(() async {
      final shift = await (_db.select(_db.shifts)
            ..where(
              (s) =>
                  s.id.equals(shiftId) &
                  s.outletId.equals(outletId) &
                  s.status.equals(StatusShift.buka.kode),
            )
            ..limit(1))
          .getSingleOrNull();
      if (shift == null) {
        throw StateError('Shift kasir belum dibuka atau sudah ditutup.');
      }

      final peng = await (_db.select(_db.pengaturans)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
            ..limit(1))
          .getSingleOrNull();
      final batasDiskon =
          peng?.batasDiskonPersen ?? AppConstants.defaultBatasDiskonPersen;
      final wajibFotoResep = peng?.wajibFotoResep ?? false;

      // Gabungkan kuantitas bila produk sama muncul lebih dari 1 kali
      final produkIds = items.map((e) => e.produkId).toSet();
      final produkMap = {
        for (final p in await (_db.select(_db.produks)
              ..where(
                (t) =>
                    t.outletId.equals(outletId) &
                    t.deletedAt.isNull() &
                    t.id.isIn(produkIds),
              ))
            .get())
          p.id: p,
      };

      var adaWajibResep = false;
      var adaUbahHarga = false;
      var adaDiskonItemLebih = false;

      for (final line in items) {
        if (line.qtyStrip <= 0) {
          throw ArgumentError('Jumlah setiap obat minimal 1 satuan.');
        }
        final p = produkMap[line.produkId];
        if (p == null) {
          throw StateError('Produk di keranjang tidak ditemukan.');
        }
        if (p.wajibResep) adaWajibResep = true;
        if (line.hargaJualOverride != null &&
            line.hargaJualOverride != p.hargaJual) {
          if (line.hargaJualOverride! < 0) {
            throw ArgumentError('Harga jual tidak boleh negatif.');
          }
          adaUbahHarga = true;
        }
        final hargaEfektif = line.hargaJualOverride ?? p.hargaJual;
        final gross = hargaEfektif * line.qtyStrip;
        if (line.diskonItemRupiah < 0 || line.diskonItemRupiah > gross) {
          throw ArgumentError('Diskon item tidak valid.');
        }
        if (gross > 0 &&
            (line.diskonItemRupiah * 100) > (gross * batasDiskon)) {
          adaDiskonItemLebih = true;
        }
      }

      // Validasi Wajib Resep (SOP-03)
      if (adaWajibResep) {
        if (resep == null ||
            resep.namaPasien.trim().isEmpty ||
            resep.namaDokter.trim().isEmpty) {
          throw ArgumentError(
            'Keranjang berisi Obat Keras (Wajib Resep). Isi nama pasien dan nama dokter terlebih dahulu.',
          );
        }
        if (wajibFotoResep &&
            (resep.fotoUrl == null || resep.fotoUrl!.trim().isEmpty)) {
          throw ArgumentError(
            'Kebijakan apotek mewajibkan foto resep untuk penjualan Obat Keras.',
          );
        }
      }

      // Validasi Persetujuan Diskon > Batas atau Ubah Harga Jual
      final perluIzin =
          diskonPersen > batasDiskon || adaUbahHarga || adaDiskonItemLebih;
      if (perluIzin && owner == null) {
        var izinHpValid = false;
        if (approvedPersetujuanId != null &&
            approvedPersetujuanId.trim().isNotEmpty) {
          final ticket = await (_db.select(_db.persetujuans)
                ..where(
                  (t) =>
                      t.id.equals(approvedPersetujuanId.trim()) &
                      t.outletId.equals(outletId) &
                      t.status.equals(StatusPersetujuan.disetujui.kode),
                )
                ..limit(1))
              .getSingleOrNull();
          izinHpValid = ticket != null;
        }
        if (!izinHpValid) {
          throw StateError(
            'Diskon di atas $batasDiskon% atau perubahan harga jual membutuhkan PIN / persetujuan Pemilik.',
          );
        }
      }

      // Hitung saldo batch segar dan alokasikan FEFO
      final batchRows = await (_db.select(_db.batchs)
            ..where(
              (b) =>
                  b.outletId.equals(outletId) &
                  b.deletedAt.isNull() &
                  b.produkId.isIn(produkIds),
            ))
          .get();
      final mutasiRows = await (_db.select(_db.mutasiStoks)
            ..where(
              (m) =>
                  m.outletId.equals(outletId) &
                  m.deletedAt.isNull() &
                  m.produkId.isIn(produkIds),
            ))
          .get();

      final saldoByBatch = <String, int>{};
      for (final m in mutasiRows) {
        saldoByBatch[m.batchId] = (saldoByBatch[m.batchId] ?? 0) + m.qty;
      }

      final penjualanId = _uuid.v4();
      final countExp = _db.penjualans.id.count();
      final countRow = await (_db.selectOnly(_db.penjualans)
            ..addColumns(<Expression<Object>>[countExp])
            ..where(_db.penjualans.outletId.equals(outletId)))
          .getSingle();
      final seq = ((countRow.read(countExp) ?? 0) + 1).toString().padLeft(4, '0');
      final yy = (now.year % 100).toString().padLeft(2, '0');
      final mm = now.month.toString().padLeft(2, '0');
      final dd = now.day.toString().padLeft(2, '0');
      final noStruk = 'INV-$yy$mm$dd-$seq';

      var subtotal = 0;
      final preparedSlices = <({
        ProdukRow produk,
        FefoAllocationSlice slice,
        int hargaSatuan,
        int diskonSlice,
        int subtotalSlice,
      })>[];

      for (final line in items) {
        final p = produkMap[line.produkId]!;
        final candidates = batchRows
            .where((b) => b.produkId == p.id)
            .map(
              (b) => FefoBatchCandidate(
                batchId: b.id,
                noBatch: b.noBatch,
                tglEd: b.tglEd,
                hargaBeliPerSatuan: b.hargaBeliPerSatuan,
                saldoStrip: saldoByBatch[b.id] ?? 0,
                createdAt: b.createdAt,
              ),
            )
            .toList();

        final alloc = FefoAllocator.allocate(
          candidates: candidates,
          qtyStripDibutuhkan: line.qtyStrip,
          referenceDate: now,
        );
        if (!alloc.isFulfilled) {
          throw StateError('${p.nama}: ${alloc.pesanPenolakan}');
        }

        final hargaEfektif = line.hargaJualOverride ?? p.hargaJual;
        var sisaDiskonLine = line.diskonItemRupiah;

        for (var idx = 0; idx < alloc.slices.length; idx++) {
          final s = alloc.slices[idx];
          // Kurangi saldo di peta lokal bila produk muncul di 2 baris
          saldoByBatch[s.batchId] = (saldoByBatch[s.batchId] ?? 0) - s.qtyStrip;
          final diskonSlice =
              (idx == alloc.slices.length - 1) ? sisaDiskonLine : 0;
          sisaDiskonLine -= diskonSlice;
          final sub = (s.qtyStrip * hargaEfektif) - diskonSlice;
          subtotal += sub;
          preparedSlices.add((
            produk: p,
            slice: s,
            hargaSatuan: hargaEfektif,
            diskonSlice: diskonSlice,
            subtotalSlice: sub,
          ));
        }
      }

      final diskonRupiah = (subtotal * diskonPersen) ~/ 100;
      final total = subtotal - diskonRupiah;
      final int dibayarFinal;
      final int kembali;
      if (metode == MetodePembayaran.qris) {
        dibayarFinal = total;
        kembali = 0;
      } else {
        if (dibayarRupiah < total) {
          throw ArgumentError(
            'Uang tunai (${RupiahUtils.format(dibayarRupiah)}) kurang dari total belanja (${RupiahUtils.format(total)}).',
          );
        }
        dibayarFinal = dibayarRupiah;
        kembali = dibayarRupiah - total;
      }

      final penjualanRow = PenjualanRow(
        id: penjualanId,
        outletId: outletId,
        shiftId: shiftId,
        noStruk: noStruk,
        waktu: now,
        subtotal: subtotal,
        diskonPersen: diskonPersen,
        diskonRupiah: diskonRupiah,
        total: total,
        metode: metode.kode,
        dibayar: dibayarFinal,
        kembali: kembali,
        status: StatusPenjualan.selesai.kode,
        batalRefId: null,
        catatan: catatan,
        createdBy: actor.id,
        createdAt: now,
        updatedAt: now,
        deletedAt: null,
      );

      await _db.into(_db.penjualans).insert(
            PenjualansCompanion.insert(
              id: penjualanRow.id,
              outletId: outletId,
              shiftId: shiftId,
              noStruk: noStruk,
              waktu: now,
              subtotal: subtotal,
              diskonPersen: Value(diskonPersen),
              diskonRupiah: Value(diskonRupiah),
              total: total,
              metode: metode.kode,
              dibayar: dibayarFinal,
              kembali: Value(kembali),
              status: Value(penjualanRow.status),
              catatan: Value(catatan),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      final strukItems = <PenjualanStrukItem>[];
      for (final ps in preparedSlices) {
        final itemId = _uuid.v4();
        final itemRow = PenjualanItemRow(
          id: itemId,
          outletId: outletId,
          penjualanId: penjualanId,
          produkId: ps.produk.id,
          batchId: ps.slice.batchId,
          qty: ps.slice.qtyStrip,
          harga: ps.hargaSatuan,
          hpp: ps.slice.hppPerSatuan,
          diskonItem: ps.diskonSlice,
          subtotal: ps.subtotalSlice,
          createdBy: actor.id,
          createdAt: now,
          updatedAt: now,
          deletedAt: null,
        );

        await _db.into(_db.penjualanItems).insert(
              PenjualanItemsCompanion.insert(
                id: itemRow.id,
                outletId: outletId,
                penjualanId: penjualanId,
                produkId: ps.produk.id,
                batchId: ps.slice.batchId,
                qty: itemRow.qty,
                harga: itemRow.harga,
                hpp: itemRow.hpp,
                diskonItem: Value(itemRow.diskonItem),
                subtotal: itemRow.subtotal,
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        await _db.into(_db.mutasiStoks).insert(
              MutasiStoksCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                batchId: ps.slice.batchId,
                produkId: ps.produk.id,
                jenis: JenisMutasiStok.jual.kode,
                qty: -ps.slice.qtyStrip,
                refId: Value(penjualanId),
                keterangan: Value('Penjualan $noStruk'),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );

        strukItems.add(
          PenjualanStrukItem(
            item: itemRow,
            produkNama: ps.produk.nama,
            satuanDasar: ps.produk.satuanDasar,
            noBatch: ps.slice.noBatch,
            tglEd: ps.slice.tglEd,
          ),
        );
      }

      ResepRow? resepRow;
      if (resep != null &&
          resep.namaPasien.trim().isNotEmpty &&
          resep.namaDokter.trim().isNotEmpty) {
        final resepId = _uuid.v4();
        resepRow = ResepRow(
          id: resepId,
          outletId: outletId,
          penjualanId: penjualanId,
          namaPasien: resep.namaPasien.trim(),
          namaDokter: resep.namaDokter.trim(),
          fotoUrl: resep.fotoUrl,
          catatan: resep.catatan,
          createdBy: actor.id,
          createdAt: now,
          updatedAt: now,
          deletedAt: null,
        );
        await _db.into(_db.reseps).insert(
              ResepsCompanion.insert(
                id: resepRow.id,
                outletId: outletId,
                penjualanId: penjualanId,
                namaPasien: resepRow.namaPasien,
                namaDokter: resepRow.namaDokter,
                fotoUrl: Value(resepRow.fotoUrl),
                catatan: Value(resepRow.catatan),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      if (perluIzin &&
          owner != null &&
          actor.peran != PeranPengguna.pemilik.kode) {
        final jenis = adaUbahHarga
            ? JenisPersetujuan.ubahHargaJual
            : JenisPersetujuan.diskonLebih;
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                jenis: jenis.kode,
                tabelTarget: const Value('penjualan'),
                refId: penjualanId,
                dataJson: jsonEncode(<String, dynamic>{
                  'no_struk': noStruk,
                  'diskon_persen': diskonPersen,
                  'total': total,
                }),
                dimintaOleh: actor.id,
                status: StatusPersetujuan.disetujui.kode,
                diputusOleh: Value(owner.id),
                diputusPada: Value(now),
                metode: const Value('pin'),
                createdBy: Value(actor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      final payload = <String, dynamic>{
        'id': penjualanId,
        'no_struk': noStruk,
        'total': total,
        'metode': metode.kode,
      };
      final encoded = jsonEncode(payload);
      await _db.into(_db.outboxs).insert(
            OutboxsCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              tabel: 'penjualan',
              recordId: penjualanId,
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
              aksi: 'penjualan_kasir',
              tabel: 'penjualan',
              refId: penjualanId,
              sesudahJson: Value(encoded),
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );

      return PenjualanStrukDetail(
        penjualan: penjualanRow,
        items: strukItems,
        kasirNama: actor.nama,
        resep: resepRow,
      );
    });
  }

  /// Memantau riwayat struk penjualan kasir terbaru.
  Stream<List<PenjualanStrukDetail>> watchRiwayatPenjualan({
    required String outletId,
    int limit = 100,
  }) {
    final trigger = _db.customSelect(
      'SELECT 1',
      readsFrom: <TableInfo<Table, Object?>>{
        _db.penjualans,
        _db.penjualanItems,
        _db.reseps,
        _db.produks,
        _db.batchs,
        _db.penggunas,
      },
    );

    return trigger.watch().asyncMap((_) async {
      final sales = await (_db.select(_db.penjualans)
            ..where((p) => p.outletId.equals(outletId) & p.deletedAt.isNull())
            ..orderBy(<OrderingTerm Function(Penjualans)>[
              (p) => OrderingTerm.desc(p.waktu),
            ])
            ..limit(limit))
          .get();
      if (sales.isEmpty) return const <PenjualanStrukDetail>[];

      final saleIds = sales.map((s) => s.id).toSet();
      final items = await (_db.select(_db.penjualanItems)
            ..where((i) => i.penjualanId.isIn(saleIds)))
          .get();
      final reseps = {
        for (final r in await (_db.select(_db.reseps)
              ..where((t) => t.penjualanId.isIn(saleIds)))
            .get())
          r.penjualanId: r,
      };
      final produks = {
        for (final p in await (_db.select(_db.produks)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          p.id: p,
      };
      final batchs = {
        for (final b in await (_db.select(_db.batchs)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          b.id: b,
      };
      final users = {
        for (final u in await (_db.select(_db.penggunas)
              ..where((t) => t.outletId.equals(outletId)))
            .get())
          u.id: u.nama,
      };

      final bySale = <String, List<PenjualanStrukItem>>{};
      for (final i in items) {
        final p = produks[i.produkId];
        final b = batchs[i.batchId];
        (bySale[i.penjualanId] ??= <PenjualanStrukItem>[]).add(
          PenjualanStrukItem(
            item: i,
            produkNama: p?.nama ?? 'Produk',
            satuanDasar: p?.satuanDasar ?? 'strip',
            noBatch: b?.noBatch ?? '-',
            tglEd: b?.tglEd ?? i.createdAt,
          ),
        );
      }

      return sales
          .map(
            (s) => PenjualanStrukDetail(
              penjualan: s,
              items: bySale[s.id] ?? const <PenjualanStrukItem>[],
              kasirNama:
                  (s.createdBy != null ? users[s.createdBy!] : null) ?? 'Kasir',
              resep: reseps[s.id],
            ),
          )
          .toList();
    });
  }

  /// Membatalkan transaksi penjualan secara aman tanpa pernah menghapus baris
  /// `penjualans` (`AGENTS.md`):
  /// - Pemilik / PIN Pemilik valid: langsung membuat mutasi pembalik `retur_jual`
  ///   per batch dan mengubah status struk menjadi `'dibatalkan'`.
  /// - Pegawai tanpa PIN Pemilik: mengirim permintaan `'batal_transaksi'` ke Pemilik.
  /// Mengembalikan `true` bila langsung dibatalkan, `false` bila menunggu persetujuan.
  Future<bool> ajukanAtauEksekusiBatalPenjualan({
    required String outletId,
    required PenggunaRow actor,
    required String penjualanId,
    required String alasan,
    String? ownerPin,
  }) async {
    if (alasan.trim().isEmpty) {
      throw ArgumentError('Alasan pembatalan transaksi wajib diisi.');
    }

    PenggunaRow? verifiedOwner;
    if (actor.peran == PeranPengguna.pemilik.kode) {
      verifiedOwner = actor;
    } else if (ownerPin != null && ownerPin.trim().isNotEmpty) {
      verifiedOwner = await _authRepository.verifyOwnerPin(
        outletId: outletId,
        ownerPin: ownerPin.trim(),
      );
      if (verifiedOwner == null) {
        throw ArgumentError('PIN Pemilik tidak sesuai.');
      }
    }

    if (verifiedOwner != null) {
      await eksekusiBatalPenjualanDisetujui(
        outletId: outletId,
        ownerActor: verifiedOwner,
        penjualanId: penjualanId,
        alasan: alasan.trim(),
        recordPinApprovalForRequester:
            actor.peran != PeranPengguna.pemilik.kode ? actor.id : null,
      );
      return true;
    }

    final now = DateTime.now().toUtc();
    await _db.transaction(() async {
      final sale = await (_db.select(_db.penjualans)
            ..where(
              (p) => p.id.equals(penjualanId) & p.outletId.equals(outletId),
            )
            ..limit(1))
          .getSingleOrNull();
      if (sale == null) throw StateError('Transaksi tidak ditemukan.');
      if (sale.status == StatusPenjualan.dibatalkan.kode) {
        throw StateError('Transaksi ini sudah dibatalkan.');
      }

      final payload = <String, dynamic>{
        'no_struk': sale.noStruk,
        'total': sale.total,
        'metode': sale.metode,
        'alasan': alasan.trim(),
      };
      final id = _uuid.v4();
      await _db.into(_db.persetujuans).insert(
            PersetujuansCompanion.insert(
              id: id,
              outletId: outletId,
              jenis: JenisPersetujuan.batalTransaksi.kode,
              tabelTarget: const Value('penjualan'),
              refId: penjualanId,
              dataJson: jsonEncode(payload),
              alasan: Value(alasan.trim()),
              dimintaOleh: actor.id,
              status: StatusPersetujuan.menunggu.kode,
              createdBy: Value(actor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );
      await _db.into(_db.outboxs).insert(
            OutboxsCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              tabel: 'persetujuan',
              recordId: id,
              op: 'insert',
              payloadJson: jsonEncode(payload),
              createdAt: now,
            ),
          );
    });
    return false;
  }

  /// Mengeksekusi pembatalan transaksi yang sudah disetujui Pemilik secara idempoten.
  Future<void> eksekusiBatalPenjualanDisetujui({
    required String outletId,
    required PenggunaRow ownerActor,
    required String penjualanId,
    String? alasan,
    String? persetujuanId,
    String? recordPinApprovalForRequester,
  }) async {
    if (ownerActor.peran != PeranPengguna.pemilik.kode) {
      throw StateError('Hanya Pemilik yang dapat membatalkan transaksi.');
    }
    final now = DateTime.now().toUtc();

    await _db.transaction(() async {
      final sale = await (_db.select(_db.penjualans)
            ..where(
              (p) => p.id.equals(penjualanId) & p.outletId.equals(outletId),
            )
            ..limit(1))
          .getSingleOrNull();
      if (sale == null) return;
      if (sale.status == StatusPenjualan.dibatalkan.kode) return; // Idempotent

      final items = await (_db.select(_db.penjualanItems)
            ..where((i) => i.penjualanId.equals(penjualanId)))
          .get();

      await (_db.update(_db.penjualans)
            ..where((p) => p.id.equals(penjualanId)))
          .write(
        PenjualansCompanion(
          status: Value(StatusPenjualan.dibatalkan.kode),
          batalRefId: Value(persetujuanId ?? ownerActor.id),
          catatan: Value(alasan ?? sale.catatan),
          updatedAt: Value(now),
        ),
      );

      // Kembalikan stok ke masing-masing batch asal via retur_jual positif
      for (final item in items) {
        await _db.into(_db.mutasiStoks).insert(
              MutasiStoksCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                batchId: item.batchId,
                produkId: item.produkId,
                jenis: JenisMutasiStok.returJual.kode,
                qty: item.qty,
                refId: Value(penjualanId),
                keterangan: Value('Pembalik batal struk ${sale.noStruk}'),
                createdBy: Value(ownerActor.id),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      if (persetujuanId != null) {
        await (_db.update(_db.persetujuans)
              ..where((p) => p.id.equals(persetujuanId)))
            .write(
          PersetujuansCompanion(
            status: Value(StatusPersetujuan.disetujui.kode),
            diputusOleh: Value(ownerActor.id),
            diputusPada: Value(now),
            metode: const Value('hp'),
            updatedAt: Value(now),
          ),
        );
      } else if (recordPinApprovalForRequester != null) {
        await _db.into(_db.persetujuans).insert(
              PersetujuansCompanion.insert(
                id: _uuid.v4(),
                outletId: outletId,
                jenis: JenisPersetujuan.batalTransaksi.kode,
                tabelTarget: const Value('penjualan'),
                refId: penjualanId,
                dataJson: jsonEncode(<String, dynamic>{
                  'no_struk': sale.noStruk,
                  'total': sale.total,
                }),
                alasan: Value(alasan),
                dimintaOleh: recordPinApprovalForRequester,
                status: StatusPersetujuan.disetujui.kode,
                diputusOleh: Value(ownerActor.id),
                diputusPada: Value(now),
                metode: const Value('pin'),
                createdBy: Value(recordPinApprovalForRequester),
                createdAt: now,
                updatedAt: now,
              ),
            );
      }

      final encoded = jsonEncode(<String, dynamic>{
        'id': penjualanId,
        'no_struk': sale.noStruk,
        'status': StatusPenjualan.dibatalkan.kode,
      });
      await _db.into(_db.outboxs).insert(
            OutboxsCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              tabel: 'penjualan',
              recordId: penjualanId,
              op: 'upsert',
              payloadJson: encoded,
              createdAt: now,
            ),
          );
      await _db.into(_db.logAktivitass).insert(
            LogAktivitassCompanion.insert(
              id: _uuid.v4(),
              outletId: outletId,
              penggunaId: ownerActor.id,
              aksi: 'batal_penjualan',
              tabel: 'penjualan',
              refId: penjualanId,
              sesudahJson: Value(encoded),
              createdBy: Value(ownerActor.id),
              createdAt: now,
              updatedAt: now,
            ),
          );
    });
  }
}
