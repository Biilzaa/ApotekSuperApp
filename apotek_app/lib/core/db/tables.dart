import 'package:drift/drift.dart';

/// Root tabel outlet apotek.
@DataClassName('OutletRow')
class Outlets extends Table {
  TextColumn get id => text()();
  TextColumn get nama => text()();
  TextColumn get alamat => text()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Pengguna aplikasi per outlet (`pemilik` / `pegawai`) dengan autentikasi PIN.
@DataClassName('PenggunaRow')
class Penggunas extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get nama => text()();
  TextColumn get peran => text()();
  TextColumn get pinHash => text()();
  BoolColumn get aktif => boolean()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Pengaturan parameter operasional per outlet (1 baris per outlet).
@DataClassName('PengaturanRow')
class Pengaturans extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text().unique()();
  IntColumn get modalLaciDefault =>
      integer().withDefault(const Constant(300000))();
  IntColumn get batasDiskonPersen =>
      integer().withDefault(const Constant(5))();
  TextColumn get marginPerGolonganJson => text()();
  TextColumn get peringatanEdBulanJson =>
      text().withDefault(const Constant('[6,3]'))();
  BoolColumn get wajibFotoResep =>
      boolean().withDefault(const Constant(false))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Master supplier / Pedagang Besar Farmasi (PBF).
@DataClassName('SupplierRow')
class Suppliers extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get nama => text()();
  TextColumn get noWa => text().nullable()();
  IntColumn get terminHari => integer().withDefault(const Constant(0))();
  TextColumn get alamat => text().nullable()();
  TextColumn get catatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Master produk obat & alkes.
/// Catatan arsitektur: TIDAK ADA kolom `stok` di tabel ini.
/// Saldo stok selalu dihitung dari penjumlahan `MutasiStoks` (append-only).
@DataClassName('ProdukRow')
class Produks extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get barcode => text().nullable()();
  TextColumn get nama => text()();
  TextColumn get golongan => text()();
  TextColumn get kategori => text().nullable()();
  TextColumn get satuanDasar =>
      text().withDefault(const Constant('strip'))();
  IntColumn get isiPerBox => integer().withDefault(const Constant(1))();
  IntColumn get stokMinimum => integer().withDefault(const Constant(0))();
  IntColumn get marginPersen => integer().nullable()();
  IntColumn get hargaBeliTerakhir =>
      integer().withDefault(const Constant(0))();
  IntColumn get hargaJual => integer()();
  BoolColumn get perluCekHarga =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get wajibResep =>
      boolean().withDefault(const Constant(false))();
  TextColumn get rak => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Batch kedaluwarsa & HPP per penerimaan barang untuk logika FEFO.
@DataClassName('BatchRow')
class Batchs extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get produkId => text().references(Produks, #id)();
  TextColumn get noBatch => text()();
  DateTimeColumn get tglEd => dateTime()();
  IntColumn get hargaBeliPerSatuan => integer()();
  TextColumn get penerimaanId => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Kartu stok append-only (`terima`/`jual`/`retur_jual`/`retur_supplier`/`opname`/`musnah`).
/// Dilindungi trigger database agar tidak pernah bisa di-UPDATE atau di-DELETE.
@DataClassName('MutasiStokRow')
class MutasiStoks extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get batchId => text().references(Batchs, #id)();
  TextColumn get produkId => text().references(Produks, #id)();
  TextColumn get jenis => text()();
  IntColumn get qty => integer()();
  TextColumn get refId => text().nullable()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Header Purchase Order (Surat Pesanan) ke PBF.
@DataClassName('PurchaseOrderRow')
class PurchaseOrders extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get noPo => text()();
  TextColumn get supplierId => text().references(Suppliers, #id)();
  DateTimeColumn get tanggal => dateTime()();
  TextColumn get status =>
      text().withDefault(const Constant('menunggu_persetujuan'))();
  TextColumn get catatan => text().nullable()();
  TextColumn get disetujuiOleh => text().nullable()();
  DateTimeColumn get disetujuiPada => dateTime().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Detail item barang pada Purchase Order.
@DataClassName('PoItemRow')
class PoItems extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get poId => text().references(PurchaseOrders, #id)();
  TextColumn get produkId => text().references(Produks, #id)();
  IntColumn get qtyBox => integer()();
  IntColumn get isiPerBox => integer().withDefault(const Constant(1))();
  IntColumn get qtyStrip => integer()();
  IntColumn get hargaPerkiraanSatuan =>
      integer().withDefault(const Constant(0))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Header penerimaan faktur barang dari supplier/PBF.
@DataClassName('PenerimaanRow')
class Penerimaans extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get supplierId => text().references(Suppliers, #id)();
  TextColumn get poId => text().nullable().references(PurchaseOrders, #id)();
  TextColumn get noFaktur => text()();
  DateTimeColumn get tglFaktur => dateTime()();
  TextColumn get jenisBayar => text()();
  DateTimeColumn get jatuhTempo => dateTime().nullable()();
  IntColumn get totalRupiah => integer().withDefault(const Constant(0))();
  TextColumn get fotoFakturUrl => text().nullable()();
  TextColumn get catatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Detail item barang per batch yang diterima pada faktur penerimaan.
@DataClassName('PenerimaanItemRow')
class PenerimaanItems extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get penerimaanId => text().references(Penerimaans, #id)();
  TextColumn get produkId => text().references(Produks, #id)();
  TextColumn get batchId => text().nullable().references(Batchs, #id)();
  TextColumn get noBatch => text()();
  DateTimeColumn get tglEd => dateTime()();
  IntColumn get qty => integer()();
  IntColumn get hargaBeliPerSatuan => integer()();
  IntColumn get subtotal => integer()();
  TextColumn get selisihCatatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Daftar hutang dagang ke PBF dari penerimaan bertempo.
@DataClassName('HutangRow')
class Hutangs extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get penerimaanId => text().references(Penerimaans, #id)();
  TextColumn get supplierId => text().references(Suppliers, #id)();
  IntColumn get total => integer()();
  DateTimeColumn get jatuhTempo => dateTime()();
  TextColumn get status =>
      text().withDefault(const Constant('belum_lunas'))();
  DateTimeColumn get tglLunas => dateTime().nullable()();
  TextColumn get buktiUrl => text().nullable()();
  TextColumn get catatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Shift buka-tutup kasir dan rekonsiliasi uang fisik laci.
@DataClassName('ShiftRow')
class Shifts extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get penggunaBuka => text()();
  DateTimeColumn get waktuBuka => dateTime()();
  IntColumn get modalAwal => integer()();
  TextColumn get penggunaTutup => text().nullable()();
  DateTimeColumn get waktuTutup => dateTime().nullable()();
  IntColumn get kasFisik => integer().nullable()();
  IntColumn get kasSeharusnya => integer().nullable()();
  IntColumn get setoran => integer().withDefault(const Constant(0))();
  IntColumn get selisih => integer().nullable()();
  TextColumn get diterimaOleh => text().nullable()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('buka'))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Header transaksi penjualan kasir (final tidak dihapus, batal via pembalik).
@DataClassName('PenjualanRow')
class Penjualans extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get shiftId => text().references(Shifts, #id)();
  TextColumn get noStruk => text()();
  DateTimeColumn get waktu => dateTime()();
  IntColumn get subtotal => integer()();
  IntColumn get diskonPersen => integer().withDefault(const Constant(0))();
  IntColumn get diskonRupiah => integer().withDefault(const Constant(0))();
  IntColumn get total => integer()();
  TextColumn get metode => text()();
  IntColumn get dibayar => integer()();
  IntColumn get kembali => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('selesai'))();
  TextColumn get batalRefId => text().nullable()();
  TextColumn get catatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Detail item penjualan per batch FEFO beserta HPP akurat saat transaksi.
@DataClassName('PenjualanItemRow')
class PenjualanItems extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get penjualanId => text().references(Penjualans, #id)();
  TextColumn get produkId => text().references(Produks, #id)();
  TextColumn get batchId => text().references(Batchs, #id)();
  IntColumn get qty => integer()();
  IntColumn get harga => integer()();
  IntColumn get hpp => integer()();
  IntColumn get diskonItem => integer().withDefault(const Constant(0))();
  IntColumn get subtotal => integer()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Data resep dokter sederhana yang melekat pada transaksi penjualan obat keras.
@DataClassName('ResepRow')
class Reseps extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get penjualanId => text().references(Penjualans, #id)();
  TextColumn get namaPasien => text()();
  TextColumn get namaDokter => text()();
  TextColumn get fotoUrl => text().nullable()();
  TextColumn get catatan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Catatan pengeluaran kas/rekening termasuk biaya operasional & prive pemilik.
@DataClassName('PengeluaranRow')
class Pengeluarans extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get shiftId => text().nullable().references(Shifts, #id)();
  TextColumn get kategori => text()();
  IntColumn get jumlah => integer()();
  TextColumn get sumber => text()();
  DateTimeColumn get waktu => dateTime()();
  TextColumn get keterangan => text().nullable()();
  TextColumn get fotoNotaUrl => text().nullable()();
  TextColumn get hutangId => text().nullable().references(Hutangs, #id)();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Header sesi stok opname (penuh maupun parsial per rak).
@DataClassName('StokOpnameRow')
class StokOpnames extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  DateTimeColumn get tanggal => dateTime()();
  TextColumn get rakFilter => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('draft'))();
  TextColumn get catatan => text().nullable()();
  TextColumn get disetujuiOleh => text().nullable()();
  DateTimeColumn get disetujuiPada => dateTime().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Detail perhitungan stok sistem vs fisik per batch pada sesi stok opname.
@DataClassName('OpnameItemRow')
class OpnameItems extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get opnameId => text().references(StokOpnames, #id)();
  TextColumn get produkId => text().references(Produks, #id)();
  TextColumn get batchId => text().references(Batchs, #id)();
  IntColumn get qtySistem => integer()();
  IntColumn get qtyFisik => integer()();
  IntColumn get selisihQty => integer()();
  IntColumn get hargaBeliSatuan => integer().withDefault(const Constant(0))();
  TextColumn get keterangan => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Permintaan dan keputusan persetujuan pemilik untuk aksi sensitif.
@DataClassName('PersetujuanRow')
class Persetujuans extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get jenis => text()();
  TextColumn get tabelTarget => text().nullable()();
  TextColumn get refId => text()();
  TextColumn get dataJson => text()();
  TextColumn get alasan => text().nullable()();
  TextColumn get dimintaOleh => text()();
  TextColumn get status => text()();
  TextColumn get diputusOleh => text().nullable()();
  DateTimeColumn get diputusPada => dateTime().nullable()();
  TextColumn get metode => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Jejak audit aktivitas pengguna (nilai sebelum & sesudah perubahan).
@DataClassName('LogAktivitasRow')
class LogAktivitass extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get penggunaId => text()();
  TextColumn get aksi => text()();
  TextColumn get tabel => text()();
  TextColumn get refId => text()();
  TextColumn get sebelumJson => text().nullable()();
  TextColumn get sesudahJson => text().nullable()();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}

/// Antrian lokal outbox untuk sinkronisasi offline-first ke Supabase.
@DataClassName('OutboxRow')
class Outboxs extends Table {
  TextColumn get id => text()();
  TextColumn get outletId => text()();
  TextColumn get tabel => text()();
  TextColumn get recordId => text()();
  TextColumn get op => text()();
  TextColumn get payloadJson => text()();
  IntColumn get percobaan => integer().withDefault(const Constant(0))();
  TextColumn get status => text().withDefault(const Constant('menunggu'))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => <Column<Object>>{id};
}
