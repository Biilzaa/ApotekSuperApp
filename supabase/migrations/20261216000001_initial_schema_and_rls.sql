-- =============================================================================
-- Apotek SuperApp - Migrasi Awal Skema Cloud PostgreSQL, RLS, & RPC sync_push
-- Prinsip:
--   1. Semua ID menggunakan UUID (dibuat di perangkat untuk offline-first).
--   2. Semua nilai uang (rupiah), stok/qty (strip), dan margin (%) memakai
--      BIGINT / INTEGER. Tidak ada FLOAT / NUMERIC desimal untuk uang & stok.
--   3. Saldo stok TIDAK disimpan di tabel produk; hanya lewat mutasi_stok
--      (append-only, UPDATE & DELETE diblokir oleh trigger).
--   4. Isolasi multi-outlet ketat menggunakan Row Level Security (RLS)
--      berbasis public.current_outlet_id().
-- =============================================================================

BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- -----------------------------------------------------------------------------
-- 1. Tabel Inti Outlet & Pemetaan Akun Perangkat (Device Auth -> Outlet)
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.outlet (
  id uuid PRIMARY KEY,
  nama text NOT NULL,
  alamat text NOT NULL DEFAULT '',
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.device_outlets (
  auth_user_id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  device_label text NOT NULL DEFAULT 'tablet-apotek',
  aktif boolean NOT NULL DEFAULT true,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_device_outlets_outlet
  ON public.device_outlets(outlet_id)
  WHERE aktif = true;

-- Helper penentu outlet aktif dari klaim JWT app_metadata.outlet_id
-- atau tabel pemetaan akun perangkat device_outlets.
CREATE OR REPLACE FUNCTION public.current_outlet_id()
RETURNS uuid
LANGUAGE plpgsql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_claim text;
  v_outlet_id uuid;
BEGIN
  v_claim := COALESCE(
    auth.jwt() -> 'app_metadata' ->> 'outlet_id',
    auth.jwt() ->> 'outlet_id'
  );

  IF v_claim IS NOT NULL AND v_claim <> '' THEN
    BEGIN
      RETURN v_claim::uuid;
    EXCEPTION WHEN invalid_text_representation THEN
      -- Lanjut cek tabel device_outlets bila format klaim tidak valid.
      NULL;
    END;
  END IF;

  IF auth.uid() IS NOT NULL THEN
    SELECT d.outlet_id
      INTO v_outlet_id
      FROM public.device_outlets d
     WHERE d.auth_user_id = auth.uid()
       AND d.aktif = true
     LIMIT 1;
    RETURN v_outlet_id;
  END IF;

  RETURN NULL;
END;
$$;

REVOKE ALL ON FUNCTION public.current_outlet_id() FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.current_outlet_id() TO authenticated, service_role;

-- -----------------------------------------------------------------------------
-- 2. Tabel Master, Stok, Pembelian, Kasir, Kas, Persetujuan, & Audit Log
-- -----------------------------------------------------------------------------

CREATE TABLE IF NOT EXISTS public.pengguna (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  nama text NOT NULL,
  peran text NOT NULL CHECK (peran IN ('pemilik', 'pegawai')),
  pin_hash text NOT NULL,
  aktif boolean NOT NULL DEFAULT true,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.pengaturan (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL UNIQUE REFERENCES public.outlet(id) ON DELETE RESTRICT,
  modal_laci_default bigint NOT NULL DEFAULT 300000 CHECK (modal_laci_default >= 0),
  batas_diskon_persen integer NOT NULL DEFAULT 5 CHECK (batas_diskon_persen BETWEEN 0 AND 100),
  margin_per_golongan_json jsonb NOT NULL DEFAULT '{"bebas":15,"bebas_terbatas":15,"keras":20,"alkes":25,"suplemen":25,"kosmetik":25,"lainnya":15}'::jsonb,
  peringatan_ed_bulan_json jsonb NOT NULL DEFAULT '[6,3]'::jsonb,
  wajib_foto_resep boolean NOT NULL DEFAULT false,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.supplier (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  nama text NOT NULL,
  no_wa text,
  termin_hari integer NOT NULL DEFAULT 0 CHECK (termin_hari >= 0),
  alamat text,
  catatan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

-- Catatan penting: TIDAK ADA kolom stok pada tabel produk.
CREATE TABLE IF NOT EXISTS public.produk (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  barcode text,
  nama text NOT NULL,
  golongan text NOT NULL,
  kategori text,
  satuan_dasar text NOT NULL DEFAULT 'strip',
  isi_per_box integer NOT NULL DEFAULT 1 CHECK (isi_per_box >= 1),
  stok_minimum integer NOT NULL DEFAULT 0 CHECK (stok_minimum >= 0),
  margin_persen integer CHECK (margin_persen IS NULL OR margin_persen >= 0),
  harga_beli_terakhir bigint NOT NULL DEFAULT 0 CHECK (harga_beli_terakhir >= 0),
  harga_jual bigint NOT NULL CHECK (harga_jual >= 0),
  perlu_cek_harga boolean NOT NULL DEFAULT false,
  wajib_resep boolean NOT NULL DEFAULT false,
  rak text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE UNIQUE INDEX IF NOT EXISTS idx_produk_outlet_barcode_active
  ON public.produk(outlet_id, barcode)
  WHERE deleted_at IS NULL AND barcode IS NOT NULL AND barcode <> '';

CREATE INDEX IF NOT EXISTS idx_produk_outlet_nama
  ON public.produk(outlet_id, nama)
  WHERE deleted_at IS NULL;

CREATE TABLE IF NOT EXISTS public.batch (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  produk_id uuid NOT NULL REFERENCES public.produk(id) ON DELETE RESTRICT,
  no_batch text NOT NULL,
  tgl_ed date NOT NULL,
  harga_beli_per_satuan bigint NOT NULL CHECK (harga_beli_per_satuan >= 0),
  penerimaan_id uuid,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE INDEX IF NOT EXISTS idx_batch_outlet_produk_ed
  ON public.batch(outlet_id, produk_id, tgl_ed)
  WHERE deleted_at IS NULL;

CREATE TABLE IF NOT EXISTS public.mutasi_stok (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  batch_id uuid NOT NULL REFERENCES public.batch(id) ON DELETE RESTRICT,
  produk_id uuid NOT NULL REFERENCES public.produk(id) ON DELETE RESTRICT,
  jenis text NOT NULL CHECK (jenis IN ('terima', 'jual', 'retur_jual', 'retur_supplier', 'opname', 'musnah')),
  qty integer NOT NULL CHECK (qty <> 0),
  ref_id uuid,
  keterangan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE INDEX IF NOT EXISTS idx_mutasi_stok_outlet_batch
  ON public.mutasi_stok(outlet_id, batch_id);

CREATE INDEX IF NOT EXISTS idx_mutasi_stok_outlet_produk
  ON public.mutasi_stok(outlet_id, produk_id, created_at);

-- Trigger append-only: menolak keras UPDATE dan DELETE pada mutasi_stok.
CREATE OR REPLACE FUNCTION public.prevent_mutasi_stok_mutation()
RETURNS trigger
LANGUAGE plpgsql
AS $$
BEGIN
  RAISE EXCEPTION 'mutasi_stok bersifat append-only dan tidak boleh diubah atau dihapus';
END;
$$;

DROP TRIGGER IF EXISTS trg_mutasi_stok_append_only ON public.mutasi_stok;
CREATE TRIGGER trg_mutasi_stok_append_only
  BEFORE UPDATE OR DELETE ON public.mutasi_stok
  FOR EACH ROW
  EXECUTE FUNCTION public.prevent_mutasi_stok_mutation();

CREATE TABLE IF NOT EXISTS public.purchase_order (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  no_po text NOT NULL,
  supplier_id uuid NOT NULL REFERENCES public.supplier(id) ON DELETE RESTRICT,
  tanggal timestamptz NOT NULL,
  status text NOT NULL DEFAULT 'menunggu_persetujuan',
  catatan text,
  disetujui_oleh uuid,
  disetujui_pada timestamptz,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.po_item (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  po_id uuid NOT NULL REFERENCES public.purchase_order(id) ON DELETE RESTRICT,
  produk_id uuid NOT NULL REFERENCES public.produk(id) ON DELETE RESTRICT,
  qty_box integer NOT NULL CHECK (qty_box > 0),
  isi_per_box integer NOT NULL DEFAULT 1 CHECK (isi_per_box >= 1),
  qty_strip integer NOT NULL CHECK (qty_strip > 0),
  harga_perkiraan_satuan bigint NOT NULL DEFAULT 0 CHECK (harga_perkiraan_satuan >= 0),
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.penerimaan (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  supplier_id uuid NOT NULL REFERENCES public.supplier(id) ON DELETE RESTRICT,
  po_id uuid REFERENCES public.purchase_order(id) ON DELETE RESTRICT,
  no_faktur text NOT NULL,
  tgl_faktur date NOT NULL,
  jenis_bayar text NOT NULL CHECK (jenis_bayar IN ('tunai', 'tempo')),
  jatuh_tempo date,
  total_rupiah bigint NOT NULL DEFAULT 0 CHECK (total_rupiah >= 0),
  foto_faktur_url text,
  catatan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.penerimaan_item (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  penerimaan_id uuid NOT NULL REFERENCES public.penerimaan(id) ON DELETE RESTRICT,
  produk_id uuid NOT NULL REFERENCES public.produk(id) ON DELETE RESTRICT,
  batch_id uuid REFERENCES public.batch(id) ON DELETE RESTRICT,
  no_batch text NOT NULL,
  tgl_ed date NOT NULL,
  qty integer NOT NULL CHECK (qty > 0),
  harga_beli_per_satuan bigint NOT NULL CHECK (harga_beli_per_satuan >= 0),
  subtotal bigint NOT NULL CHECK (subtotal >= 0),
  selisih_catatan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.hutang (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  penerimaan_id uuid NOT NULL REFERENCES public.penerimaan(id) ON DELETE RESTRICT,
  supplier_id uuid NOT NULL REFERENCES public.supplier(id) ON DELETE RESTRICT,
  total bigint NOT NULL CHECK (total >= 0),
  jatuh_tempo date NOT NULL,
  status text NOT NULL DEFAULT 'belum_lunas' CHECK (status IN ('belum_lunas', 'lunas')),
  tgl_lunas date,
  bukti_url text,
  catatan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.shift (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  pengguna_buka uuid NOT NULL,
  waktu_buka timestamptz NOT NULL,
  modal_awal bigint NOT NULL CHECK (modal_awal >= 0),
  pengguna_tutup uuid,
  waktu_tutup timestamptz,
  kas_fisik bigint,
  kas_seharusnya bigint,
  setoran bigint NOT NULL DEFAULT 0 CHECK (setoran >= 0),
  selisih bigint,
  diterima_oleh uuid,
  keterangan text,
  status text NOT NULL DEFAULT 'buka' CHECK (status IN ('buka', 'tutup')),
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.penjualan (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  shift_id uuid NOT NULL REFERENCES public.shift(id) ON DELETE RESTRICT,
  no_struk text NOT NULL,
  waktu timestamptz NOT NULL,
  subtotal bigint NOT NULL CHECK (subtotal >= 0),
  diskon_persen integer NOT NULL DEFAULT 0 CHECK (diskon_persen BETWEEN 0 AND 100),
  diskon_rupiah bigint NOT NULL DEFAULT 0 CHECK (diskon_rupiah >= 0),
  total bigint NOT NULL CHECK (total >= 0),
  metode text NOT NULL CHECK (metode IN ('tunai', 'qris')),
  dibayar bigint NOT NULL CHECK (dibayar >= 0),
  kembali bigint NOT NULL DEFAULT 0 CHECK (kembali >= 0),
  status text NOT NULL DEFAULT 'selesai' CHECK (status IN ('selesai', 'dibatalkan', 'pembalik')),
  batal_ref_id uuid,
  catatan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.penjualan_item (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  penjualan_id uuid NOT NULL REFERENCES public.penjualan(id) ON DELETE RESTRICT,
  produk_id uuid NOT NULL REFERENCES public.produk(id) ON DELETE RESTRICT,
  batch_id uuid NOT NULL REFERENCES public.batch(id) ON DELETE RESTRICT,
  qty integer NOT NULL CHECK (qty <> 0),
  harga bigint NOT NULL CHECK (harga >= 0),
  hpp bigint NOT NULL CHECK (hpp >= 0),
  diskon_item bigint NOT NULL DEFAULT 0 CHECK (diskon_item >= 0),
  subtotal bigint NOT NULL,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.resep (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  penjualan_id uuid NOT NULL REFERENCES public.penjualan(id) ON DELETE RESTRICT,
  nama_pasien text NOT NULL,
  nama_dokter text NOT NULL,
  foto_url text,
  catatan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.pengeluaran (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  shift_id uuid REFERENCES public.shift(id) ON DELETE RESTRICT,
  kategori text NOT NULL,
  jumlah bigint NOT NULL CHECK (jumlah >= 0),
  sumber text NOT NULL CHECK (sumber IN ('laci', 'rekening')),
  waktu timestamptz NOT NULL,
  keterangan text,
  foto_nota_url text,
  hutang_id uuid REFERENCES public.hutang(id) ON DELETE RESTRICT,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.stok_opname (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  tanggal timestamptz NOT NULL,
  rak_filter text,
  status text NOT NULL DEFAULT 'draft' CHECK (status IN ('draft', 'menunggu_persetujuan', 'disetujui', 'ditolak')),
  catatan text,
  disetujui_oleh uuid,
  disetujui_pada timestamptz,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.opname_item (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  opname_id uuid NOT NULL REFERENCES public.stok_opname(id) ON DELETE RESTRICT,
  produk_id uuid NOT NULL REFERENCES public.produk(id) ON DELETE RESTRICT,
  batch_id uuid NOT NULL REFERENCES public.batch(id) ON DELETE RESTRICT,
  qty_sistem integer NOT NULL,
  qty_fisik integer NOT NULL CHECK (qty_fisik >= 0),
  selisih_qty integer NOT NULL,
  harga_beli_satuan bigint NOT NULL DEFAULT 0 CHECK (harga_beli_satuan >= 0),
  keterangan text,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE TABLE IF NOT EXISTS public.persetujuan (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  jenis text NOT NULL,
  tabel_target text,
  ref_id uuid NOT NULL,
  data_json jsonb NOT NULL DEFAULT '{}'::jsonb,
  alasan text,
  diminta_oleh uuid NOT NULL,
  status text NOT NULL DEFAULT 'menunggu' CHECK (status IN ('menunggu', 'disetujui', 'ditolak')),
  diputus_oleh uuid,
  diputus_pada timestamptz,
  metode text CHECK (metode IS NULL OR metode IN ('hp', 'pin')),
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE INDEX IF NOT EXISTS idx_persetujuan_outlet_status
  ON public.persetujuan(outlet_id, status, created_at)
  WHERE deleted_at IS NULL;

CREATE TABLE IF NOT EXISTS public.log_aktivitas (
  id uuid PRIMARY KEY,
  outlet_id uuid NOT NULL REFERENCES public.outlet(id) ON DELETE RESTRICT,
  pengguna_id uuid NOT NULL,
  aksi text NOT NULL,
  tabel text NOT NULL,
  ref_id uuid NOT NULL,
  sebelum_json jsonb,
  sesudah_json jsonb,
  created_by uuid,
  created_at timestamptz NOT NULL DEFAULT now(),
  updated_at timestamptz NOT NULL DEFAULT now(),
  deleted_at timestamptz
);

CREATE INDEX IF NOT EXISTS idx_log_aktivitas_outlet_waktu
  ON public.log_aktivitas(outlet_id, created_at DESC);

-- Indeks updated_at pada seluruh tabel bisnis untuk sinkronisasi pull inkremental.
CREATE INDEX IF NOT EXISTS idx_pengguna_outlet_updated ON public.pengguna(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_supplier_outlet_updated ON public.supplier(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_produk_outlet_updated ON public.produk(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_batch_outlet_updated ON public.batch(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_po_outlet_updated ON public.purchase_order(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_penerimaan_outlet_updated ON public.penerimaan(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_hutang_outlet_updated ON public.hutang(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_shift_outlet_updated ON public.shift(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_penjualan_outlet_updated ON public.penjualan(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_pengeluaran_outlet_updated ON public.pengeluaran(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_opname_outlet_updated ON public.stok_opname(outlet_id, updated_at);
CREATE INDEX IF NOT EXISTS idx_persetujuan_outlet_updated ON public.persetujuan(outlet_id, updated_at);

-- -----------------------------------------------------------------------------
-- 3. Row Level Security (RLS) Isolasi Ketat per outlet_id
-- -----------------------------------------------------------------------------

ALTER TABLE public.outlet ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.device_outlets ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pengguna ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pengaturan ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.supplier ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.produk ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.batch ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.mutasi_stok ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.purchase_order ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.po_item ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.penerimaan ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.penerimaan_item ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.hutang ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.shift ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.penjualan ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.penjualan_item ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.resep ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pengeluaran ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.stok_opname ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.opname_item ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.persetujuan ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.log_aktivitas ENABLE ROW LEVEL SECURITY;

-- Policy khusus tabel root outlet & device_outlets
DROP POLICY IF EXISTS outlet_tenant_select ON public.outlet;
CREATE POLICY outlet_tenant_select ON public.outlet
  FOR SELECT TO authenticated
  USING (id = public.current_outlet_id());

DROP POLICY IF EXISTS outlet_tenant_update ON public.outlet;
CREATE POLICY outlet_tenant_update ON public.outlet
  FOR UPDATE TO authenticated
  USING (id = public.current_outlet_id())
  WITH CHECK (id = public.current_outlet_id());

DROP POLICY IF EXISTS device_outlets_self_select ON public.device_outlets;
CREATE POLICY device_outlets_self_select ON public.device_outlets
  FOR SELECT TO authenticated
  USING (auth_user_id = auth.uid());

-- Policy khusus mutasi_stok: HANYA SELECT & INSERT (append-only, tanpa UPDATE/DELETE)
DROP POLICY IF EXISTS mutasi_stok_tenant_select ON public.mutasi_stok;
CREATE POLICY mutasi_stok_tenant_select ON public.mutasi_stok
  FOR SELECT TO authenticated
  USING (outlet_id = public.current_outlet_id());

DROP POLICY IF EXISTS mutasi_stok_tenant_insert ON public.mutasi_stok;
CREATE POLICY mutasi_stok_tenant_insert ON public.mutasi_stok
  FOR INSERT TO authenticated
  WITH CHECK (outlet_id = public.current_outlet_id());

-- Helper DO block untuk memasang policy isolasi outlet_id pada seluruh tabel bisnis lainnya
DO $$
DECLARE
  t text;
  tables text[] := ARRAY[
    'pengguna',
    'pengaturan',
    'supplier',
    'produk',
    'batch',
    'purchase_order',
    'po_item',
    'penerimaan',
    'penerimaan_item',
    'hutang',
    'shift',
    'penjualan',
    'penjualan_item',
    'resep',
    'pengeluaran',
    'stok_opname',
    'opname_item',
    'persetujuan',
    'log_aktivitas'
  ];
BEGIN
  FOREACH t IN ARRAY tables LOOP
    EXECUTE format('DROP POLICY IF EXISTS %I ON public.%I;', t || '_tenant_isolation', t);
    EXECUTE format(
      'CREATE POLICY %I ON public.%I FOR ALL TO authenticated USING (outlet_id = public.current_outlet_id()) WITH CHECK (outlet_id = public.current_outlet_id());',
      t || '_tenant_isolation',
      t
    );
  END LOOP;
END;
$$;

-- -----------------------------------------------------------------------------
-- 4. RPC Sinkronisasi Outbox Offline-First: public.sync_push(items jsonb)
-- -----------------------------------------------------------------------------
-- Menerima array JSON item outbox:
-- [
--   {
--     "id": "uuid-outbox",
--     "tabel": "produk" | "produks",
--     "record_id": "uuid-record",
--     "op": "upsert" | "insert" | "soft_delete",
--     "payload": { ... snake_case ... }
--   }
-- ]
-- Menggunakan SECURITY INVOKER agar seluruh kebijakan RLS & trigger tetap berlaku!

CREATE OR REPLACE FUNCTION public.normalize_sync_table_name(raw_name text)
RETURNS text
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT CASE lower(trim(raw_name))
    WHEN 'outlet' THEN 'outlet'
    WHEN 'outlets' THEN 'outlet'
    WHEN 'pengguna' THEN 'pengguna'
    WHEN 'penggunas' THEN 'pengguna'
    WHEN 'pengaturan' THEN 'pengaturan'
    WHEN 'pengaturans' THEN 'pengaturan'
    WHEN 'supplier' THEN 'supplier'
    WHEN 'suppliers' THEN 'supplier'
    WHEN 'produk' THEN 'produk'
    WHEN 'produks' THEN 'produk'
    WHEN 'batch' THEN 'batch'
    WHEN 'batchs' THEN 'batch'
    WHEN 'mutasi_stok' THEN 'mutasi_stok'
    WHEN 'mutasi_stoks' THEN 'mutasi_stok'
    WHEN 'purchase_order' THEN 'purchase_order'
    WHEN 'purchase_orders' THEN 'purchase_order'
    WHEN 'po_item' THEN 'po_item'
    WHEN 'po_items' THEN 'po_item'
    WHEN 'penerimaan' THEN 'penerimaan'
    WHEN 'penerimaans' THEN 'penerimaan'
    WHEN 'penerimaan_item' THEN 'penerimaan_item'
    WHEN 'penerimaan_items' THEN 'penerimaan_item'
    WHEN 'hutang' THEN 'hutang'
    WHEN 'hutangs' THEN 'hutang'
    WHEN 'shift' THEN 'shift'
    WHEN 'shifts' THEN 'shift'
    WHEN 'penjualan' THEN 'penjualan'
    WHEN 'penjualans' THEN 'penjualan'
    WHEN 'penjualan_item' THEN 'penjualan_item'
    WHEN 'penjualan_items' THEN 'penjualan_item'
    WHEN 'resep' THEN 'resep'
    WHEN 'reseps' THEN 'resep'
    WHEN 'pengeluaran' THEN 'pengeluaran'
    WHEN 'pengeluarans' THEN 'pengeluaran'
    WHEN 'stok_opname' THEN 'stok_opname'
    WHEN 'stok_opnames' THEN 'stok_opname'
    WHEN 'opname_item' THEN 'opname_item'
    WHEN 'opname_items' THEN 'opname_item'
    WHEN 'persetujuan' THEN 'persetujuan'
    WHEN 'persetujuans' THEN 'persetujuan'
    WHEN 'log_aktivitas' THEN 'log_aktivitas'
    WHEN 'log_aktivitass' THEN 'log_aktivitas'
    ELSE NULL
  END;
$$;

CREATE OR REPLACE FUNCTION public.camel_to_snake(input_key text)
RETURNS text
LANGUAGE sql
IMMUTABLE
AS $$
  SELECT lower(regexp_replace(input_key, '([a-z0-9])([A-Z])', '\1_\2', 'g'));
$$;

CREATE OR REPLACE FUNCTION public.sync_push(items jsonb)
RETURNS jsonb
LANGUAGE plpgsql
SECURITY INVOKER
SET search_path = public
AS $$
DECLARE
  v_outlet_id uuid := public.current_outlet_id();
  v_item jsonb;
  v_outbox_id text;
  v_target_table text;
  v_op text;
  v_record_id uuid;
  v_raw_payload jsonb;
  v_norm_payload jsonb;
  v_cols text;
  v_update_set text;
  v_processed_ids jsonb := '[]'::jsonb;
  v_count integer := 0;
BEGIN
  IF v_outlet_id IS NULL THEN
    RAISE EXCEPTION 'Akses ditolak: akun perangkat belum terhubung ke outlet aktif';
  END IF;

  IF items IS NULL OR jsonb_typeof(items) <> 'array' THEN
    RAISE EXCEPTION 'Argumen items harus berupa JSON array';
  END IF;

  IF jsonb_array_length(items) > 500 THEN
    RAISE EXCEPTION 'Ukuran batch sync_push melebihi batas maksimum 500 item';
  END IF;

  FOR v_item IN SELECT value FROM jsonb_array_elements(items) LOOP
    v_outbox_id := COALESCE(v_item ->> 'id', '');
    v_target_table := public.normalize_sync_table_name(v_item ->> 'tabel');
    v_op := lower(COALESCE(v_item ->> 'op', 'upsert'));
    v_record_id := COALESCE(v_item ->> 'record_id', v_item ->> 'recordId')::uuid;
    v_raw_payload := COALESCE(v_item -> 'payload', '{}'::jsonb);

    IF v_target_table IS NULL THEN
      RAISE EXCEPTION 'Tabel sinkronisasi tidak diizinkan: %', COALESCE(v_item ->> 'tabel', '<null>');
    END IF;

    IF v_op NOT IN ('upsert', 'insert', 'soft_delete') THEN
      RAISE EXCEPTION 'Operasi sinkronisasi tidak didukung: %', v_op;
    END IF;

    -- Normalisasi key payload dari camelCase ke snake_case dan paksa outlet_id sesuai sesi aktif.
    SELECT COALESCE(jsonb_object_agg(public.camel_to_snake(k), val), '{}'::jsonb)
      INTO v_norm_payload
      FROM jsonb_each(v_raw_payload) AS e(k, val);

    IF v_target_table <> 'outlet' THEN
      v_norm_payload := v_norm_payload || jsonb_build_object(
        'id', v_record_id,
        'outlet_id', v_outlet_id
      );
    ELSE
      IF v_record_id <> v_outlet_id THEN
        RAISE EXCEPTION 'Tidak diizinkan mengubah data outlet lain';
      END IF;
      v_norm_payload := v_norm_payload || jsonb_build_object('id', v_outlet_id);
    END IF;

    IF v_op = 'soft_delete' THEN
      IF v_target_table = 'mutasi_stok' THEN
        RAISE EXCEPTION 'mutasi_stok bersifat append-only dan tidak boleh dihapus';
      END IF;

      EXECUTE format(
        'UPDATE public.%I SET deleted_at = COALESCE(($1->>''deleted_at'')::timestamptz, now()), updated_at = now() WHERE id = $2 AND outlet_id = $3',
        v_target_table
      ) USING v_norm_payload, v_record_id, v_outlet_id;

    ELSIF v_target_table = 'mutasi_stok' OR v_op = 'insert' THEN
      -- Append-only idempoten: bila UUID sudah pernah terkirim saat retry jaringan, abaikan duplikat.
      SELECT string_agg(format('%I', c.column_name), ', ')
        INTO v_cols
        FROM information_schema.columns c
       WHERE c.table_schema = 'public'
         AND c.table_name = v_target_table
         AND v_norm_payload ? c.column_name;

      EXECUTE format(
        'INSERT INTO public.%I (%s) SELECT %s FROM jsonb_populate_record(NULL::public.%I, $1) ON CONFLICT (id) DO NOTHING',
        v_target_table,
        v_cols,
        v_cols,
        v_target_table
      ) USING v_norm_payload;

    ELSE
      -- Upsert master/transaksi dengan strategi Last-Write-Wins berdasarkan updated_at.
      SELECT string_agg(format('%I', c.column_name), ', '),
             string_agg(format('%I = EXCLUDED.%I', c.column_name, c.column_name), ', ')
               FILTER (WHERE c.column_name NOT IN ('id', 'outlet_id', 'created_at', 'created_by'))
        INTO v_cols, v_update_set
        FROM information_schema.columns c
       WHERE c.table_schema = 'public'
         AND c.table_name = v_target_table
         AND v_norm_payload ? c.column_name;

      EXECUTE format(
        'INSERT INTO public.%I (%s) SELECT %s FROM jsonb_populate_record(NULL::public.%I, $1) ' ||
        'ON CONFLICT (id) DO UPDATE SET %s WHERE public.%I.updated_at <= EXCLUDED.updated_at',
        v_target_table,
        v_cols,
        v_cols,
        v_target_table,
        v_update_set,
        v_target_table
      ) USING v_norm_payload;
    END IF;

    v_count := v_count + 1;
    IF v_outbox_id <> '' THEN
      v_processed_ids := v_processed_ids || to_jsonb(v_outbox_id);
    END IF;
  END LOOP;

  RETURN jsonb_build_object(
    'ok', true,
    'processed_count', v_count,
    'processed_ids', v_processed_ids,
    'synced_at', now()
  );
END;
$$;

REVOKE ALL ON FUNCTION public.sync_push(jsonb) FROM PUBLIC;
GRANT EXECUTE ON FUNCTION public.sync_push(jsonb) TO authenticated;

COMMIT;
