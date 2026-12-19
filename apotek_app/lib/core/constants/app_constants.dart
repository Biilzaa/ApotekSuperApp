/// Konstanta domain inti Apotek SuperApp sesuai `docs/rancangan_dan_sop.md`
/// dan `docs/rencana_teknis.md`.
library;

class AppConstants {
  AppConstants._();

  static const String appName = 'Apotek SuperApp';
  static const String defaultOutletName = 'Apotek Sehat';
  static const String defaultSatuanDasar = 'strip';

  /// Standar modal awal laci per shift: Rp300.000 (SOP-01 & Bab 10).
  static const int defaultModalLaciRupiah = 300000;

  /// Batas diskon maksimal tanpa persetujuan pemilik: 5% (Bab 10).
  static const int defaultBatasDiskonPersen = 5;

  /// Batas selisih kas wajib keterangan: Rp5.000 (SOP-01).
  static const int batasSelisihWajibKeteranganRupiah = 5000;

  /// Peringatan kedaluwarsa dalam bulan: kuning <= 6 bln, merah <= 3 bln.
  static const List<int> defaultPeringatanEdBulan = <int>[6, 3];

  /// Kelipatan pembulatan harga jual obat (Rp500 terdekat).
  static const int kelipatanPembulatanHarga = 500;
}

/// Peran pengguna sesuai `docs/rencana_teknis.md` Bab 3 (`pemilik`/`pegawai`).
enum PeranPengguna {
  pemilik('pemilik', 'Pemilik'),
  pegawai('pegawai', 'Pegawai');

  const PeranPengguna(this.kode, this.label);

  final String kode;
  final String label;

  bool get isPemilik => this == PeranPengguna.pemilik;

  static PeranPengguna fromKode(String raw) {
    for (final peran in PeranPengguna.values) {
      if (peran.kode == raw) return peran;
    }
    throw ArgumentError.value(raw, 'raw', 'Peran pengguna tidak dikenal');
  }
}

/// Golongan obat/barang beserta margin default sesuai `docs/rancangan_dan_sop.md`
/// Bab 4.1 dan Bab 10:
/// Bebas 15%, Bebas Terbatas 15%, Keras 20%, Alkes/Kosmetik/Suplemen 25%.
enum GolonganObat {
  bebas('bebas', 'Obat Bebas', 15, false),
  bebasTerbatas('bebas_terbatas', 'Bebas Terbatas', 15, false),
  keras('keras', 'Obat Keras', 20, true),
  alkes('alkes', 'Alat Kesehatan', 25, false),
  suplemen('suplemen', 'Suplemen', 25, false),
  kosmetik('kosmetik', 'Kosmetik', 25, false),
  lainnya('lainnya', 'Lainnya', 15, false);

  const GolonganObat(
    this.kode,
    this.label,
    this.defaultMarginPersen,
    this.defaultWajibResep,
  );

  final String kode;
  final String label;
  final int defaultMarginPersen;
  final bool defaultWajibResep;

  static Map<String, int> get defaultMarginMap => <String, int>{
    for (final g in GolonganObat.values) g.kode: g.defaultMarginPersen,
  };

  static GolonganObat fromKode(String raw) {
    for (final g in GolonganObat.values) {
      if (g.kode == raw) return g;
    }
    return GolonganObat.lainnya;
  }
}

/// Jenis mutasi stok append-only sesuai `docs/rencana_teknis.md` Bab 3.
enum JenisMutasiStok {
  terima('terima', 'Penerimaan Barang'),
  jual('jual', 'Penjualan'),
  returJual('retur_jual', 'Retur Penjualan'),
  returSupplier('retur_supplier', 'Retur ke Supplier'),
  opname('opname', 'Penyesuaian Opname'),
  musnah('musnah', 'Pemusnahan');

  const JenisMutasiStok(this.kode, this.label);

  final String kode;
  final String label;

  static JenisMutasiStok fromKode(String raw) {
    for (final j in JenisMutasiStok.values) {
      if (j.kode == raw) return j;
    }
    throw ArgumentError.value(raw, 'raw', 'Jenis mutasi stok tidak dikenal');
  }
}

/// Jenis aksi sensitif yang wajib melewati tabel `persetujuan`.
enum JenisPersetujuan {
  batalTransaksi('batal_transaksi', 'Batal Transaksi'),
  ubahHargaJual('ubah_harga_jual', 'Ubah Harga Saat Jual'),
  diskonLebih('diskon_lebih', 'Diskon di Atas Batas'),
  hasilOpname('hasil_opname', 'Hasil Stok Opname'),
  hapusMaster('hapus_master', 'Hapus Master Data'),
  purchaseOrder('purchase_order', 'Persetujuan PO');

  const JenisPersetujuan(this.kode, this.label);

  final String kode;
  final String label;
}

/// Status persetujuan pemilik.
enum StatusPersetujuan {
  menunggu('menunggu', 'Menunggu'),
  disetujui('disetujui', 'Disetujui'),
  ditolak('ditolak', 'Ditolak');

  const StatusPersetujuan(this.kode, this.label);

  final String kode;
  final String label;
}
