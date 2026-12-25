import '../constants/app_constants.dart';

/// Klasifikasi status tanggal kedaluwarsa (ED) obat per batch sesuai
/// `docs/rencana_teknis.md` Bab 4 dan SOP-07:
/// - [kedaluwarsa]: `tglEd <= hari ini` (wajib diblokir dari penjualan kasir).
/// - [kritis3Bulan]: `hari ini < tglEd <= +3 bulan` (peringatan merah).
/// - [mendekati6Bulan]: `+3 bulan < tglEd <= +6 bulan` (peringatan kuning).
/// - [aman]: `tglEd > +6 bulan`.
enum EdStatus {
  aman('aman', 'Aman'),
  mendekati6Bulan('mendekati_6_bulan', 'ED <= 6 Bulan'),
  kritis3Bulan('kritis_3_bulan', 'ED <= 3 Bulan'),
  kedaluwarsa('kedaluwarsa', 'Kedaluwarsa');

  const EdStatus(this.kode, this.label);

  final String kode;
  final String label;

  bool get isBlockedForSale => this == EdStatus.kedaluwarsa;
  bool get needsAttention => this != EdStatus.aman;
}

/// Mesin aturan tanggal kedaluwarsa (ED) berbasis tanggal kalender lokal/UTC.
class EdClassifier {
  EdClassifier._();

  /// Menormalisasi [dt] menjadi tanggal kalender murni (`00:00:00` UTC dari Y-M-D).
  static DateTime dateOnly(DateTime dt) {
    return DateTime.utc(dt.year, dt.month, dt.day);
  }

  /// Menambahkan [months] bulan kalender secara aman terhadap akhir bulan
  /// (misal 31 Agustus + 6 bulan -> 28/29 Februari).
  static DateTime addCalendarMonths(DateTime base, int months) {
    final clean = dateOnly(base);
    final totalMonths = (clean.year * 12) + (clean.month - 1) + months;
    final targetYear = totalMonths ~/ 12;
    final targetMonth = (totalMonths % 12) + 1;
    final lastDayOfTargetMonth = DateTime.utc(targetYear, targetMonth + 1, 0).day;
    final clampedDay =
        clean.day > lastDayOfTargetMonth ? lastDayOfTargetMonth : clean.day;
    return DateTime.utc(targetYear, targetMonth, clampedDay);
  }

  /// Mengklasifikasikan status ED batch terhadap [referenceDate].
  static EdStatus classify({
    required DateTime tglEd,
    required DateTime referenceDate,
    int kuningBulan = 6,
    int merahBulan = 3,
  }) {
    final ed = dateOnly(tglEd);
    final today = dateOnly(referenceDate);

    // Aturan rencana_teknis.md Bab 4: Batch tgl_ed <= hari ini TIDAK BISA dipilih.
    if (!ed.isAfter(today)) {
      return EdStatus.kedaluwarsa;
    }

    final batasMerah = addCalendarMonths(today, merahBulan);
    if (!ed.isAfter(batasMerah)) {
      return EdStatus.kritis3Bulan;
    }

    final batasKuning = addCalendarMonths(today, kuningBulan);
    if (!ed.isAfter(batasKuning)) {
      return EdStatus.mendekati6Bulan;
    }

    return EdStatus.aman;
  }

  /// Menghitung sisa hari menuju tanggal kedaluwarsa (`<= 0` berarti sudah ED).
  static int sisaHari({
    required DateTime tglEd,
    required DateTime referenceDate,
  }) {
    final ed = dateOnly(tglEd);
    final today = dateOnly(referenceDate);
    return ed.difference(today).inDays;
  }

  /// Peringatan SOP-05 saat menerima barang dari PBF bila masa kedaluwarsa
  /// kurang dari 12 bulan dari tanggal terima.
  static bool isKurangDari12Bulan({
    required DateTime tglEd,
    required DateTime referenceDate,
  }) {
    final ed = dateOnly(tglEd);
    final batas12Bulan = addCalendarMonths(dateOnly(referenceDate), 12);
    return ed.isBefore(batas12Bulan);
  }
}

/// Kandidat batch beserta saldo stok dalam satuan dasar (`strip`) untuk alokasi FEFO.
class FefoBatchCandidate {
  const FefoBatchCandidate({
    required this.batchId,
    required this.noBatch,
    required this.tglEd,
    required this.hargaBeliPerSatuan,
    required this.saldoStrip,
    required this.createdAt,
  });

  final String batchId;
  final String noBatch;
  final DateTime tglEd;
  final int hargaBeliPerSatuan;
  final int saldoStrip;
  final DateTime createdAt;
}

/// Potongan alokasi pengambilan stok dari satu batch spesifik sesuai urutan FEFO.
class FefoAllocationSlice {
  const FefoAllocationSlice({
    required this.batchId,
    required this.noBatch,
    required this.tglEd,
    required this.qtyStrip,
    required this.hppPerSatuan,
  });

  final String batchId;
  final String noBatch;
  final DateTime tglEd;
  final int qtyStrip;
  final int hppPerSatuan;

  int get totalHpp => qtyStrip * hppPerSatuan;
}

/// Hasil evaluasi alokasi stok FEFO (First Expired, First Out).
class FefoAllocationResult {
  const FefoAllocationResult({
    required this.qtyDimintaStrip,
    required this.slices,
    required this.totalLayakJualStrip,
    required this.stokKedaluwarsaDiblokirStrip,
  });

  final int qtyDimintaStrip;
  final List<FefoAllocationSlice> slices;
  final int totalLayakJualStrip;
  final int stokKedaluwarsaDiblokirStrip;

  int get totalTerpenuhiStrip =>
      slices.fold<int>(0, (sum, item) => sum + item.qtyStrip);

  int get kurangStrip {
    final diff = qtyDimintaStrip - totalTerpenuhiStrip;
    return diff > 0 ? diff : 0;
  }

  int get totalHppRupiah =>
      slices.fold<int>(0, (sum, item) => sum + item.totalHpp);

  bool get isFulfilled => qtyDimintaStrip > 0 && kurangStrip == 0;

  /// Pesan penjelasan ramah kasir ketika alokasi gagal dipenuhi.
  String? get pesanPenolakan {
    if (qtyDimintaStrip <= 0) {
      return 'Jumlah penjualan minimal 1 satuan.';
    }
    if (isFulfilled) {
      return null;
    }
    if (totalLayakJualStrip == 0 && stokKedaluwarsaDiblokirStrip > 0) {
      return 'Stok layak jual habis. Terdapat $stokKedaluwarsaDiblokirStrip strip sudah kedaluwarsa dan otomatis diblokir.';
    }
    if (stokKedaluwarsaDiblokirStrip > 0) {
      return 'Stok layak jual hanya $totalLayakJualStrip strip (kurang $kurangStrip strip). Sebanyak $stokKedaluwarsaDiblokirStrip strip kedaluwarsa diblokir.';
    }
    return 'Stok tidak mencukupi (tersedia $totalLayakJualStrip strip, dibutuhkan $qtyDimintaStrip strip).';
  }
}

/// Mesin pengambil batch FEFO (First Expired, First Out) sesuai
/// `docs/rencana_teknis.md` Bab 4:
/// "Ambil batch dengan `tgl_ed` terdekat, `tgl_ed > hari ini`, dan stok > 0.
/// Bila qty melebihi satu batch, pecah ke batch berikutnya."
class FefoAllocator {
  FefoAllocator._();

  static FefoAllocationResult allocate({
    required List<FefoBatchCandidate> candidates,
    required int qtyStripDibutuhkan,
    required DateTime referenceDate,
  }) {
    if (qtyStripDibutuhkan <= 0) {
      return FefoAllocationResult(
        qtyDimintaStrip: qtyStripDibutuhkan,
        slices: const <FefoAllocationSlice>[],
        totalLayakJualStrip: 0,
        stokKedaluwarsaDiblokirStrip: 0,
      );
    }

    final today = EdClassifier.dateOnly(referenceDate);
    var expiredBlockedStrip = 0;
    final eligible = <FefoBatchCandidate>[];

    for (final c in candidates) {
      if (c.saldoStrip <= 0) {
        continue;
      }
      final edDate = EdClassifier.dateOnly(c.tglEd);
      if (!edDate.isAfter(today)) {
        expiredBlockedStrip += c.saldoStrip;
      } else {
        eligible.add(c);
      }
    }

    eligible.sort((a, b) {
      final edCmp = EdClassifier.dateOnly(a.tglEd)
          .compareTo(EdClassifier.dateOnly(b.tglEd));
      if (edCmp != 0) return edCmp;
      final createdCmp = a.createdAt.compareTo(b.createdAt);
      if (createdCmp != 0) return createdCmp;
      return a.batchId.compareTo(b.batchId);
    });

    final totalLayakJual =
        eligible.fold<int>(0, (sum, c) => sum + c.saldoStrip);

    var remaining = qtyStripDibutuhkan;
    final slices = <FefoAllocationSlice>[];

    for (final batch in eligible) {
      if (remaining <= 0) break;
      final taken =
          remaining <= batch.saldoStrip ? remaining : batch.saldoStrip;
      slices.add(
        FefoAllocationSlice(
          batchId: batch.batchId,
          noBatch: batch.noBatch,
          tglEd: batch.tglEd,
          qtyStrip: taken,
          hppPerSatuan: batch.hargaBeliPerSatuan,
        ),
      );
      remaining -= taken;
    }

    return FefoAllocationResult(
      qtyDimintaStrip: qtyStripDibutuhkan,
      slices: slices,
      totalLayakJualStrip: totalLayakJual,
      stokKedaluwarsaDiblokirStrip: expiredBlockedStrip,
    );
  }
}

/// Utilitas konversi satuan kemasan (`box` <-> `strip`) berbasis bilangan bulat (`int`).
class StokUnitConverter {
  StokUnitConverter._();

  /// Mengonversi jumlah `box` + tambahan `strip` menjadi total satuan dasar (`strip`).
  static int toBaseStrip({
    int qtyBox = 0,
    int qtyStrip = 0,
    required int isiPerBox,
  }) {
    if (isiPerBox < 1) {
      throw ArgumentError.value(
        isiPerBox,
        'isiPerBox',
        'Isi per box minimal 1',
      );
    }
    if (qtyBox < 0 || qtyStrip < 0) {
      throw ArgumentError('Jumlah box atau strip tidak boleh negatif');
    }
    return (qtyBox * isiPerBox) + qtyStrip;
  }

  /// Menampilkan ringkasan stok yang mudah dibaca pegawai apotek,
  /// contoh: `25 strip (2 box + 5 strip)` atau `20 strip (2 box)`.
  static String formatStokLengkap({
    required int totalStrip,
    required int isiPerBox,
    String satuanDasar = AppConstants.defaultSatuanDasar,
  }) {
    final cleanSatuan =
        satuanDasar.trim().isEmpty ? AppConstants.defaultSatuanDasar : satuanDasar.trim();
    final safeIsi = isiPerBox < 1 ? 1 : isiPerBox;

    if (safeIsi <= 1 || totalStrip.abs() < safeIsi) {
      return '$totalStrip $cleanSatuan';
    }

    final sign = totalStrip < 0 ? '-' : '';
    final absTotal = totalStrip.abs();
    final boxes = absTotal ~/ safeIsi;
    final rem = absTotal % safeIsi;

    if (rem == 0) {
      return '$totalStrip $cleanSatuan ($sign$boxes box)';
    }
    return '$totalStrip $cleanSatuan ($sign$boxes box + $rem $cleanSatuan)';
  }
}

/// Hasil perhitungan saran belanja untuk 1 produk yang stoknya di bawah minimum.
class SaranBelanjaItemCalc {
  const SaranBelanjaItemCalc({
    required this.perluPesan,
    required this.stokLayakJualStrip,
    required this.stokMinimumStrip,
    required this.terjual30HariStrip,
    required this.kebutuhan14HariStrip,
    required this.usulanBox,
    required this.usulanStrip,
    required this.estimasiSubtotalRupiah,
  });

  final bool perluPesan;
  final int stokLayakJualStrip;
  final int stokMinimumStrip;
  final int terjual30HariStrip;
  final int kebutuhan14HariStrip;
  final int usulanBox;
  final int usulanStrip;
  final int estimasiSubtotalRupiah;
}

/// Kalkulator Saran Belanja otomatis sesuai `docs/rencana_teknis.md` Bab 4:
/// "Produk dengan `stok < stok_minimum`. Usulan qty =
/// `max(stok_minimum * 2 - stok, rata2_jual_harian_30hr * 14 - stok)`,
/// dibulatkan ke atas per box" (murni integer, tanpa `double`).
class SaranBelanjaCalculator {
  SaranBelanjaCalculator._();

  static SaranBelanjaItemCalc hitung({
    required int stokLayakJualStrip,
    required int stokMinimumStrip,
    required int terjual30HariStrip,
    required int isiPerBox,
    required int hargaBeliPerStrip,
  }) {
    final safeStok = stokLayakJualStrip < 0 ? 0 : stokLayakJualStrip;
    final safeMin = stokMinimumStrip < 0 ? 0 : stokMinimumStrip;
    final safeJual30 = terjual30HariStrip < 0 ? 0 : terjual30HariStrip;
    final safeIsi = isiPerBox < 1 ? 1 : isiPerBox;
    final safeHarga = hargaBeliPerStrip < 0 ? 0 : hargaBeliPerStrip;

    // Pembulatan ke atas murni integer untuk (terjual30Hari * 14) / 30
    final kebutuhan14Hari = ((safeJual30 * 14) + 29) ~/ 30;

    if (safeStok >= safeMin) {
      return SaranBelanjaItemCalc(
        perluPesan: false,
        stokLayakJualStrip: safeStok,
        stokMinimumStrip: safeMin,
        terjual30HariStrip: safeJual30,
        kebutuhan14HariStrip: kebutuhan14Hari,
        usulanBox: 0,
        usulanStrip: 0,
        estimasiSubtotalRupiah: 0,
      );
    }

    final targetDariMin = (safeMin * 2) - safeStok;
    final targetDariPenjualan = kebutuhan14Hari - safeStok;
    var usulanMentahStrip =
        targetDariMin >= targetDariPenjualan ? targetDariMin : targetDariPenjualan;
    if (usulanMentahStrip < 1) {
      usulanMentahStrip = 1;
    }

    final usulanBox = (usulanMentahStrip + safeIsi - 1) ~/ safeIsi;
    final usulanStrip = usulanBox * safeIsi;

    return SaranBelanjaItemCalc(
      perluPesan: true,
      stokLayakJualStrip: safeStok,
      stokMinimumStrip: safeMin,
      terjual30HariStrip: safeJual30,
      kebutuhan14HariStrip: kebutuhan14Hari,
      usulanBox: usulanBox,
      usulanStrip: usulanStrip,
      estimasiSubtotalRupiah: usulanStrip * safeHarga,
    );
  }
}

/// Hasil rekonsiliasi uang fisik laci kasir saat tutup shift (`SOP-01`).
class RekonsiliasiShiftCalc {
  const RekonsiliasiShiftCalc({
    required this.modalAwal,
    required this.penjualanTunai,
    required this.penjualanQris,
    required this.pengeluaranDariLaci,
    required this.setoran,
    required this.kasSeharusnya,
    required this.kasFisik,
    required this.selisih,
    required this.wajibKeterangan,
  });

  final int modalAwal;
  final int penjualanTunai;
  final int penjualanQris;
  final int pengeluaranDariLaci;
  final int setoran;
  final int kasSeharusnya;
  final int kasFisik;
  final int selisih;
  final bool wajibKeterangan;
}

/// Kalkulator Kas Shift sesuai `docs/rencana_teknis.md` Bab 4 dan `SOP-01`:
/// `kas_seharusnya = modal_awal + penjualan_tunai - pengeluaran_dari_laci - setoran`.
/// Selisih `> Rp5.000` (kurang maupun lebih) wajib diisi keterangan.
class ShiftKasCalculator {
  ShiftKasCalculator._();

  static int hitungKasSeharusnya({
    required int modalAwal,
    required int penjualanTunai,
    required int pengeluaranDariLaci,
    int setoran = 0,
  }) {
    return modalAwal + penjualanTunai - pengeluaranDariLaci - setoran;
  }

  static RekonsiliasiShiftCalc hitungRekonsiliasi({
    required int modalAwal,
    required int penjualanTunai,
    int penjualanQris = 0,
    required int pengeluaranDariLaci,
    int setoran = 0,
    required int kasFisik,
    int batasWajibKeterangan = AppConstants.batasSelisihWajibKeteranganRupiah,
  }) {
    final seharusnya = hitungKasSeharusnya(
      modalAwal: modalAwal,
      penjualanTunai: penjualanTunai,
      pengeluaranDariLaci: pengeluaranDariLaci,
      setoran: setoran,
    );
    final selisih = kasFisik - seharusnya;

    return RekonsiliasiShiftCalc(
      modalAwal: modalAwal,
      penjualanTunai: penjualanTunai,
      penjualanQris: penjualanQris,
      pengeluaranDariLaci: pengeluaranDariLaci,
      setoran: setoran,
      kasSeharusnya: seharusnya,
      kasFisik: kasFisik,
      selisih: selisih,
      wajibKeterangan: selisih.abs() > batasWajibKeterangan,
    );
  }
}
