// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $OutletsTable extends Outlets with TableInfo<$OutletsTable, OutletRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutletsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nama,
    alamat,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outlets';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutletRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    } else if (isInserting) {
      context.missing(_alamatMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutletRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutletRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $OutletsTable createAlias(String alias) {
    return $OutletsTable(attachedDatabase, alias);
  }
}

class OutletRow extends DataClass implements Insertable<OutletRow> {
  final String id;
  final String nama;
  final String alamat;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const OutletRow({
    required this.id,
    required this.nama,
    required this.alamat,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['nama'] = Variable<String>(nama);
    map['alamat'] = Variable<String>(alamat);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  OutletsCompanion toCompanion(bool nullToAbsent) {
    return OutletsCompanion(
      id: Value(id),
      nama: Value(nama),
      alamat: Value(alamat),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory OutletRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutletRow(
      id: serializer.fromJson<String>(json['id']),
      nama: serializer.fromJson<String>(json['nama']),
      alamat: serializer.fromJson<String>(json['alamat']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nama': serializer.toJson<String>(nama),
      'alamat': serializer.toJson<String>(alamat),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  OutletRow copyWith({
    String? id,
    String? nama,
    String? alamat,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => OutletRow(
    id: id ?? this.id,
    nama: nama ?? this.nama,
    alamat: alamat ?? this.alamat,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  OutletRow copyWithCompanion(OutletsCompanion data) {
    return OutletRow(
      id: data.id.present ? data.id.value : this.id,
      nama: data.nama.present ? data.nama.value : this.nama,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutletRow(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamat: $alamat, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, nama, alamat, createdBy, createdAt, updatedAt, deletedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutletRow &&
          other.id == this.id &&
          other.nama == this.nama &&
          other.alamat == this.alamat &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class OutletsCompanion extends UpdateCompanion<OutletRow> {
  final Value<String> id;
  final Value<String> nama;
  final Value<String> alamat;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const OutletsCompanion({
    this.id = const Value.absent(),
    this.nama = const Value.absent(),
    this.alamat = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutletsCompanion.insert({
    required String id,
    required String nama,
    required String alamat,
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nama = Value(nama),
       alamat = Value(alamat),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<OutletRow> custom({
    Expression<String>? id,
    Expression<String>? nama,
    Expression<String>? alamat,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nama != null) 'nama': nama,
      if (alamat != null) 'alamat': alamat,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutletsCompanion copyWith({
    Value<String>? id,
    Value<String>? nama,
    Value<String>? alamat,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return OutletsCompanion(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      alamat: alamat ?? this.alamat,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutletsCompanion(')
          ..write('id: $id, ')
          ..write('nama: $nama, ')
          ..write('alamat: $alamat, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PenggunasTable extends Penggunas
    with TableInfo<$PenggunasTable, PenggunaRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PenggunasTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _peranMeta = const VerificationMeta('peran');
  @override
  late final GeneratedColumn<String> peran = GeneratedColumn<String>(
    'peran',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _pinHashMeta = const VerificationMeta(
    'pinHash',
  );
  @override
  late final GeneratedColumn<String> pinHash = GeneratedColumn<String>(
    'pin_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aktifMeta = const VerificationMeta('aktif');
  @override
  late final GeneratedColumn<bool> aktif = GeneratedColumn<bool>(
    'aktif',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("aktif" IN (0, 1))',
    ),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    nama,
    peran,
    pinHash,
    aktif,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penggunas';
  @override
  VerificationContext validateIntegrity(
    Insertable<PenggunaRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('peran')) {
      context.handle(
        _peranMeta,
        peran.isAcceptableOrUnknown(data['peran']!, _peranMeta),
      );
    } else if (isInserting) {
      context.missing(_peranMeta);
    }
    if (data.containsKey('pin_hash')) {
      context.handle(
        _pinHashMeta,
        pinHash.isAcceptableOrUnknown(data['pin_hash']!, _pinHashMeta),
      );
    } else if (isInserting) {
      context.missing(_pinHashMeta);
    }
    if (data.containsKey('aktif')) {
      context.handle(
        _aktifMeta,
        aktif.isAcceptableOrUnknown(data['aktif']!, _aktifMeta),
      );
    } else if (isInserting) {
      context.missing(_aktifMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PenggunaRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PenggunaRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      peran: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peran'],
      )!,
      pinHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pin_hash'],
      )!,
      aktif: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}aktif'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PenggunasTable createAlias(String alias) {
    return $PenggunasTable(attachedDatabase, alias);
  }
}

class PenggunaRow extends DataClass implements Insertable<PenggunaRow> {
  final String id;
  final String outletId;
  final String nama;
  final String peran;
  final String pinHash;
  final bool aktif;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PenggunaRow({
    required this.id,
    required this.outletId,
    required this.nama,
    required this.peran,
    required this.pinHash,
    required this.aktif,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['nama'] = Variable<String>(nama);
    map['peran'] = Variable<String>(peran);
    map['pin_hash'] = Variable<String>(pinHash);
    map['aktif'] = Variable<bool>(aktif);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PenggunasCompanion toCompanion(bool nullToAbsent) {
    return PenggunasCompanion(
      id: Value(id),
      outletId: Value(outletId),
      nama: Value(nama),
      peran: Value(peran),
      pinHash: Value(pinHash),
      aktif: Value(aktif),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PenggunaRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PenggunaRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      nama: serializer.fromJson<String>(json['nama']),
      peran: serializer.fromJson<String>(json['peran']),
      pinHash: serializer.fromJson<String>(json['pinHash']),
      aktif: serializer.fromJson<bool>(json['aktif']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'nama': serializer.toJson<String>(nama),
      'peran': serializer.toJson<String>(peran),
      'pinHash': serializer.toJson<String>(pinHash),
      'aktif': serializer.toJson<bool>(aktif),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PenggunaRow copyWith({
    String? id,
    String? outletId,
    String? nama,
    String? peran,
    String? pinHash,
    bool? aktif,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PenggunaRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    nama: nama ?? this.nama,
    peran: peran ?? this.peran,
    pinHash: pinHash ?? this.pinHash,
    aktif: aktif ?? this.aktif,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PenggunaRow copyWithCompanion(PenggunasCompanion data) {
    return PenggunaRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      nama: data.nama.present ? data.nama.value : this.nama,
      peran: data.peran.present ? data.peran.value : this.peran,
      pinHash: data.pinHash.present ? data.pinHash.value : this.pinHash,
      aktif: data.aktif.present ? data.aktif.value : this.aktif,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PenggunaRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('nama: $nama, ')
          ..write('peran: $peran, ')
          ..write('pinHash: $pinHash, ')
          ..write('aktif: $aktif, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    nama,
    peran,
    pinHash,
    aktif,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PenggunaRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.nama == this.nama &&
          other.peran == this.peran &&
          other.pinHash == this.pinHash &&
          other.aktif == this.aktif &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PenggunasCompanion extends UpdateCompanion<PenggunaRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> nama;
  final Value<String> peran;
  final Value<String> pinHash;
  final Value<bool> aktif;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PenggunasCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.nama = const Value.absent(),
    this.peran = const Value.absent(),
    this.pinHash = const Value.absent(),
    this.aktif = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PenggunasCompanion.insert({
    required String id,
    required String outletId,
    required String nama,
    required String peran,
    required String pinHash,
    required bool aktif,
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       nama = Value(nama),
       peran = Value(peran),
       pinHash = Value(pinHash),
       aktif = Value(aktif),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PenggunaRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? nama,
    Expression<String>? peran,
    Expression<String>? pinHash,
    Expression<bool>? aktif,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (nama != null) 'nama': nama,
      if (peran != null) 'peran': peran,
      if (pinHash != null) 'pin_hash': pinHash,
      if (aktif != null) 'aktif': aktif,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PenggunasCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? nama,
    Value<String>? peran,
    Value<String>? pinHash,
    Value<bool>? aktif,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PenggunasCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      nama: nama ?? this.nama,
      peran: peran ?? this.peran,
      pinHash: pinHash ?? this.pinHash,
      aktif: aktif ?? this.aktif,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (peran.present) {
      map['peran'] = Variable<String>(peran.value);
    }
    if (pinHash.present) {
      map['pin_hash'] = Variable<String>(pinHash.value);
    }
    if (aktif.present) {
      map['aktif'] = Variable<bool>(aktif.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PenggunasCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('nama: $nama, ')
          ..write('peran: $peran, ')
          ..write('pinHash: $pinHash, ')
          ..write('aktif: $aktif, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PengaturansTable extends Pengaturans
    with TableInfo<$PengaturansTable, PengaturanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PengaturansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _modalLaciDefaultMeta = const VerificationMeta(
    'modalLaciDefault',
  );
  @override
  late final GeneratedColumn<int> modalLaciDefault = GeneratedColumn<int>(
    'modal_laci_default',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(300000),
  );
  static const VerificationMeta _batasDiskonPersenMeta = const VerificationMeta(
    'batasDiskonPersen',
  );
  @override
  late final GeneratedColumn<int> batasDiskonPersen = GeneratedColumn<int>(
    'batas_diskon_persen',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(5),
  );
  static const VerificationMeta _marginPerGolonganJsonMeta =
      const VerificationMeta('marginPerGolonganJson');
  @override
  late final GeneratedColumn<String> marginPerGolonganJson =
      GeneratedColumn<String>(
        'margin_per_golongan_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _peringatanEdBulanJsonMeta =
      const VerificationMeta('peringatanEdBulanJson');
  @override
  late final GeneratedColumn<String> peringatanEdBulanJson =
      GeneratedColumn<String>(
        'peringatan_ed_bulan_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[6,3]'),
      );
  static const VerificationMeta _wajibFotoResepMeta = const VerificationMeta(
    'wajibFotoResep',
  );
  @override
  late final GeneratedColumn<bool> wajibFotoResep = GeneratedColumn<bool>(
    'wajib_foto_resep',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("wajib_foto_resep" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    modalLaciDefault,
    batasDiskonPersen,
    marginPerGolonganJson,
    peringatanEdBulanJson,
    wajibFotoResep,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pengaturans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PengaturanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('modal_laci_default')) {
      context.handle(
        _modalLaciDefaultMeta,
        modalLaciDefault.isAcceptableOrUnknown(
          data['modal_laci_default']!,
          _modalLaciDefaultMeta,
        ),
      );
    }
    if (data.containsKey('batas_diskon_persen')) {
      context.handle(
        _batasDiskonPersenMeta,
        batasDiskonPersen.isAcceptableOrUnknown(
          data['batas_diskon_persen']!,
          _batasDiskonPersenMeta,
        ),
      );
    }
    if (data.containsKey('margin_per_golongan_json')) {
      context.handle(
        _marginPerGolonganJsonMeta,
        marginPerGolonganJson.isAcceptableOrUnknown(
          data['margin_per_golongan_json']!,
          _marginPerGolonganJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_marginPerGolonganJsonMeta);
    }
    if (data.containsKey('peringatan_ed_bulan_json')) {
      context.handle(
        _peringatanEdBulanJsonMeta,
        peringatanEdBulanJson.isAcceptableOrUnknown(
          data['peringatan_ed_bulan_json']!,
          _peringatanEdBulanJsonMeta,
        ),
      );
    }
    if (data.containsKey('wajib_foto_resep')) {
      context.handle(
        _wajibFotoResepMeta,
        wajibFotoResep.isAcceptableOrUnknown(
          data['wajib_foto_resep']!,
          _wajibFotoResepMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PengaturanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PengaturanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      modalLaciDefault: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}modal_laci_default'],
      )!,
      batasDiskonPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}batas_diskon_persen'],
      )!,
      marginPerGolonganJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}margin_per_golongan_json'],
      )!,
      peringatanEdBulanJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}peringatan_ed_bulan_json'],
      )!,
      wajibFotoResep: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}wajib_foto_resep'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PengaturansTable createAlias(String alias) {
    return $PengaturansTable(attachedDatabase, alias);
  }
}

class PengaturanRow extends DataClass implements Insertable<PengaturanRow> {
  final String id;
  final String outletId;
  final int modalLaciDefault;
  final int batasDiskonPersen;
  final String marginPerGolonganJson;
  final String peringatanEdBulanJson;
  final bool wajibFotoResep;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PengaturanRow({
    required this.id,
    required this.outletId,
    required this.modalLaciDefault,
    required this.batasDiskonPersen,
    required this.marginPerGolonganJson,
    required this.peringatanEdBulanJson,
    required this.wajibFotoResep,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['modal_laci_default'] = Variable<int>(modalLaciDefault);
    map['batas_diskon_persen'] = Variable<int>(batasDiskonPersen);
    map['margin_per_golongan_json'] = Variable<String>(marginPerGolonganJson);
    map['peringatan_ed_bulan_json'] = Variable<String>(peringatanEdBulanJson);
    map['wajib_foto_resep'] = Variable<bool>(wajibFotoResep);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PengaturansCompanion toCompanion(bool nullToAbsent) {
    return PengaturansCompanion(
      id: Value(id),
      outletId: Value(outletId),
      modalLaciDefault: Value(modalLaciDefault),
      batasDiskonPersen: Value(batasDiskonPersen),
      marginPerGolonganJson: Value(marginPerGolonganJson),
      peringatanEdBulanJson: Value(peringatanEdBulanJson),
      wajibFotoResep: Value(wajibFotoResep),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PengaturanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PengaturanRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      modalLaciDefault: serializer.fromJson<int>(json['modalLaciDefault']),
      batasDiskonPersen: serializer.fromJson<int>(json['batasDiskonPersen']),
      marginPerGolonganJson: serializer.fromJson<String>(
        json['marginPerGolonganJson'],
      ),
      peringatanEdBulanJson: serializer.fromJson<String>(
        json['peringatanEdBulanJson'],
      ),
      wajibFotoResep: serializer.fromJson<bool>(json['wajibFotoResep']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'modalLaciDefault': serializer.toJson<int>(modalLaciDefault),
      'batasDiskonPersen': serializer.toJson<int>(batasDiskonPersen),
      'marginPerGolonganJson': serializer.toJson<String>(marginPerGolonganJson),
      'peringatanEdBulanJson': serializer.toJson<String>(peringatanEdBulanJson),
      'wajibFotoResep': serializer.toJson<bool>(wajibFotoResep),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PengaturanRow copyWith({
    String? id,
    String? outletId,
    int? modalLaciDefault,
    int? batasDiskonPersen,
    String? marginPerGolonganJson,
    String? peringatanEdBulanJson,
    bool? wajibFotoResep,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PengaturanRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    modalLaciDefault: modalLaciDefault ?? this.modalLaciDefault,
    batasDiskonPersen: batasDiskonPersen ?? this.batasDiskonPersen,
    marginPerGolonganJson: marginPerGolonganJson ?? this.marginPerGolonganJson,
    peringatanEdBulanJson: peringatanEdBulanJson ?? this.peringatanEdBulanJson,
    wajibFotoResep: wajibFotoResep ?? this.wajibFotoResep,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PengaturanRow copyWithCompanion(PengaturansCompanion data) {
    return PengaturanRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      modalLaciDefault: data.modalLaciDefault.present
          ? data.modalLaciDefault.value
          : this.modalLaciDefault,
      batasDiskonPersen: data.batasDiskonPersen.present
          ? data.batasDiskonPersen.value
          : this.batasDiskonPersen,
      marginPerGolonganJson: data.marginPerGolonganJson.present
          ? data.marginPerGolonganJson.value
          : this.marginPerGolonganJson,
      peringatanEdBulanJson: data.peringatanEdBulanJson.present
          ? data.peringatanEdBulanJson.value
          : this.peringatanEdBulanJson,
      wajibFotoResep: data.wajibFotoResep.present
          ? data.wajibFotoResep.value
          : this.wajibFotoResep,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PengaturanRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('modalLaciDefault: $modalLaciDefault, ')
          ..write('batasDiskonPersen: $batasDiskonPersen, ')
          ..write('marginPerGolonganJson: $marginPerGolonganJson, ')
          ..write('peringatanEdBulanJson: $peringatanEdBulanJson, ')
          ..write('wajibFotoResep: $wajibFotoResep, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    modalLaciDefault,
    batasDiskonPersen,
    marginPerGolonganJson,
    peringatanEdBulanJson,
    wajibFotoResep,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PengaturanRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.modalLaciDefault == this.modalLaciDefault &&
          other.batasDiskonPersen == this.batasDiskonPersen &&
          other.marginPerGolonganJson == this.marginPerGolonganJson &&
          other.peringatanEdBulanJson == this.peringatanEdBulanJson &&
          other.wajibFotoResep == this.wajibFotoResep &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PengaturansCompanion extends UpdateCompanion<PengaturanRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<int> modalLaciDefault;
  final Value<int> batasDiskonPersen;
  final Value<String> marginPerGolonganJson;
  final Value<String> peringatanEdBulanJson;
  final Value<bool> wajibFotoResep;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PengaturansCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.modalLaciDefault = const Value.absent(),
    this.batasDiskonPersen = const Value.absent(),
    this.marginPerGolonganJson = const Value.absent(),
    this.peringatanEdBulanJson = const Value.absent(),
    this.wajibFotoResep = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PengaturansCompanion.insert({
    required String id,
    required String outletId,
    this.modalLaciDefault = const Value.absent(),
    this.batasDiskonPersen = const Value.absent(),
    required String marginPerGolonganJson,
    this.peringatanEdBulanJson = const Value.absent(),
    this.wajibFotoResep = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       marginPerGolonganJson = Value(marginPerGolonganJson),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PengaturanRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<int>? modalLaciDefault,
    Expression<int>? batasDiskonPersen,
    Expression<String>? marginPerGolonganJson,
    Expression<String>? peringatanEdBulanJson,
    Expression<bool>? wajibFotoResep,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (modalLaciDefault != null) 'modal_laci_default': modalLaciDefault,
      if (batasDiskonPersen != null) 'batas_diskon_persen': batasDiskonPersen,
      if (marginPerGolonganJson != null)
        'margin_per_golongan_json': marginPerGolonganJson,
      if (peringatanEdBulanJson != null)
        'peringatan_ed_bulan_json': peringatanEdBulanJson,
      if (wajibFotoResep != null) 'wajib_foto_resep': wajibFotoResep,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PengaturansCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<int>? modalLaciDefault,
    Value<int>? batasDiskonPersen,
    Value<String>? marginPerGolonganJson,
    Value<String>? peringatanEdBulanJson,
    Value<bool>? wajibFotoResep,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PengaturansCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      modalLaciDefault: modalLaciDefault ?? this.modalLaciDefault,
      batasDiskonPersen: batasDiskonPersen ?? this.batasDiskonPersen,
      marginPerGolonganJson:
          marginPerGolonganJson ?? this.marginPerGolonganJson,
      peringatanEdBulanJson:
          peringatanEdBulanJson ?? this.peringatanEdBulanJson,
      wajibFotoResep: wajibFotoResep ?? this.wajibFotoResep,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (modalLaciDefault.present) {
      map['modal_laci_default'] = Variable<int>(modalLaciDefault.value);
    }
    if (batasDiskonPersen.present) {
      map['batas_diskon_persen'] = Variable<int>(batasDiskonPersen.value);
    }
    if (marginPerGolonganJson.present) {
      map['margin_per_golongan_json'] = Variable<String>(
        marginPerGolonganJson.value,
      );
    }
    if (peringatanEdBulanJson.present) {
      map['peringatan_ed_bulan_json'] = Variable<String>(
        peringatanEdBulanJson.value,
      );
    }
    if (wajibFotoResep.present) {
      map['wajib_foto_resep'] = Variable<bool>(wajibFotoResep.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PengaturansCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('modalLaciDefault: $modalLaciDefault, ')
          ..write('batasDiskonPersen: $batasDiskonPersen, ')
          ..write('marginPerGolonganJson: $marginPerGolonganJson, ')
          ..write('peringatanEdBulanJson: $peringatanEdBulanJson, ')
          ..write('wajibFotoResep: $wajibFotoResep, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SuppliersTable extends Suppliers
    with TableInfo<$SuppliersTable, SupplierRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SuppliersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noWaMeta = const VerificationMeta('noWa');
  @override
  late final GeneratedColumn<String> noWa = GeneratedColumn<String>(
    'no_wa',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _terminHariMeta = const VerificationMeta(
    'terminHari',
  );
  @override
  late final GeneratedColumn<int> terminHari = GeneratedColumn<int>(
    'termin_hari',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _alamatMeta = const VerificationMeta('alamat');
  @override
  late final GeneratedColumn<String> alamat = GeneratedColumn<String>(
    'alamat',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    nama,
    noWa,
    terminHari,
    alamat,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'suppliers';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplierRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('no_wa')) {
      context.handle(
        _noWaMeta,
        noWa.isAcceptableOrUnknown(data['no_wa']!, _noWaMeta),
      );
    }
    if (data.containsKey('termin_hari')) {
      context.handle(
        _terminHariMeta,
        terminHari.isAcceptableOrUnknown(data['termin_hari']!, _terminHariMeta),
      );
    }
    if (data.containsKey('alamat')) {
      context.handle(
        _alamatMeta,
        alamat.isAcceptableOrUnknown(data['alamat']!, _alamatMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SupplierRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplierRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      noWa: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_wa'],
      ),
      terminHari: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}termin_hari'],
      )!,
      alamat: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alamat'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $SuppliersTable createAlias(String alias) {
    return $SuppliersTable(attachedDatabase, alias);
  }
}

class SupplierRow extends DataClass implements Insertable<SupplierRow> {
  final String id;
  final String outletId;
  final String nama;
  final String? noWa;
  final int terminHari;
  final String? alamat;
  final String? catatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const SupplierRow({
    required this.id,
    required this.outletId,
    required this.nama,
    this.noWa,
    required this.terminHari,
    this.alamat,
    this.catatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['nama'] = Variable<String>(nama);
    if (!nullToAbsent || noWa != null) {
      map['no_wa'] = Variable<String>(noWa);
    }
    map['termin_hari'] = Variable<int>(terminHari);
    if (!nullToAbsent || alamat != null) {
      map['alamat'] = Variable<String>(alamat);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  SuppliersCompanion toCompanion(bool nullToAbsent) {
    return SuppliersCompanion(
      id: Value(id),
      outletId: Value(outletId),
      nama: Value(nama),
      noWa: noWa == null && nullToAbsent ? const Value.absent() : Value(noWa),
      terminHari: Value(terminHari),
      alamat: alamat == null && nullToAbsent
          ? const Value.absent()
          : Value(alamat),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory SupplierRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplierRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      nama: serializer.fromJson<String>(json['nama']),
      noWa: serializer.fromJson<String?>(json['noWa']),
      terminHari: serializer.fromJson<int>(json['terminHari']),
      alamat: serializer.fromJson<String?>(json['alamat']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'nama': serializer.toJson<String>(nama),
      'noWa': serializer.toJson<String?>(noWa),
      'terminHari': serializer.toJson<int>(terminHari),
      'alamat': serializer.toJson<String?>(alamat),
      'catatan': serializer.toJson<String?>(catatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  SupplierRow copyWith({
    String? id,
    String? outletId,
    String? nama,
    Value<String?> noWa = const Value.absent(),
    int? terminHari,
    Value<String?> alamat = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => SupplierRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    nama: nama ?? this.nama,
    noWa: noWa.present ? noWa.value : this.noWa,
    terminHari: terminHari ?? this.terminHari,
    alamat: alamat.present ? alamat.value : this.alamat,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  SupplierRow copyWithCompanion(SuppliersCompanion data) {
    return SupplierRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      nama: data.nama.present ? data.nama.value : this.nama,
      noWa: data.noWa.present ? data.noWa.value : this.noWa,
      terminHari: data.terminHari.present
          ? data.terminHari.value
          : this.terminHari,
      alamat: data.alamat.present ? data.alamat.value : this.alamat,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplierRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('nama: $nama, ')
          ..write('noWa: $noWa, ')
          ..write('terminHari: $terminHari, ')
          ..write('alamat: $alamat, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    nama,
    noWa,
    terminHari,
    alamat,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplierRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.nama == this.nama &&
          other.noWa == this.noWa &&
          other.terminHari == this.terminHari &&
          other.alamat == this.alamat &&
          other.catatan == this.catatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class SuppliersCompanion extends UpdateCompanion<SupplierRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> nama;
  final Value<String?> noWa;
  final Value<int> terminHari;
  final Value<String?> alamat;
  final Value<String?> catatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const SuppliersCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.nama = const Value.absent(),
    this.noWa = const Value.absent(),
    this.terminHari = const Value.absent(),
    this.alamat = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SuppliersCompanion.insert({
    required String id,
    required String outletId,
    required String nama,
    this.noWa = const Value.absent(),
    this.terminHari = const Value.absent(),
    this.alamat = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       nama = Value(nama),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SupplierRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? nama,
    Expression<String>? noWa,
    Expression<int>? terminHari,
    Expression<String>? alamat,
    Expression<String>? catatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (nama != null) 'nama': nama,
      if (noWa != null) 'no_wa': noWa,
      if (terminHari != null) 'termin_hari': terminHari,
      if (alamat != null) 'alamat': alamat,
      if (catatan != null) 'catatan': catatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SuppliersCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? nama,
    Value<String?>? noWa,
    Value<int>? terminHari,
    Value<String?>? alamat,
    Value<String?>? catatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return SuppliersCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      nama: nama ?? this.nama,
      noWa: noWa ?? this.noWa,
      terminHari: terminHari ?? this.terminHari,
      alamat: alamat ?? this.alamat,
      catatan: catatan ?? this.catatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (noWa.present) {
      map['no_wa'] = Variable<String>(noWa.value);
    }
    if (terminHari.present) {
      map['termin_hari'] = Variable<int>(terminHari.value);
    }
    if (alamat.present) {
      map['alamat'] = Variable<String>(alamat.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SuppliersCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('nama: $nama, ')
          ..write('noWa: $noWa, ')
          ..write('terminHari: $terminHari, ')
          ..write('alamat: $alamat, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProduksTable extends Produks with TableInfo<$ProduksTable, ProdukRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProduksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _barcodeMeta = const VerificationMeta(
    'barcode',
  );
  @override
  late final GeneratedColumn<String> barcode = GeneratedColumn<String>(
    'barcode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _namaMeta = const VerificationMeta('nama');
  @override
  late final GeneratedColumn<String> nama = GeneratedColumn<String>(
    'nama',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _golonganMeta = const VerificationMeta(
    'golongan',
  );
  @override
  late final GeneratedColumn<String> golongan = GeneratedColumn<String>(
    'golongan',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _satuanDasarMeta = const VerificationMeta(
    'satuanDasar',
  );
  @override
  late final GeneratedColumn<String> satuanDasar = GeneratedColumn<String>(
    'satuan_dasar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('strip'),
  );
  static const VerificationMeta _isiPerBoxMeta = const VerificationMeta(
    'isiPerBox',
  );
  @override
  late final GeneratedColumn<int> isiPerBox = GeneratedColumn<int>(
    'isi_per_box',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _stokMinimumMeta = const VerificationMeta(
    'stokMinimum',
  );
  @override
  late final GeneratedColumn<int> stokMinimum = GeneratedColumn<int>(
    'stok_minimum',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _marginPersenMeta = const VerificationMeta(
    'marginPersen',
  );
  @override
  late final GeneratedColumn<int> marginPersen = GeneratedColumn<int>(
    'margin_persen',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hargaBeliTerakhirMeta = const VerificationMeta(
    'hargaBeliTerakhir',
  );
  @override
  late final GeneratedColumn<int> hargaBeliTerakhir = GeneratedColumn<int>(
    'harga_beli_terakhir',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _hargaJualMeta = const VerificationMeta(
    'hargaJual',
  );
  @override
  late final GeneratedColumn<int> hargaJual = GeneratedColumn<int>(
    'harga_jual',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _perluCekHargaMeta = const VerificationMeta(
    'perluCekHarga',
  );
  @override
  late final GeneratedColumn<bool> perluCekHarga = GeneratedColumn<bool>(
    'perlu_cek_harga',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("perlu_cek_harga" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _wajibResepMeta = const VerificationMeta(
    'wajibResep',
  );
  @override
  late final GeneratedColumn<bool> wajibResep = GeneratedColumn<bool>(
    'wajib_resep',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("wajib_resep" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _rakMeta = const VerificationMeta('rak');
  @override
  late final GeneratedColumn<String> rak = GeneratedColumn<String>(
    'rak',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    barcode,
    nama,
    golongan,
    kategori,
    satuanDasar,
    isiPerBox,
    stokMinimum,
    marginPersen,
    hargaBeliTerakhir,
    hargaJual,
    perluCekHarga,
    wajibResep,
    rak,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'produks';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProdukRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('barcode')) {
      context.handle(
        _barcodeMeta,
        barcode.isAcceptableOrUnknown(data['barcode']!, _barcodeMeta),
      );
    }
    if (data.containsKey('nama')) {
      context.handle(
        _namaMeta,
        nama.isAcceptableOrUnknown(data['nama']!, _namaMeta),
      );
    } else if (isInserting) {
      context.missing(_namaMeta);
    }
    if (data.containsKey('golongan')) {
      context.handle(
        _golonganMeta,
        golongan.isAcceptableOrUnknown(data['golongan']!, _golonganMeta),
      );
    } else if (isInserting) {
      context.missing(_golonganMeta);
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    }
    if (data.containsKey('satuan_dasar')) {
      context.handle(
        _satuanDasarMeta,
        satuanDasar.isAcceptableOrUnknown(
          data['satuan_dasar']!,
          _satuanDasarMeta,
        ),
      );
    }
    if (data.containsKey('isi_per_box')) {
      context.handle(
        _isiPerBoxMeta,
        isiPerBox.isAcceptableOrUnknown(data['isi_per_box']!, _isiPerBoxMeta),
      );
    }
    if (data.containsKey('stok_minimum')) {
      context.handle(
        _stokMinimumMeta,
        stokMinimum.isAcceptableOrUnknown(
          data['stok_minimum']!,
          _stokMinimumMeta,
        ),
      );
    }
    if (data.containsKey('margin_persen')) {
      context.handle(
        _marginPersenMeta,
        marginPersen.isAcceptableOrUnknown(
          data['margin_persen']!,
          _marginPersenMeta,
        ),
      );
    }
    if (data.containsKey('harga_beli_terakhir')) {
      context.handle(
        _hargaBeliTerakhirMeta,
        hargaBeliTerakhir.isAcceptableOrUnknown(
          data['harga_beli_terakhir']!,
          _hargaBeliTerakhirMeta,
        ),
      );
    }
    if (data.containsKey('harga_jual')) {
      context.handle(
        _hargaJualMeta,
        hargaJual.isAcceptableOrUnknown(data['harga_jual']!, _hargaJualMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaJualMeta);
    }
    if (data.containsKey('perlu_cek_harga')) {
      context.handle(
        _perluCekHargaMeta,
        perluCekHarga.isAcceptableOrUnknown(
          data['perlu_cek_harga']!,
          _perluCekHargaMeta,
        ),
      );
    }
    if (data.containsKey('wajib_resep')) {
      context.handle(
        _wajibResepMeta,
        wajibResep.isAcceptableOrUnknown(data['wajib_resep']!, _wajibResepMeta),
      );
    }
    if (data.containsKey('rak')) {
      context.handle(
        _rakMeta,
        rak.isAcceptableOrUnknown(data['rak']!, _rakMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProdukRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProdukRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      barcode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}barcode'],
      ),
      nama: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama'],
      )!,
      golongan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}golongan'],
      )!,
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      ),
      satuanDasar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}satuan_dasar'],
      )!,
      isiPerBox: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}isi_per_box'],
      )!,
      stokMinimum: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stok_minimum'],
      )!,
      marginPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}margin_persen'],
      ),
      hargaBeliTerakhir: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_beli_terakhir'],
      )!,
      hargaJual: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_jual'],
      )!,
      perluCekHarga: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}perlu_cek_harga'],
      )!,
      wajibResep: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}wajib_resep'],
      )!,
      rak: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rak'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ProduksTable createAlias(String alias) {
    return $ProduksTable(attachedDatabase, alias);
  }
}

class ProdukRow extends DataClass implements Insertable<ProdukRow> {
  final String id;
  final String outletId;
  final String? barcode;
  final String nama;
  final String golongan;
  final String? kategori;
  final String satuanDasar;
  final int isiPerBox;
  final int stokMinimum;
  final int? marginPersen;
  final int hargaBeliTerakhir;
  final int hargaJual;
  final bool perluCekHarga;
  final bool wajibResep;
  final String? rak;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ProdukRow({
    required this.id,
    required this.outletId,
    this.barcode,
    required this.nama,
    required this.golongan,
    this.kategori,
    required this.satuanDasar,
    required this.isiPerBox,
    required this.stokMinimum,
    this.marginPersen,
    required this.hargaBeliTerakhir,
    required this.hargaJual,
    required this.perluCekHarga,
    required this.wajibResep,
    this.rak,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    if (!nullToAbsent || barcode != null) {
      map['barcode'] = Variable<String>(barcode);
    }
    map['nama'] = Variable<String>(nama);
    map['golongan'] = Variable<String>(golongan);
    if (!nullToAbsent || kategori != null) {
      map['kategori'] = Variable<String>(kategori);
    }
    map['satuan_dasar'] = Variable<String>(satuanDasar);
    map['isi_per_box'] = Variable<int>(isiPerBox);
    map['stok_minimum'] = Variable<int>(stokMinimum);
    if (!nullToAbsent || marginPersen != null) {
      map['margin_persen'] = Variable<int>(marginPersen);
    }
    map['harga_beli_terakhir'] = Variable<int>(hargaBeliTerakhir);
    map['harga_jual'] = Variable<int>(hargaJual);
    map['perlu_cek_harga'] = Variable<bool>(perluCekHarga);
    map['wajib_resep'] = Variable<bool>(wajibResep);
    if (!nullToAbsent || rak != null) {
      map['rak'] = Variable<String>(rak);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ProduksCompanion toCompanion(bool nullToAbsent) {
    return ProduksCompanion(
      id: Value(id),
      outletId: Value(outletId),
      barcode: barcode == null && nullToAbsent
          ? const Value.absent()
          : Value(barcode),
      nama: Value(nama),
      golongan: Value(golongan),
      kategori: kategori == null && nullToAbsent
          ? const Value.absent()
          : Value(kategori),
      satuanDasar: Value(satuanDasar),
      isiPerBox: Value(isiPerBox),
      stokMinimum: Value(stokMinimum),
      marginPersen: marginPersen == null && nullToAbsent
          ? const Value.absent()
          : Value(marginPersen),
      hargaBeliTerakhir: Value(hargaBeliTerakhir),
      hargaJual: Value(hargaJual),
      perluCekHarga: Value(perluCekHarga),
      wajibResep: Value(wajibResep),
      rak: rak == null && nullToAbsent ? const Value.absent() : Value(rak),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ProdukRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProdukRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      barcode: serializer.fromJson<String?>(json['barcode']),
      nama: serializer.fromJson<String>(json['nama']),
      golongan: serializer.fromJson<String>(json['golongan']),
      kategori: serializer.fromJson<String?>(json['kategori']),
      satuanDasar: serializer.fromJson<String>(json['satuanDasar']),
      isiPerBox: serializer.fromJson<int>(json['isiPerBox']),
      stokMinimum: serializer.fromJson<int>(json['stokMinimum']),
      marginPersen: serializer.fromJson<int?>(json['marginPersen']),
      hargaBeliTerakhir: serializer.fromJson<int>(json['hargaBeliTerakhir']),
      hargaJual: serializer.fromJson<int>(json['hargaJual']),
      perluCekHarga: serializer.fromJson<bool>(json['perluCekHarga']),
      wajibResep: serializer.fromJson<bool>(json['wajibResep']),
      rak: serializer.fromJson<String?>(json['rak']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'barcode': serializer.toJson<String?>(barcode),
      'nama': serializer.toJson<String>(nama),
      'golongan': serializer.toJson<String>(golongan),
      'kategori': serializer.toJson<String?>(kategori),
      'satuanDasar': serializer.toJson<String>(satuanDasar),
      'isiPerBox': serializer.toJson<int>(isiPerBox),
      'stokMinimum': serializer.toJson<int>(stokMinimum),
      'marginPersen': serializer.toJson<int?>(marginPersen),
      'hargaBeliTerakhir': serializer.toJson<int>(hargaBeliTerakhir),
      'hargaJual': serializer.toJson<int>(hargaJual),
      'perluCekHarga': serializer.toJson<bool>(perluCekHarga),
      'wajibResep': serializer.toJson<bool>(wajibResep),
      'rak': serializer.toJson<String?>(rak),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ProdukRow copyWith({
    String? id,
    String? outletId,
    Value<String?> barcode = const Value.absent(),
    String? nama,
    String? golongan,
    Value<String?> kategori = const Value.absent(),
    String? satuanDasar,
    int? isiPerBox,
    int? stokMinimum,
    Value<int?> marginPersen = const Value.absent(),
    int? hargaBeliTerakhir,
    int? hargaJual,
    bool? perluCekHarga,
    bool? wajibResep,
    Value<String?> rak = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ProdukRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    barcode: barcode.present ? barcode.value : this.barcode,
    nama: nama ?? this.nama,
    golongan: golongan ?? this.golongan,
    kategori: kategori.present ? kategori.value : this.kategori,
    satuanDasar: satuanDasar ?? this.satuanDasar,
    isiPerBox: isiPerBox ?? this.isiPerBox,
    stokMinimum: stokMinimum ?? this.stokMinimum,
    marginPersen: marginPersen.present ? marginPersen.value : this.marginPersen,
    hargaBeliTerakhir: hargaBeliTerakhir ?? this.hargaBeliTerakhir,
    hargaJual: hargaJual ?? this.hargaJual,
    perluCekHarga: perluCekHarga ?? this.perluCekHarga,
    wajibResep: wajibResep ?? this.wajibResep,
    rak: rak.present ? rak.value : this.rak,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ProdukRow copyWithCompanion(ProduksCompanion data) {
    return ProdukRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      barcode: data.barcode.present ? data.barcode.value : this.barcode,
      nama: data.nama.present ? data.nama.value : this.nama,
      golongan: data.golongan.present ? data.golongan.value : this.golongan,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      satuanDasar: data.satuanDasar.present
          ? data.satuanDasar.value
          : this.satuanDasar,
      isiPerBox: data.isiPerBox.present ? data.isiPerBox.value : this.isiPerBox,
      stokMinimum: data.stokMinimum.present
          ? data.stokMinimum.value
          : this.stokMinimum,
      marginPersen: data.marginPersen.present
          ? data.marginPersen.value
          : this.marginPersen,
      hargaBeliTerakhir: data.hargaBeliTerakhir.present
          ? data.hargaBeliTerakhir.value
          : this.hargaBeliTerakhir,
      hargaJual: data.hargaJual.present ? data.hargaJual.value : this.hargaJual,
      perluCekHarga: data.perluCekHarga.present
          ? data.perluCekHarga.value
          : this.perluCekHarga,
      wajibResep: data.wajibResep.present
          ? data.wajibResep.value
          : this.wajibResep,
      rak: data.rak.present ? data.rak.value : this.rak,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProdukRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('barcode: $barcode, ')
          ..write('nama: $nama, ')
          ..write('golongan: $golongan, ')
          ..write('kategori: $kategori, ')
          ..write('satuanDasar: $satuanDasar, ')
          ..write('isiPerBox: $isiPerBox, ')
          ..write('stokMinimum: $stokMinimum, ')
          ..write('marginPersen: $marginPersen, ')
          ..write('hargaBeliTerakhir: $hargaBeliTerakhir, ')
          ..write('hargaJual: $hargaJual, ')
          ..write('perluCekHarga: $perluCekHarga, ')
          ..write('wajibResep: $wajibResep, ')
          ..write('rak: $rak, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    barcode,
    nama,
    golongan,
    kategori,
    satuanDasar,
    isiPerBox,
    stokMinimum,
    marginPersen,
    hargaBeliTerakhir,
    hargaJual,
    perluCekHarga,
    wajibResep,
    rak,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProdukRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.barcode == this.barcode &&
          other.nama == this.nama &&
          other.golongan == this.golongan &&
          other.kategori == this.kategori &&
          other.satuanDasar == this.satuanDasar &&
          other.isiPerBox == this.isiPerBox &&
          other.stokMinimum == this.stokMinimum &&
          other.marginPersen == this.marginPersen &&
          other.hargaBeliTerakhir == this.hargaBeliTerakhir &&
          other.hargaJual == this.hargaJual &&
          other.perluCekHarga == this.perluCekHarga &&
          other.wajibResep == this.wajibResep &&
          other.rak == this.rak &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ProduksCompanion extends UpdateCompanion<ProdukRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String?> barcode;
  final Value<String> nama;
  final Value<String> golongan;
  final Value<String?> kategori;
  final Value<String> satuanDasar;
  final Value<int> isiPerBox;
  final Value<int> stokMinimum;
  final Value<int?> marginPersen;
  final Value<int> hargaBeliTerakhir;
  final Value<int> hargaJual;
  final Value<bool> perluCekHarga;
  final Value<bool> wajibResep;
  final Value<String?> rak;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ProduksCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.barcode = const Value.absent(),
    this.nama = const Value.absent(),
    this.golongan = const Value.absent(),
    this.kategori = const Value.absent(),
    this.satuanDasar = const Value.absent(),
    this.isiPerBox = const Value.absent(),
    this.stokMinimum = const Value.absent(),
    this.marginPersen = const Value.absent(),
    this.hargaBeliTerakhir = const Value.absent(),
    this.hargaJual = const Value.absent(),
    this.perluCekHarga = const Value.absent(),
    this.wajibResep = const Value.absent(),
    this.rak = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProduksCompanion.insert({
    required String id,
    required String outletId,
    this.barcode = const Value.absent(),
    required String nama,
    required String golongan,
    this.kategori = const Value.absent(),
    this.satuanDasar = const Value.absent(),
    this.isiPerBox = const Value.absent(),
    this.stokMinimum = const Value.absent(),
    this.marginPersen = const Value.absent(),
    this.hargaBeliTerakhir = const Value.absent(),
    required int hargaJual,
    this.perluCekHarga = const Value.absent(),
    this.wajibResep = const Value.absent(),
    this.rak = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       nama = Value(nama),
       golongan = Value(golongan),
       hargaJual = Value(hargaJual),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProdukRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? barcode,
    Expression<String>? nama,
    Expression<String>? golongan,
    Expression<String>? kategori,
    Expression<String>? satuanDasar,
    Expression<int>? isiPerBox,
    Expression<int>? stokMinimum,
    Expression<int>? marginPersen,
    Expression<int>? hargaBeliTerakhir,
    Expression<int>? hargaJual,
    Expression<bool>? perluCekHarga,
    Expression<bool>? wajibResep,
    Expression<String>? rak,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (barcode != null) 'barcode': barcode,
      if (nama != null) 'nama': nama,
      if (golongan != null) 'golongan': golongan,
      if (kategori != null) 'kategori': kategori,
      if (satuanDasar != null) 'satuan_dasar': satuanDasar,
      if (isiPerBox != null) 'isi_per_box': isiPerBox,
      if (stokMinimum != null) 'stok_minimum': stokMinimum,
      if (marginPersen != null) 'margin_persen': marginPersen,
      if (hargaBeliTerakhir != null) 'harga_beli_terakhir': hargaBeliTerakhir,
      if (hargaJual != null) 'harga_jual': hargaJual,
      if (perluCekHarga != null) 'perlu_cek_harga': perluCekHarga,
      if (wajibResep != null) 'wajib_resep': wajibResep,
      if (rak != null) 'rak': rak,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProduksCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String?>? barcode,
    Value<String>? nama,
    Value<String>? golongan,
    Value<String?>? kategori,
    Value<String>? satuanDasar,
    Value<int>? isiPerBox,
    Value<int>? stokMinimum,
    Value<int?>? marginPersen,
    Value<int>? hargaBeliTerakhir,
    Value<int>? hargaJual,
    Value<bool>? perluCekHarga,
    Value<bool>? wajibResep,
    Value<String?>? rak,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ProduksCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      barcode: barcode ?? this.barcode,
      nama: nama ?? this.nama,
      golongan: golongan ?? this.golongan,
      kategori: kategori ?? this.kategori,
      satuanDasar: satuanDasar ?? this.satuanDasar,
      isiPerBox: isiPerBox ?? this.isiPerBox,
      stokMinimum: stokMinimum ?? this.stokMinimum,
      marginPersen: marginPersen ?? this.marginPersen,
      hargaBeliTerakhir: hargaBeliTerakhir ?? this.hargaBeliTerakhir,
      hargaJual: hargaJual ?? this.hargaJual,
      perluCekHarga: perluCekHarga ?? this.perluCekHarga,
      wajibResep: wajibResep ?? this.wajibResep,
      rak: rak ?? this.rak,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (barcode.present) {
      map['barcode'] = Variable<String>(barcode.value);
    }
    if (nama.present) {
      map['nama'] = Variable<String>(nama.value);
    }
    if (golongan.present) {
      map['golongan'] = Variable<String>(golongan.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (satuanDasar.present) {
      map['satuan_dasar'] = Variable<String>(satuanDasar.value);
    }
    if (isiPerBox.present) {
      map['isi_per_box'] = Variable<int>(isiPerBox.value);
    }
    if (stokMinimum.present) {
      map['stok_minimum'] = Variable<int>(stokMinimum.value);
    }
    if (marginPersen.present) {
      map['margin_persen'] = Variable<int>(marginPersen.value);
    }
    if (hargaBeliTerakhir.present) {
      map['harga_beli_terakhir'] = Variable<int>(hargaBeliTerakhir.value);
    }
    if (hargaJual.present) {
      map['harga_jual'] = Variable<int>(hargaJual.value);
    }
    if (perluCekHarga.present) {
      map['perlu_cek_harga'] = Variable<bool>(perluCekHarga.value);
    }
    if (wajibResep.present) {
      map['wajib_resep'] = Variable<bool>(wajibResep.value);
    }
    if (rak.present) {
      map['rak'] = Variable<String>(rak.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProduksCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('barcode: $barcode, ')
          ..write('nama: $nama, ')
          ..write('golongan: $golongan, ')
          ..write('kategori: $kategori, ')
          ..write('satuanDasar: $satuanDasar, ')
          ..write('isiPerBox: $isiPerBox, ')
          ..write('stokMinimum: $stokMinimum, ')
          ..write('marginPersen: $marginPersen, ')
          ..write('hargaBeliTerakhir: $hargaBeliTerakhir, ')
          ..write('hargaJual: $hargaJual, ')
          ..write('perluCekHarga: $perluCekHarga, ')
          ..write('wajibResep: $wajibResep, ')
          ..write('rak: $rak, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $BatchsTable extends Batchs with TableInfo<$BatchsTable, BatchRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BatchsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<String> produkId = GeneratedColumn<String>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produks (id)',
    ),
  );
  static const VerificationMeta _noBatchMeta = const VerificationMeta(
    'noBatch',
  );
  @override
  late final GeneratedColumn<String> noBatch = GeneratedColumn<String>(
    'no_batch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tglEdMeta = const VerificationMeta('tglEd');
  @override
  late final GeneratedColumn<DateTime> tglEd = GeneratedColumn<DateTime>(
    'tgl_ed',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaBeliPerSatuanMeta =
      const VerificationMeta('hargaBeliPerSatuan');
  @override
  late final GeneratedColumn<int> hargaBeliPerSatuan = GeneratedColumn<int>(
    'harga_beli_per_satuan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penerimaanIdMeta = const VerificationMeta(
    'penerimaanId',
  );
  @override
  late final GeneratedColumn<String> penerimaanId = GeneratedColumn<String>(
    'penerimaan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    produkId,
    noBatch,
    tglEd,
    hargaBeliPerSatuan,
    penerimaanId,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'batchs';
  @override
  VerificationContext validateIntegrity(
    Insertable<BatchRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('no_batch')) {
      context.handle(
        _noBatchMeta,
        noBatch.isAcceptableOrUnknown(data['no_batch']!, _noBatchMeta),
      );
    } else if (isInserting) {
      context.missing(_noBatchMeta);
    }
    if (data.containsKey('tgl_ed')) {
      context.handle(
        _tglEdMeta,
        tglEd.isAcceptableOrUnknown(data['tgl_ed']!, _tglEdMeta),
      );
    } else if (isInserting) {
      context.missing(_tglEdMeta);
    }
    if (data.containsKey('harga_beli_per_satuan')) {
      context.handle(
        _hargaBeliPerSatuanMeta,
        hargaBeliPerSatuan.isAcceptableOrUnknown(
          data['harga_beli_per_satuan']!,
          _hargaBeliPerSatuanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaBeliPerSatuanMeta);
    }
    if (data.containsKey('penerimaan_id')) {
      context.handle(
        _penerimaanIdMeta,
        penerimaanId.isAcceptableOrUnknown(
          data['penerimaan_id']!,
          _penerimaanIdMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BatchRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BatchRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produk_id'],
      )!,
      noBatch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_batch'],
      )!,
      tglEd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tgl_ed'],
      )!,
      hargaBeliPerSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_beli_per_satuan'],
      )!,
      penerimaanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penerimaan_id'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $BatchsTable createAlias(String alias) {
    return $BatchsTable(attachedDatabase, alias);
  }
}

class BatchRow extends DataClass implements Insertable<BatchRow> {
  final String id;
  final String outletId;
  final String produkId;
  final String noBatch;
  final DateTime tglEd;
  final int hargaBeliPerSatuan;
  final String? penerimaanId;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const BatchRow({
    required this.id,
    required this.outletId,
    required this.produkId,
    required this.noBatch,
    required this.tglEd,
    required this.hargaBeliPerSatuan,
    this.penerimaanId,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['produk_id'] = Variable<String>(produkId);
    map['no_batch'] = Variable<String>(noBatch);
    map['tgl_ed'] = Variable<DateTime>(tglEd);
    map['harga_beli_per_satuan'] = Variable<int>(hargaBeliPerSatuan);
    if (!nullToAbsent || penerimaanId != null) {
      map['penerimaan_id'] = Variable<String>(penerimaanId);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  BatchsCompanion toCompanion(bool nullToAbsent) {
    return BatchsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      produkId: Value(produkId),
      noBatch: Value(noBatch),
      tglEd: Value(tglEd),
      hargaBeliPerSatuan: Value(hargaBeliPerSatuan),
      penerimaanId: penerimaanId == null && nullToAbsent
          ? const Value.absent()
          : Value(penerimaanId),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory BatchRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BatchRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      produkId: serializer.fromJson<String>(json['produkId']),
      noBatch: serializer.fromJson<String>(json['noBatch']),
      tglEd: serializer.fromJson<DateTime>(json['tglEd']),
      hargaBeliPerSatuan: serializer.fromJson<int>(json['hargaBeliPerSatuan']),
      penerimaanId: serializer.fromJson<String?>(json['penerimaanId']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'produkId': serializer.toJson<String>(produkId),
      'noBatch': serializer.toJson<String>(noBatch),
      'tglEd': serializer.toJson<DateTime>(tglEd),
      'hargaBeliPerSatuan': serializer.toJson<int>(hargaBeliPerSatuan),
      'penerimaanId': serializer.toJson<String?>(penerimaanId),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  BatchRow copyWith({
    String? id,
    String? outletId,
    String? produkId,
    String? noBatch,
    DateTime? tglEd,
    int? hargaBeliPerSatuan,
    Value<String?> penerimaanId = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => BatchRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    produkId: produkId ?? this.produkId,
    noBatch: noBatch ?? this.noBatch,
    tglEd: tglEd ?? this.tglEd,
    hargaBeliPerSatuan: hargaBeliPerSatuan ?? this.hargaBeliPerSatuan,
    penerimaanId: penerimaanId.present ? penerimaanId.value : this.penerimaanId,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  BatchRow copyWithCompanion(BatchsCompanion data) {
    return BatchRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      noBatch: data.noBatch.present ? data.noBatch.value : this.noBatch,
      tglEd: data.tglEd.present ? data.tglEd.value : this.tglEd,
      hargaBeliPerSatuan: data.hargaBeliPerSatuan.present
          ? data.hargaBeliPerSatuan.value
          : this.hargaBeliPerSatuan,
      penerimaanId: data.penerimaanId.present
          ? data.penerimaanId.value
          : this.penerimaanId,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BatchRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('produkId: $produkId, ')
          ..write('noBatch: $noBatch, ')
          ..write('tglEd: $tglEd, ')
          ..write('hargaBeliPerSatuan: $hargaBeliPerSatuan, ')
          ..write('penerimaanId: $penerimaanId, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    produkId,
    noBatch,
    tglEd,
    hargaBeliPerSatuan,
    penerimaanId,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BatchRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.produkId == this.produkId &&
          other.noBatch == this.noBatch &&
          other.tglEd == this.tglEd &&
          other.hargaBeliPerSatuan == this.hargaBeliPerSatuan &&
          other.penerimaanId == this.penerimaanId &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class BatchsCompanion extends UpdateCompanion<BatchRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> produkId;
  final Value<String> noBatch;
  final Value<DateTime> tglEd;
  final Value<int> hargaBeliPerSatuan;
  final Value<String?> penerimaanId;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const BatchsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.noBatch = const Value.absent(),
    this.tglEd = const Value.absent(),
    this.hargaBeliPerSatuan = const Value.absent(),
    this.penerimaanId = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  BatchsCompanion.insert({
    required String id,
    required String outletId,
    required String produkId,
    required String noBatch,
    required DateTime tglEd,
    required int hargaBeliPerSatuan,
    this.penerimaanId = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       produkId = Value(produkId),
       noBatch = Value(noBatch),
       tglEd = Value(tglEd),
       hargaBeliPerSatuan = Value(hargaBeliPerSatuan),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BatchRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? produkId,
    Expression<String>? noBatch,
    Expression<DateTime>? tglEd,
    Expression<int>? hargaBeliPerSatuan,
    Expression<String>? penerimaanId,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (produkId != null) 'produk_id': produkId,
      if (noBatch != null) 'no_batch': noBatch,
      if (tglEd != null) 'tgl_ed': tglEd,
      if (hargaBeliPerSatuan != null)
        'harga_beli_per_satuan': hargaBeliPerSatuan,
      if (penerimaanId != null) 'penerimaan_id': penerimaanId,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  BatchsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? produkId,
    Value<String>? noBatch,
    Value<DateTime>? tglEd,
    Value<int>? hargaBeliPerSatuan,
    Value<String?>? penerimaanId,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return BatchsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      produkId: produkId ?? this.produkId,
      noBatch: noBatch ?? this.noBatch,
      tglEd: tglEd ?? this.tglEd,
      hargaBeliPerSatuan: hargaBeliPerSatuan ?? this.hargaBeliPerSatuan,
      penerimaanId: penerimaanId ?? this.penerimaanId,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<String>(produkId.value);
    }
    if (noBatch.present) {
      map['no_batch'] = Variable<String>(noBatch.value);
    }
    if (tglEd.present) {
      map['tgl_ed'] = Variable<DateTime>(tglEd.value);
    }
    if (hargaBeliPerSatuan.present) {
      map['harga_beli_per_satuan'] = Variable<int>(hargaBeliPerSatuan.value);
    }
    if (penerimaanId.present) {
      map['penerimaan_id'] = Variable<String>(penerimaanId.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BatchsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('produkId: $produkId, ')
          ..write('noBatch: $noBatch, ')
          ..write('tglEd: $tglEd, ')
          ..write('hargaBeliPerSatuan: $hargaBeliPerSatuan, ')
          ..write('penerimaanId: $penerimaanId, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MutasiStoksTable extends MutasiStoks
    with TableInfo<$MutasiStoksTable, MutasiStokRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MutasiStoksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES batchs (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<String> produkId = GeneratedColumn<String>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produks (id)',
    ),
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    batchId,
    produkId,
    jenis,
    qty,
    refId,
    keterangan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'mutasi_stoks';
  @override
  VerificationContext validateIntegrity(
    Insertable<MutasiStokRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MutasiStokRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MutasiStokRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produk_id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      ),
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $MutasiStoksTable createAlias(String alias) {
    return $MutasiStoksTable(attachedDatabase, alias);
  }
}

class MutasiStokRow extends DataClass implements Insertable<MutasiStokRow> {
  final String id;
  final String outletId;
  final String batchId;
  final String produkId;
  final String jenis;
  final int qty;
  final String? refId;
  final String? keterangan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const MutasiStokRow({
    required this.id,
    required this.outletId,
    required this.batchId,
    required this.produkId,
    required this.jenis,
    required this.qty,
    this.refId,
    this.keterangan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['batch_id'] = Variable<String>(batchId);
    map['produk_id'] = Variable<String>(produkId);
    map['jenis'] = Variable<String>(jenis);
    map['qty'] = Variable<int>(qty);
    if (!nullToAbsent || refId != null) {
      map['ref_id'] = Variable<String>(refId);
    }
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  MutasiStoksCompanion toCompanion(bool nullToAbsent) {
    return MutasiStoksCompanion(
      id: Value(id),
      outletId: Value(outletId),
      batchId: Value(batchId),
      produkId: Value(produkId),
      jenis: Value(jenis),
      qty: Value(qty),
      refId: refId == null && nullToAbsent
          ? const Value.absent()
          : Value(refId),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory MutasiStokRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MutasiStokRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      batchId: serializer.fromJson<String>(json['batchId']),
      produkId: serializer.fromJson<String>(json['produkId']),
      jenis: serializer.fromJson<String>(json['jenis']),
      qty: serializer.fromJson<int>(json['qty']),
      refId: serializer.fromJson<String?>(json['refId']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'batchId': serializer.toJson<String>(batchId),
      'produkId': serializer.toJson<String>(produkId),
      'jenis': serializer.toJson<String>(jenis),
      'qty': serializer.toJson<int>(qty),
      'refId': serializer.toJson<String?>(refId),
      'keterangan': serializer.toJson<String?>(keterangan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  MutasiStokRow copyWith({
    String? id,
    String? outletId,
    String? batchId,
    String? produkId,
    String? jenis,
    int? qty,
    Value<String?> refId = const Value.absent(),
    Value<String?> keterangan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => MutasiStokRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    batchId: batchId ?? this.batchId,
    produkId: produkId ?? this.produkId,
    jenis: jenis ?? this.jenis,
    qty: qty ?? this.qty,
    refId: refId.present ? refId.value : this.refId,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  MutasiStokRow copyWithCompanion(MutasiStoksCompanion data) {
    return MutasiStokRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      qty: data.qty.present ? data.qty.value : this.qty,
      refId: data.refId.present ? data.refId.value : this.refId,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MutasiStokRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('batchId: $batchId, ')
          ..write('produkId: $produkId, ')
          ..write('jenis: $jenis, ')
          ..write('qty: $qty, ')
          ..write('refId: $refId, ')
          ..write('keterangan: $keterangan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    batchId,
    produkId,
    jenis,
    qty,
    refId,
    keterangan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MutasiStokRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.batchId == this.batchId &&
          other.produkId == this.produkId &&
          other.jenis == this.jenis &&
          other.qty == this.qty &&
          other.refId == this.refId &&
          other.keterangan == this.keterangan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class MutasiStoksCompanion extends UpdateCompanion<MutasiStokRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> batchId;
  final Value<String> produkId;
  final Value<String> jenis;
  final Value<int> qty;
  final Value<String?> refId;
  final Value<String?> keterangan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const MutasiStoksCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.jenis = const Value.absent(),
    this.qty = const Value.absent(),
    this.refId = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MutasiStoksCompanion.insert({
    required String id,
    required String outletId,
    required String batchId,
    required String produkId,
    required String jenis,
    required int qty,
    this.refId = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       batchId = Value(batchId),
       produkId = Value(produkId),
       jenis = Value(jenis),
       qty = Value(qty),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MutasiStokRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? batchId,
    Expression<String>? produkId,
    Expression<String>? jenis,
    Expression<int>? qty,
    Expression<String>? refId,
    Expression<String>? keterangan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (batchId != null) 'batch_id': batchId,
      if (produkId != null) 'produk_id': produkId,
      if (jenis != null) 'jenis': jenis,
      if (qty != null) 'qty': qty,
      if (refId != null) 'ref_id': refId,
      if (keterangan != null) 'keterangan': keterangan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MutasiStoksCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? batchId,
    Value<String>? produkId,
    Value<String>? jenis,
    Value<int>? qty,
    Value<String?>? refId,
    Value<String?>? keterangan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return MutasiStoksCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      batchId: batchId ?? this.batchId,
      produkId: produkId ?? this.produkId,
      jenis: jenis ?? this.jenis,
      qty: qty ?? this.qty,
      refId: refId ?? this.refId,
      keterangan: keterangan ?? this.keterangan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<String>(produkId.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MutasiStoksCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('batchId: $batchId, ')
          ..write('produkId: $produkId, ')
          ..write('jenis: $jenis, ')
          ..write('qty: $qty, ')
          ..write('refId: $refId, ')
          ..write('keterangan: $keterangan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PurchaseOrdersTable extends PurchaseOrders
    with TableInfo<$PurchaseOrdersTable, PurchaseOrderRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchaseOrdersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noPoMeta = const VerificationMeta('noPo');
  @override
  late final GeneratedColumn<String> noPo = GeneratedColumn<String>(
    'no_po',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id)',
    ),
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<DateTime> tanggal = GeneratedColumn<DateTime>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('menunggu_persetujuan'),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disetujuiOlehMeta = const VerificationMeta(
    'disetujuiOleh',
  );
  @override
  late final GeneratedColumn<String> disetujuiOleh = GeneratedColumn<String>(
    'disetujui_oleh',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disetujuiPadaMeta = const VerificationMeta(
    'disetujuiPada',
  );
  @override
  late final GeneratedColumn<DateTime> disetujuiPada =
      GeneratedColumn<DateTime>(
        'disetujui_pada',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    noPo,
    supplierId,
    tanggal,
    status,
    catatan,
    disetujuiOleh,
    disetujuiPada,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchase_orders';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchaseOrderRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('no_po')) {
      context.handle(
        _noPoMeta,
        noPo.isAcceptableOrUnknown(data['no_po']!, _noPoMeta),
      );
    } else if (isInserting) {
      context.missing(_noPoMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('disetujui_oleh')) {
      context.handle(
        _disetujuiOlehMeta,
        disetujuiOleh.isAcceptableOrUnknown(
          data['disetujui_oleh']!,
          _disetujuiOlehMeta,
        ),
      );
    }
    if (data.containsKey('disetujui_pada')) {
      context.handle(
        _disetujuiPadaMeta,
        disetujuiPada.isAcceptableOrUnknown(
          data['disetujui_pada']!,
          _disetujuiPadaMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseOrderRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseOrderRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      noPo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_po'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      disetujuiOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disetujui_oleh'],
      ),
      disetujuiPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}disetujui_pada'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PurchaseOrdersTable createAlias(String alias) {
    return $PurchaseOrdersTable(attachedDatabase, alias);
  }
}

class PurchaseOrderRow extends DataClass
    implements Insertable<PurchaseOrderRow> {
  final String id;
  final String outletId;
  final String noPo;
  final String supplierId;
  final DateTime tanggal;
  final String status;
  final String? catatan;
  final String? disetujuiOleh;
  final DateTime? disetujuiPada;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PurchaseOrderRow({
    required this.id,
    required this.outletId,
    required this.noPo,
    required this.supplierId,
    required this.tanggal,
    required this.status,
    this.catatan,
    this.disetujuiOleh,
    this.disetujuiPada,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['no_po'] = Variable<String>(noPo);
    map['supplier_id'] = Variable<String>(supplierId);
    map['tanggal'] = Variable<DateTime>(tanggal);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || disetujuiOleh != null) {
      map['disetujui_oleh'] = Variable<String>(disetujuiOleh);
    }
    if (!nullToAbsent || disetujuiPada != null) {
      map['disetujui_pada'] = Variable<DateTime>(disetujuiPada);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PurchaseOrdersCompanion toCompanion(bool nullToAbsent) {
    return PurchaseOrdersCompanion(
      id: Value(id),
      outletId: Value(outletId),
      noPo: Value(noPo),
      supplierId: Value(supplierId),
      tanggal: Value(tanggal),
      status: Value(status),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      disetujuiOleh: disetujuiOleh == null && nullToAbsent
          ? const Value.absent()
          : Value(disetujuiOleh),
      disetujuiPada: disetujuiPada == null && nullToAbsent
          ? const Value.absent()
          : Value(disetujuiPada),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PurchaseOrderRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseOrderRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      noPo: serializer.fromJson<String>(json['noPo']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      tanggal: serializer.fromJson<DateTime>(json['tanggal']),
      status: serializer.fromJson<String>(json['status']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      disetujuiOleh: serializer.fromJson<String?>(json['disetujuiOleh']),
      disetujuiPada: serializer.fromJson<DateTime?>(json['disetujuiPada']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'noPo': serializer.toJson<String>(noPo),
      'supplierId': serializer.toJson<String>(supplierId),
      'tanggal': serializer.toJson<DateTime>(tanggal),
      'status': serializer.toJson<String>(status),
      'catatan': serializer.toJson<String?>(catatan),
      'disetujuiOleh': serializer.toJson<String?>(disetujuiOleh),
      'disetujuiPada': serializer.toJson<DateTime?>(disetujuiPada),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PurchaseOrderRow copyWith({
    String? id,
    String? outletId,
    String? noPo,
    String? supplierId,
    DateTime? tanggal,
    String? status,
    Value<String?> catatan = const Value.absent(),
    Value<String?> disetujuiOleh = const Value.absent(),
    Value<DateTime?> disetujuiPada = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PurchaseOrderRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    noPo: noPo ?? this.noPo,
    supplierId: supplierId ?? this.supplierId,
    tanggal: tanggal ?? this.tanggal,
    status: status ?? this.status,
    catatan: catatan.present ? catatan.value : this.catatan,
    disetujuiOleh: disetujuiOleh.present
        ? disetujuiOleh.value
        : this.disetujuiOleh,
    disetujuiPada: disetujuiPada.present
        ? disetujuiPada.value
        : this.disetujuiPada,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PurchaseOrderRow copyWithCompanion(PurchaseOrdersCompanion data) {
    return PurchaseOrderRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      noPo: data.noPo.present ? data.noPo.value : this.noPo,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      status: data.status.present ? data.status.value : this.status,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      disetujuiOleh: data.disetujuiOleh.present
          ? data.disetujuiOleh.value
          : this.disetujuiOleh,
      disetujuiPada: data.disetujuiPada.present
          ? data.disetujuiPada.value
          : this.disetujuiPada,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseOrderRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('noPo: $noPo, ')
          ..write('supplierId: $supplierId, ')
          ..write('tanggal: $tanggal, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('disetujuiOleh: $disetujuiOleh, ')
          ..write('disetujuiPada: $disetujuiPada, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    noPo,
    supplierId,
    tanggal,
    status,
    catatan,
    disetujuiOleh,
    disetujuiPada,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseOrderRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.noPo == this.noPo &&
          other.supplierId == this.supplierId &&
          other.tanggal == this.tanggal &&
          other.status == this.status &&
          other.catatan == this.catatan &&
          other.disetujuiOleh == this.disetujuiOleh &&
          other.disetujuiPada == this.disetujuiPada &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PurchaseOrdersCompanion extends UpdateCompanion<PurchaseOrderRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> noPo;
  final Value<String> supplierId;
  final Value<DateTime> tanggal;
  final Value<String> status;
  final Value<String?> catatan;
  final Value<String?> disetujuiOleh;
  final Value<DateTime?> disetujuiPada;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PurchaseOrdersCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.noPo = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.disetujuiOleh = const Value.absent(),
    this.disetujuiPada = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PurchaseOrdersCompanion.insert({
    required String id,
    required String outletId,
    required String noPo,
    required String supplierId,
    required DateTime tanggal,
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.disetujuiOleh = const Value.absent(),
    this.disetujuiPada = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       noPo = Value(noPo),
       supplierId = Value(supplierId),
       tanggal = Value(tanggal),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PurchaseOrderRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? noPo,
    Expression<String>? supplierId,
    Expression<DateTime>? tanggal,
    Expression<String>? status,
    Expression<String>? catatan,
    Expression<String>? disetujuiOleh,
    Expression<DateTime>? disetujuiPada,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (noPo != null) 'no_po': noPo,
      if (supplierId != null) 'supplier_id': supplierId,
      if (tanggal != null) 'tanggal': tanggal,
      if (status != null) 'status': status,
      if (catatan != null) 'catatan': catatan,
      if (disetujuiOleh != null) 'disetujui_oleh': disetujuiOleh,
      if (disetujuiPada != null) 'disetujui_pada': disetujuiPada,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PurchaseOrdersCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? noPo,
    Value<String>? supplierId,
    Value<DateTime>? tanggal,
    Value<String>? status,
    Value<String?>? catatan,
    Value<String?>? disetujuiOleh,
    Value<DateTime?>? disetujuiPada,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PurchaseOrdersCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      noPo: noPo ?? this.noPo,
      supplierId: supplierId ?? this.supplierId,
      tanggal: tanggal ?? this.tanggal,
      status: status ?? this.status,
      catatan: catatan ?? this.catatan,
      disetujuiOleh: disetujuiOleh ?? this.disetujuiOleh,
      disetujuiPada: disetujuiPada ?? this.disetujuiPada,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (noPo.present) {
      map['no_po'] = Variable<String>(noPo.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<DateTime>(tanggal.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (disetujuiOleh.present) {
      map['disetujui_oleh'] = Variable<String>(disetujuiOleh.value);
    }
    if (disetujuiPada.present) {
      map['disetujui_pada'] = Variable<DateTime>(disetujuiPada.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseOrdersCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('noPo: $noPo, ')
          ..write('supplierId: $supplierId, ')
          ..write('tanggal: $tanggal, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('disetujuiOleh: $disetujuiOleh, ')
          ..write('disetujuiPada: $disetujuiPada, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PoItemsTable extends PoItems with TableInfo<$PoItemsTable, PoItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PoItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _poIdMeta = const VerificationMeta('poId');
  @override
  late final GeneratedColumn<String> poId = GeneratedColumn<String>(
    'po_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_orders (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<String> produkId = GeneratedColumn<String>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produks (id)',
    ),
  );
  static const VerificationMeta _qtyBoxMeta = const VerificationMeta('qtyBox');
  @override
  late final GeneratedColumn<int> qtyBox = GeneratedColumn<int>(
    'qty_box',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isiPerBoxMeta = const VerificationMeta(
    'isiPerBox',
  );
  @override
  late final GeneratedColumn<int> isiPerBox = GeneratedColumn<int>(
    'isi_per_box',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _qtyStripMeta = const VerificationMeta(
    'qtyStrip',
  );
  @override
  late final GeneratedColumn<int> qtyStrip = GeneratedColumn<int>(
    'qty_strip',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaPerkiraanSatuanMeta =
      const VerificationMeta('hargaPerkiraanSatuan');
  @override
  late final GeneratedColumn<int> hargaPerkiraanSatuan = GeneratedColumn<int>(
    'harga_perkiraan_satuan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    poId,
    produkId,
    qtyBox,
    isiPerBox,
    qtyStrip,
    hargaPerkiraanSatuan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'po_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PoItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('po_id')) {
      context.handle(
        _poIdMeta,
        poId.isAcceptableOrUnknown(data['po_id']!, _poIdMeta),
      );
    } else if (isInserting) {
      context.missing(_poIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('qty_box')) {
      context.handle(
        _qtyBoxMeta,
        qtyBox.isAcceptableOrUnknown(data['qty_box']!, _qtyBoxMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyBoxMeta);
    }
    if (data.containsKey('isi_per_box')) {
      context.handle(
        _isiPerBoxMeta,
        isiPerBox.isAcceptableOrUnknown(data['isi_per_box']!, _isiPerBoxMeta),
      );
    }
    if (data.containsKey('qty_strip')) {
      context.handle(
        _qtyStripMeta,
        qtyStrip.isAcceptableOrUnknown(data['qty_strip']!, _qtyStripMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyStripMeta);
    }
    if (data.containsKey('harga_perkiraan_satuan')) {
      context.handle(
        _hargaPerkiraanSatuanMeta,
        hargaPerkiraanSatuan.isAcceptableOrUnknown(
          data['harga_perkiraan_satuan']!,
          _hargaPerkiraanSatuanMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PoItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PoItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      poId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}po_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produk_id'],
      )!,
      qtyBox: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty_box'],
      )!,
      isiPerBox: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}isi_per_box'],
      )!,
      qtyStrip: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty_strip'],
      )!,
      hargaPerkiraanSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_perkiraan_satuan'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PoItemsTable createAlias(String alias) {
    return $PoItemsTable(attachedDatabase, alias);
  }
}

class PoItemRow extends DataClass implements Insertable<PoItemRow> {
  final String id;
  final String outletId;
  final String poId;
  final String produkId;
  final int qtyBox;
  final int isiPerBox;
  final int qtyStrip;
  final int hargaPerkiraanSatuan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PoItemRow({
    required this.id,
    required this.outletId,
    required this.poId,
    required this.produkId,
    required this.qtyBox,
    required this.isiPerBox,
    required this.qtyStrip,
    required this.hargaPerkiraanSatuan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['po_id'] = Variable<String>(poId);
    map['produk_id'] = Variable<String>(produkId);
    map['qty_box'] = Variable<int>(qtyBox);
    map['isi_per_box'] = Variable<int>(isiPerBox);
    map['qty_strip'] = Variable<int>(qtyStrip);
    map['harga_perkiraan_satuan'] = Variable<int>(hargaPerkiraanSatuan);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PoItemsCompanion toCompanion(bool nullToAbsent) {
    return PoItemsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      poId: Value(poId),
      produkId: Value(produkId),
      qtyBox: Value(qtyBox),
      isiPerBox: Value(isiPerBox),
      qtyStrip: Value(qtyStrip),
      hargaPerkiraanSatuan: Value(hargaPerkiraanSatuan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PoItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PoItemRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      poId: serializer.fromJson<String>(json['poId']),
      produkId: serializer.fromJson<String>(json['produkId']),
      qtyBox: serializer.fromJson<int>(json['qtyBox']),
      isiPerBox: serializer.fromJson<int>(json['isiPerBox']),
      qtyStrip: serializer.fromJson<int>(json['qtyStrip']),
      hargaPerkiraanSatuan: serializer.fromJson<int>(
        json['hargaPerkiraanSatuan'],
      ),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'poId': serializer.toJson<String>(poId),
      'produkId': serializer.toJson<String>(produkId),
      'qtyBox': serializer.toJson<int>(qtyBox),
      'isiPerBox': serializer.toJson<int>(isiPerBox),
      'qtyStrip': serializer.toJson<int>(qtyStrip),
      'hargaPerkiraanSatuan': serializer.toJson<int>(hargaPerkiraanSatuan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PoItemRow copyWith({
    String? id,
    String? outletId,
    String? poId,
    String? produkId,
    int? qtyBox,
    int? isiPerBox,
    int? qtyStrip,
    int? hargaPerkiraanSatuan,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PoItemRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    poId: poId ?? this.poId,
    produkId: produkId ?? this.produkId,
    qtyBox: qtyBox ?? this.qtyBox,
    isiPerBox: isiPerBox ?? this.isiPerBox,
    qtyStrip: qtyStrip ?? this.qtyStrip,
    hargaPerkiraanSatuan: hargaPerkiraanSatuan ?? this.hargaPerkiraanSatuan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PoItemRow copyWithCompanion(PoItemsCompanion data) {
    return PoItemRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      poId: data.poId.present ? data.poId.value : this.poId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      qtyBox: data.qtyBox.present ? data.qtyBox.value : this.qtyBox,
      isiPerBox: data.isiPerBox.present ? data.isiPerBox.value : this.isiPerBox,
      qtyStrip: data.qtyStrip.present ? data.qtyStrip.value : this.qtyStrip,
      hargaPerkiraanSatuan: data.hargaPerkiraanSatuan.present
          ? data.hargaPerkiraanSatuan.value
          : this.hargaPerkiraanSatuan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PoItemRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('poId: $poId, ')
          ..write('produkId: $produkId, ')
          ..write('qtyBox: $qtyBox, ')
          ..write('isiPerBox: $isiPerBox, ')
          ..write('qtyStrip: $qtyStrip, ')
          ..write('hargaPerkiraanSatuan: $hargaPerkiraanSatuan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    poId,
    produkId,
    qtyBox,
    isiPerBox,
    qtyStrip,
    hargaPerkiraanSatuan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PoItemRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.poId == this.poId &&
          other.produkId == this.produkId &&
          other.qtyBox == this.qtyBox &&
          other.isiPerBox == this.isiPerBox &&
          other.qtyStrip == this.qtyStrip &&
          other.hargaPerkiraanSatuan == this.hargaPerkiraanSatuan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PoItemsCompanion extends UpdateCompanion<PoItemRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> poId;
  final Value<String> produkId;
  final Value<int> qtyBox;
  final Value<int> isiPerBox;
  final Value<int> qtyStrip;
  final Value<int> hargaPerkiraanSatuan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PoItemsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.poId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.qtyBox = const Value.absent(),
    this.isiPerBox = const Value.absent(),
    this.qtyStrip = const Value.absent(),
    this.hargaPerkiraanSatuan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PoItemsCompanion.insert({
    required String id,
    required String outletId,
    required String poId,
    required String produkId,
    required int qtyBox,
    this.isiPerBox = const Value.absent(),
    required int qtyStrip,
    this.hargaPerkiraanSatuan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       poId = Value(poId),
       produkId = Value(produkId),
       qtyBox = Value(qtyBox),
       qtyStrip = Value(qtyStrip),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PoItemRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? poId,
    Expression<String>? produkId,
    Expression<int>? qtyBox,
    Expression<int>? isiPerBox,
    Expression<int>? qtyStrip,
    Expression<int>? hargaPerkiraanSatuan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (poId != null) 'po_id': poId,
      if (produkId != null) 'produk_id': produkId,
      if (qtyBox != null) 'qty_box': qtyBox,
      if (isiPerBox != null) 'isi_per_box': isiPerBox,
      if (qtyStrip != null) 'qty_strip': qtyStrip,
      if (hargaPerkiraanSatuan != null)
        'harga_perkiraan_satuan': hargaPerkiraanSatuan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PoItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? poId,
    Value<String>? produkId,
    Value<int>? qtyBox,
    Value<int>? isiPerBox,
    Value<int>? qtyStrip,
    Value<int>? hargaPerkiraanSatuan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PoItemsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      poId: poId ?? this.poId,
      produkId: produkId ?? this.produkId,
      qtyBox: qtyBox ?? this.qtyBox,
      isiPerBox: isiPerBox ?? this.isiPerBox,
      qtyStrip: qtyStrip ?? this.qtyStrip,
      hargaPerkiraanSatuan: hargaPerkiraanSatuan ?? this.hargaPerkiraanSatuan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (poId.present) {
      map['po_id'] = Variable<String>(poId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<String>(produkId.value);
    }
    if (qtyBox.present) {
      map['qty_box'] = Variable<int>(qtyBox.value);
    }
    if (isiPerBox.present) {
      map['isi_per_box'] = Variable<int>(isiPerBox.value);
    }
    if (qtyStrip.present) {
      map['qty_strip'] = Variable<int>(qtyStrip.value);
    }
    if (hargaPerkiraanSatuan.present) {
      map['harga_perkiraan_satuan'] = Variable<int>(hargaPerkiraanSatuan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PoItemsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('poId: $poId, ')
          ..write('produkId: $produkId, ')
          ..write('qtyBox: $qtyBox, ')
          ..write('isiPerBox: $isiPerBox, ')
          ..write('qtyStrip: $qtyStrip, ')
          ..write('hargaPerkiraanSatuan: $hargaPerkiraanSatuan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PenerimaansTable extends Penerimaans
    with TableInfo<$PenerimaansTable, PenerimaanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PenerimaansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id)',
    ),
  );
  static const VerificationMeta _poIdMeta = const VerificationMeta('poId');
  @override
  late final GeneratedColumn<String> poId = GeneratedColumn<String>(
    'po_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchase_orders (id)',
    ),
  );
  static const VerificationMeta _noFakturMeta = const VerificationMeta(
    'noFaktur',
  );
  @override
  late final GeneratedColumn<String> noFaktur = GeneratedColumn<String>(
    'no_faktur',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tglFakturMeta = const VerificationMeta(
    'tglFaktur',
  );
  @override
  late final GeneratedColumn<DateTime> tglFaktur = GeneratedColumn<DateTime>(
    'tgl_faktur',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisBayarMeta = const VerificationMeta(
    'jenisBayar',
  );
  @override
  late final GeneratedColumn<String> jenisBayar = GeneratedColumn<String>(
    'jenis_bayar',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jatuhTempoMeta = const VerificationMeta(
    'jatuhTempo',
  );
  @override
  late final GeneratedColumn<DateTime> jatuhTempo = GeneratedColumn<DateTime>(
    'jatuh_tempo',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalRupiahMeta = const VerificationMeta(
    'totalRupiah',
  );
  @override
  late final GeneratedColumn<int> totalRupiah = GeneratedColumn<int>(
    'total_rupiah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _fotoFakturUrlMeta = const VerificationMeta(
    'fotoFakturUrl',
  );
  @override
  late final GeneratedColumn<String> fotoFakturUrl = GeneratedColumn<String>(
    'foto_faktur_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    supplierId,
    poId,
    noFaktur,
    tglFaktur,
    jenisBayar,
    jatuhTempo,
    totalRupiah,
    fotoFakturUrl,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penerimaans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PenerimaanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('po_id')) {
      context.handle(
        _poIdMeta,
        poId.isAcceptableOrUnknown(data['po_id']!, _poIdMeta),
      );
    }
    if (data.containsKey('no_faktur')) {
      context.handle(
        _noFakturMeta,
        noFaktur.isAcceptableOrUnknown(data['no_faktur']!, _noFakturMeta),
      );
    } else if (isInserting) {
      context.missing(_noFakturMeta);
    }
    if (data.containsKey('tgl_faktur')) {
      context.handle(
        _tglFakturMeta,
        tglFaktur.isAcceptableOrUnknown(data['tgl_faktur']!, _tglFakturMeta),
      );
    } else if (isInserting) {
      context.missing(_tglFakturMeta);
    }
    if (data.containsKey('jenis_bayar')) {
      context.handle(
        _jenisBayarMeta,
        jenisBayar.isAcceptableOrUnknown(data['jenis_bayar']!, _jenisBayarMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisBayarMeta);
    }
    if (data.containsKey('jatuh_tempo')) {
      context.handle(
        _jatuhTempoMeta,
        jatuhTempo.isAcceptableOrUnknown(data['jatuh_tempo']!, _jatuhTempoMeta),
      );
    }
    if (data.containsKey('total_rupiah')) {
      context.handle(
        _totalRupiahMeta,
        totalRupiah.isAcceptableOrUnknown(
          data['total_rupiah']!,
          _totalRupiahMeta,
        ),
      );
    }
    if (data.containsKey('foto_faktur_url')) {
      context.handle(
        _fotoFakturUrlMeta,
        fotoFakturUrl.isAcceptableOrUnknown(
          data['foto_faktur_url']!,
          _fotoFakturUrlMeta,
        ),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PenerimaanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PenerimaanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      )!,
      poId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}po_id'],
      ),
      noFaktur: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_faktur'],
      )!,
      tglFaktur: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tgl_faktur'],
      )!,
      jenisBayar: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis_bayar'],
      )!,
      jatuhTempo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}jatuh_tempo'],
      ),
      totalRupiah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_rupiah'],
      )!,
      fotoFakturUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_faktur_url'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PenerimaansTable createAlias(String alias) {
    return $PenerimaansTable(attachedDatabase, alias);
  }
}

class PenerimaanRow extends DataClass implements Insertable<PenerimaanRow> {
  final String id;
  final String outletId;
  final String supplierId;
  final String? poId;
  final String noFaktur;
  final DateTime tglFaktur;
  final String jenisBayar;
  final DateTime? jatuhTempo;
  final int totalRupiah;
  final String? fotoFakturUrl;
  final String? catatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PenerimaanRow({
    required this.id,
    required this.outletId,
    required this.supplierId,
    this.poId,
    required this.noFaktur,
    required this.tglFaktur,
    required this.jenisBayar,
    this.jatuhTempo,
    required this.totalRupiah,
    this.fotoFakturUrl,
    this.catatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['supplier_id'] = Variable<String>(supplierId);
    if (!nullToAbsent || poId != null) {
      map['po_id'] = Variable<String>(poId);
    }
    map['no_faktur'] = Variable<String>(noFaktur);
    map['tgl_faktur'] = Variable<DateTime>(tglFaktur);
    map['jenis_bayar'] = Variable<String>(jenisBayar);
    if (!nullToAbsent || jatuhTempo != null) {
      map['jatuh_tempo'] = Variable<DateTime>(jatuhTempo);
    }
    map['total_rupiah'] = Variable<int>(totalRupiah);
    if (!nullToAbsent || fotoFakturUrl != null) {
      map['foto_faktur_url'] = Variable<String>(fotoFakturUrl);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PenerimaansCompanion toCompanion(bool nullToAbsent) {
    return PenerimaansCompanion(
      id: Value(id),
      outletId: Value(outletId),
      supplierId: Value(supplierId),
      poId: poId == null && nullToAbsent ? const Value.absent() : Value(poId),
      noFaktur: Value(noFaktur),
      tglFaktur: Value(tglFaktur),
      jenisBayar: Value(jenisBayar),
      jatuhTempo: jatuhTempo == null && nullToAbsent
          ? const Value.absent()
          : Value(jatuhTempo),
      totalRupiah: Value(totalRupiah),
      fotoFakturUrl: fotoFakturUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoFakturUrl),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PenerimaanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PenerimaanRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      poId: serializer.fromJson<String?>(json['poId']),
      noFaktur: serializer.fromJson<String>(json['noFaktur']),
      tglFaktur: serializer.fromJson<DateTime>(json['tglFaktur']),
      jenisBayar: serializer.fromJson<String>(json['jenisBayar']),
      jatuhTempo: serializer.fromJson<DateTime?>(json['jatuhTempo']),
      totalRupiah: serializer.fromJson<int>(json['totalRupiah']),
      fotoFakturUrl: serializer.fromJson<String?>(json['fotoFakturUrl']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'supplierId': serializer.toJson<String>(supplierId),
      'poId': serializer.toJson<String?>(poId),
      'noFaktur': serializer.toJson<String>(noFaktur),
      'tglFaktur': serializer.toJson<DateTime>(tglFaktur),
      'jenisBayar': serializer.toJson<String>(jenisBayar),
      'jatuhTempo': serializer.toJson<DateTime?>(jatuhTempo),
      'totalRupiah': serializer.toJson<int>(totalRupiah),
      'fotoFakturUrl': serializer.toJson<String?>(fotoFakturUrl),
      'catatan': serializer.toJson<String?>(catatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PenerimaanRow copyWith({
    String? id,
    String? outletId,
    String? supplierId,
    Value<String?> poId = const Value.absent(),
    String? noFaktur,
    DateTime? tglFaktur,
    String? jenisBayar,
    Value<DateTime?> jatuhTempo = const Value.absent(),
    int? totalRupiah,
    Value<String?> fotoFakturUrl = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PenerimaanRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    supplierId: supplierId ?? this.supplierId,
    poId: poId.present ? poId.value : this.poId,
    noFaktur: noFaktur ?? this.noFaktur,
    tglFaktur: tglFaktur ?? this.tglFaktur,
    jenisBayar: jenisBayar ?? this.jenisBayar,
    jatuhTempo: jatuhTempo.present ? jatuhTempo.value : this.jatuhTempo,
    totalRupiah: totalRupiah ?? this.totalRupiah,
    fotoFakturUrl: fotoFakturUrl.present
        ? fotoFakturUrl.value
        : this.fotoFakturUrl,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PenerimaanRow copyWithCompanion(PenerimaansCompanion data) {
    return PenerimaanRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      poId: data.poId.present ? data.poId.value : this.poId,
      noFaktur: data.noFaktur.present ? data.noFaktur.value : this.noFaktur,
      tglFaktur: data.tglFaktur.present ? data.tglFaktur.value : this.tglFaktur,
      jenisBayar: data.jenisBayar.present
          ? data.jenisBayar.value
          : this.jenisBayar,
      jatuhTempo: data.jatuhTempo.present
          ? data.jatuhTempo.value
          : this.jatuhTempo,
      totalRupiah: data.totalRupiah.present
          ? data.totalRupiah.value
          : this.totalRupiah,
      fotoFakturUrl: data.fotoFakturUrl.present
          ? data.fotoFakturUrl.value
          : this.fotoFakturUrl,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PenerimaanRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('supplierId: $supplierId, ')
          ..write('poId: $poId, ')
          ..write('noFaktur: $noFaktur, ')
          ..write('tglFaktur: $tglFaktur, ')
          ..write('jenisBayar: $jenisBayar, ')
          ..write('jatuhTempo: $jatuhTempo, ')
          ..write('totalRupiah: $totalRupiah, ')
          ..write('fotoFakturUrl: $fotoFakturUrl, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    supplierId,
    poId,
    noFaktur,
    tglFaktur,
    jenisBayar,
    jatuhTempo,
    totalRupiah,
    fotoFakturUrl,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PenerimaanRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.supplierId == this.supplierId &&
          other.poId == this.poId &&
          other.noFaktur == this.noFaktur &&
          other.tglFaktur == this.tglFaktur &&
          other.jenisBayar == this.jenisBayar &&
          other.jatuhTempo == this.jatuhTempo &&
          other.totalRupiah == this.totalRupiah &&
          other.fotoFakturUrl == this.fotoFakturUrl &&
          other.catatan == this.catatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PenerimaansCompanion extends UpdateCompanion<PenerimaanRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> supplierId;
  final Value<String?> poId;
  final Value<String> noFaktur;
  final Value<DateTime> tglFaktur;
  final Value<String> jenisBayar;
  final Value<DateTime?> jatuhTempo;
  final Value<int> totalRupiah;
  final Value<String?> fotoFakturUrl;
  final Value<String?> catatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PenerimaansCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.poId = const Value.absent(),
    this.noFaktur = const Value.absent(),
    this.tglFaktur = const Value.absent(),
    this.jenisBayar = const Value.absent(),
    this.jatuhTempo = const Value.absent(),
    this.totalRupiah = const Value.absent(),
    this.fotoFakturUrl = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PenerimaansCompanion.insert({
    required String id,
    required String outletId,
    required String supplierId,
    this.poId = const Value.absent(),
    required String noFaktur,
    required DateTime tglFaktur,
    required String jenisBayar,
    this.jatuhTempo = const Value.absent(),
    this.totalRupiah = const Value.absent(),
    this.fotoFakturUrl = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       supplierId = Value(supplierId),
       noFaktur = Value(noFaktur),
       tglFaktur = Value(tglFaktur),
       jenisBayar = Value(jenisBayar),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PenerimaanRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? supplierId,
    Expression<String>? poId,
    Expression<String>? noFaktur,
    Expression<DateTime>? tglFaktur,
    Expression<String>? jenisBayar,
    Expression<DateTime>? jatuhTempo,
    Expression<int>? totalRupiah,
    Expression<String>? fotoFakturUrl,
    Expression<String>? catatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (poId != null) 'po_id': poId,
      if (noFaktur != null) 'no_faktur': noFaktur,
      if (tglFaktur != null) 'tgl_faktur': tglFaktur,
      if (jenisBayar != null) 'jenis_bayar': jenisBayar,
      if (jatuhTempo != null) 'jatuh_tempo': jatuhTempo,
      if (totalRupiah != null) 'total_rupiah': totalRupiah,
      if (fotoFakturUrl != null) 'foto_faktur_url': fotoFakturUrl,
      if (catatan != null) 'catatan': catatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PenerimaansCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? supplierId,
    Value<String?>? poId,
    Value<String>? noFaktur,
    Value<DateTime>? tglFaktur,
    Value<String>? jenisBayar,
    Value<DateTime?>? jatuhTempo,
    Value<int>? totalRupiah,
    Value<String?>? fotoFakturUrl,
    Value<String?>? catatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PenerimaansCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      supplierId: supplierId ?? this.supplierId,
      poId: poId ?? this.poId,
      noFaktur: noFaktur ?? this.noFaktur,
      tglFaktur: tglFaktur ?? this.tglFaktur,
      jenisBayar: jenisBayar ?? this.jenisBayar,
      jatuhTempo: jatuhTempo ?? this.jatuhTempo,
      totalRupiah: totalRupiah ?? this.totalRupiah,
      fotoFakturUrl: fotoFakturUrl ?? this.fotoFakturUrl,
      catatan: catatan ?? this.catatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (poId.present) {
      map['po_id'] = Variable<String>(poId.value);
    }
    if (noFaktur.present) {
      map['no_faktur'] = Variable<String>(noFaktur.value);
    }
    if (tglFaktur.present) {
      map['tgl_faktur'] = Variable<DateTime>(tglFaktur.value);
    }
    if (jenisBayar.present) {
      map['jenis_bayar'] = Variable<String>(jenisBayar.value);
    }
    if (jatuhTempo.present) {
      map['jatuh_tempo'] = Variable<DateTime>(jatuhTempo.value);
    }
    if (totalRupiah.present) {
      map['total_rupiah'] = Variable<int>(totalRupiah.value);
    }
    if (fotoFakturUrl.present) {
      map['foto_faktur_url'] = Variable<String>(fotoFakturUrl.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PenerimaansCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('supplierId: $supplierId, ')
          ..write('poId: $poId, ')
          ..write('noFaktur: $noFaktur, ')
          ..write('tglFaktur: $tglFaktur, ')
          ..write('jenisBayar: $jenisBayar, ')
          ..write('jatuhTempo: $jatuhTempo, ')
          ..write('totalRupiah: $totalRupiah, ')
          ..write('fotoFakturUrl: $fotoFakturUrl, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PenerimaanItemsTable extends PenerimaanItems
    with TableInfo<$PenerimaanItemsTable, PenerimaanItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PenerimaanItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penerimaanIdMeta = const VerificationMeta(
    'penerimaanId',
  );
  @override
  late final GeneratedColumn<String> penerimaanId = GeneratedColumn<String>(
    'penerimaan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES penerimaans (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<String> produkId = GeneratedColumn<String>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produks (id)',
    ),
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES batchs (id)',
    ),
  );
  static const VerificationMeta _noBatchMeta = const VerificationMeta(
    'noBatch',
  );
  @override
  late final GeneratedColumn<String> noBatch = GeneratedColumn<String>(
    'no_batch',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tglEdMeta = const VerificationMeta('tglEd');
  @override
  late final GeneratedColumn<DateTime> tglEd = GeneratedColumn<DateTime>(
    'tgl_ed',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaBeliPerSatuanMeta =
      const VerificationMeta('hargaBeliPerSatuan');
  @override
  late final GeneratedColumn<int> hargaBeliPerSatuan = GeneratedColumn<int>(
    'harga_beli_per_satuan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<int> subtotal = GeneratedColumn<int>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selisihCatatanMeta = const VerificationMeta(
    'selisihCatatan',
  );
  @override
  late final GeneratedColumn<String> selisihCatatan = GeneratedColumn<String>(
    'selisih_catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    penerimaanId,
    produkId,
    batchId,
    noBatch,
    tglEd,
    qty,
    hargaBeliPerSatuan,
    subtotal,
    selisihCatatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penerimaan_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PenerimaanItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('penerimaan_id')) {
      context.handle(
        _penerimaanIdMeta,
        penerimaanId.isAcceptableOrUnknown(
          data['penerimaan_id']!,
          _penerimaanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_penerimaanIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    }
    if (data.containsKey('no_batch')) {
      context.handle(
        _noBatchMeta,
        noBatch.isAcceptableOrUnknown(data['no_batch']!, _noBatchMeta),
      );
    } else if (isInserting) {
      context.missing(_noBatchMeta);
    }
    if (data.containsKey('tgl_ed')) {
      context.handle(
        _tglEdMeta,
        tglEd.isAcceptableOrUnknown(data['tgl_ed']!, _tglEdMeta),
      );
    } else if (isInserting) {
      context.missing(_tglEdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('harga_beli_per_satuan')) {
      context.handle(
        _hargaBeliPerSatuanMeta,
        hargaBeliPerSatuan.isAcceptableOrUnknown(
          data['harga_beli_per_satuan']!,
          _hargaBeliPerSatuanMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_hargaBeliPerSatuanMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('selisih_catatan')) {
      context.handle(
        _selisihCatatanMeta,
        selisihCatatan.isAcceptableOrUnknown(
          data['selisih_catatan']!,
          _selisihCatatanMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PenerimaanItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PenerimaanItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      penerimaanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penerimaan_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produk_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      ),
      noBatch: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_batch'],
      )!,
      tglEd: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tgl_ed'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      hargaBeliPerSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_beli_per_satuan'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal'],
      )!,
      selisihCatatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}selisih_catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PenerimaanItemsTable createAlias(String alias) {
    return $PenerimaanItemsTable(attachedDatabase, alias);
  }
}

class PenerimaanItemRow extends DataClass
    implements Insertable<PenerimaanItemRow> {
  final String id;
  final String outletId;
  final String penerimaanId;
  final String produkId;
  final String? batchId;
  final String noBatch;
  final DateTime tglEd;
  final int qty;
  final int hargaBeliPerSatuan;
  final int subtotal;
  final String? selisihCatatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PenerimaanItemRow({
    required this.id,
    required this.outletId,
    required this.penerimaanId,
    required this.produkId,
    this.batchId,
    required this.noBatch,
    required this.tglEd,
    required this.qty,
    required this.hargaBeliPerSatuan,
    required this.subtotal,
    this.selisihCatatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['penerimaan_id'] = Variable<String>(penerimaanId);
    map['produk_id'] = Variable<String>(produkId);
    if (!nullToAbsent || batchId != null) {
      map['batch_id'] = Variable<String>(batchId);
    }
    map['no_batch'] = Variable<String>(noBatch);
    map['tgl_ed'] = Variable<DateTime>(tglEd);
    map['qty'] = Variable<int>(qty);
    map['harga_beli_per_satuan'] = Variable<int>(hargaBeliPerSatuan);
    map['subtotal'] = Variable<int>(subtotal);
    if (!nullToAbsent || selisihCatatan != null) {
      map['selisih_catatan'] = Variable<String>(selisihCatatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PenerimaanItemsCompanion toCompanion(bool nullToAbsent) {
    return PenerimaanItemsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      penerimaanId: Value(penerimaanId),
      produkId: Value(produkId),
      batchId: batchId == null && nullToAbsent
          ? const Value.absent()
          : Value(batchId),
      noBatch: Value(noBatch),
      tglEd: Value(tglEd),
      qty: Value(qty),
      hargaBeliPerSatuan: Value(hargaBeliPerSatuan),
      subtotal: Value(subtotal),
      selisihCatatan: selisihCatatan == null && nullToAbsent
          ? const Value.absent()
          : Value(selisihCatatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PenerimaanItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PenerimaanItemRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      penerimaanId: serializer.fromJson<String>(json['penerimaanId']),
      produkId: serializer.fromJson<String>(json['produkId']),
      batchId: serializer.fromJson<String?>(json['batchId']),
      noBatch: serializer.fromJson<String>(json['noBatch']),
      tglEd: serializer.fromJson<DateTime>(json['tglEd']),
      qty: serializer.fromJson<int>(json['qty']),
      hargaBeliPerSatuan: serializer.fromJson<int>(json['hargaBeliPerSatuan']),
      subtotal: serializer.fromJson<int>(json['subtotal']),
      selisihCatatan: serializer.fromJson<String?>(json['selisihCatatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'penerimaanId': serializer.toJson<String>(penerimaanId),
      'produkId': serializer.toJson<String>(produkId),
      'batchId': serializer.toJson<String?>(batchId),
      'noBatch': serializer.toJson<String>(noBatch),
      'tglEd': serializer.toJson<DateTime>(tglEd),
      'qty': serializer.toJson<int>(qty),
      'hargaBeliPerSatuan': serializer.toJson<int>(hargaBeliPerSatuan),
      'subtotal': serializer.toJson<int>(subtotal),
      'selisihCatatan': serializer.toJson<String?>(selisihCatatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PenerimaanItemRow copyWith({
    String? id,
    String? outletId,
    String? penerimaanId,
    String? produkId,
    Value<String?> batchId = const Value.absent(),
    String? noBatch,
    DateTime? tglEd,
    int? qty,
    int? hargaBeliPerSatuan,
    int? subtotal,
    Value<String?> selisihCatatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PenerimaanItemRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    penerimaanId: penerimaanId ?? this.penerimaanId,
    produkId: produkId ?? this.produkId,
    batchId: batchId.present ? batchId.value : this.batchId,
    noBatch: noBatch ?? this.noBatch,
    tglEd: tglEd ?? this.tglEd,
    qty: qty ?? this.qty,
    hargaBeliPerSatuan: hargaBeliPerSatuan ?? this.hargaBeliPerSatuan,
    subtotal: subtotal ?? this.subtotal,
    selisihCatatan: selisihCatatan.present
        ? selisihCatatan.value
        : this.selisihCatatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PenerimaanItemRow copyWithCompanion(PenerimaanItemsCompanion data) {
    return PenerimaanItemRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      penerimaanId: data.penerimaanId.present
          ? data.penerimaanId.value
          : this.penerimaanId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      noBatch: data.noBatch.present ? data.noBatch.value : this.noBatch,
      tglEd: data.tglEd.present ? data.tglEd.value : this.tglEd,
      qty: data.qty.present ? data.qty.value : this.qty,
      hargaBeliPerSatuan: data.hargaBeliPerSatuan.present
          ? data.hargaBeliPerSatuan.value
          : this.hargaBeliPerSatuan,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      selisihCatatan: data.selisihCatatan.present
          ? data.selisihCatatan.value
          : this.selisihCatatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PenerimaanItemRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penerimaanId: $penerimaanId, ')
          ..write('produkId: $produkId, ')
          ..write('batchId: $batchId, ')
          ..write('noBatch: $noBatch, ')
          ..write('tglEd: $tglEd, ')
          ..write('qty: $qty, ')
          ..write('hargaBeliPerSatuan: $hargaBeliPerSatuan, ')
          ..write('subtotal: $subtotal, ')
          ..write('selisihCatatan: $selisihCatatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    penerimaanId,
    produkId,
    batchId,
    noBatch,
    tglEd,
    qty,
    hargaBeliPerSatuan,
    subtotal,
    selisihCatatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PenerimaanItemRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.penerimaanId == this.penerimaanId &&
          other.produkId == this.produkId &&
          other.batchId == this.batchId &&
          other.noBatch == this.noBatch &&
          other.tglEd == this.tglEd &&
          other.qty == this.qty &&
          other.hargaBeliPerSatuan == this.hargaBeliPerSatuan &&
          other.subtotal == this.subtotal &&
          other.selisihCatatan == this.selisihCatatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PenerimaanItemsCompanion extends UpdateCompanion<PenerimaanItemRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> penerimaanId;
  final Value<String> produkId;
  final Value<String?> batchId;
  final Value<String> noBatch;
  final Value<DateTime> tglEd;
  final Value<int> qty;
  final Value<int> hargaBeliPerSatuan;
  final Value<int> subtotal;
  final Value<String?> selisihCatatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PenerimaanItemsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.penerimaanId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.noBatch = const Value.absent(),
    this.tglEd = const Value.absent(),
    this.qty = const Value.absent(),
    this.hargaBeliPerSatuan = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.selisihCatatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PenerimaanItemsCompanion.insert({
    required String id,
    required String outletId,
    required String penerimaanId,
    required String produkId,
    this.batchId = const Value.absent(),
    required String noBatch,
    required DateTime tglEd,
    required int qty,
    required int hargaBeliPerSatuan,
    required int subtotal,
    this.selisihCatatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       penerimaanId = Value(penerimaanId),
       produkId = Value(produkId),
       noBatch = Value(noBatch),
       tglEd = Value(tglEd),
       qty = Value(qty),
       hargaBeliPerSatuan = Value(hargaBeliPerSatuan),
       subtotal = Value(subtotal),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PenerimaanItemRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? penerimaanId,
    Expression<String>? produkId,
    Expression<String>? batchId,
    Expression<String>? noBatch,
    Expression<DateTime>? tglEd,
    Expression<int>? qty,
    Expression<int>? hargaBeliPerSatuan,
    Expression<int>? subtotal,
    Expression<String>? selisihCatatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (penerimaanId != null) 'penerimaan_id': penerimaanId,
      if (produkId != null) 'produk_id': produkId,
      if (batchId != null) 'batch_id': batchId,
      if (noBatch != null) 'no_batch': noBatch,
      if (tglEd != null) 'tgl_ed': tglEd,
      if (qty != null) 'qty': qty,
      if (hargaBeliPerSatuan != null)
        'harga_beli_per_satuan': hargaBeliPerSatuan,
      if (subtotal != null) 'subtotal': subtotal,
      if (selisihCatatan != null) 'selisih_catatan': selisihCatatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PenerimaanItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? penerimaanId,
    Value<String>? produkId,
    Value<String?>? batchId,
    Value<String>? noBatch,
    Value<DateTime>? tglEd,
    Value<int>? qty,
    Value<int>? hargaBeliPerSatuan,
    Value<int>? subtotal,
    Value<String?>? selisihCatatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PenerimaanItemsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      penerimaanId: penerimaanId ?? this.penerimaanId,
      produkId: produkId ?? this.produkId,
      batchId: batchId ?? this.batchId,
      noBatch: noBatch ?? this.noBatch,
      tglEd: tglEd ?? this.tglEd,
      qty: qty ?? this.qty,
      hargaBeliPerSatuan: hargaBeliPerSatuan ?? this.hargaBeliPerSatuan,
      subtotal: subtotal ?? this.subtotal,
      selisihCatatan: selisihCatatan ?? this.selisihCatatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (penerimaanId.present) {
      map['penerimaan_id'] = Variable<String>(penerimaanId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<String>(produkId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (noBatch.present) {
      map['no_batch'] = Variable<String>(noBatch.value);
    }
    if (tglEd.present) {
      map['tgl_ed'] = Variable<DateTime>(tglEd.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (hargaBeliPerSatuan.present) {
      map['harga_beli_per_satuan'] = Variable<int>(hargaBeliPerSatuan.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<int>(subtotal.value);
    }
    if (selisihCatatan.present) {
      map['selisih_catatan'] = Variable<String>(selisihCatatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PenerimaanItemsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penerimaanId: $penerimaanId, ')
          ..write('produkId: $produkId, ')
          ..write('batchId: $batchId, ')
          ..write('noBatch: $noBatch, ')
          ..write('tglEd: $tglEd, ')
          ..write('qty: $qty, ')
          ..write('hargaBeliPerSatuan: $hargaBeliPerSatuan, ')
          ..write('subtotal: $subtotal, ')
          ..write('selisihCatatan: $selisihCatatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HutangsTable extends Hutangs with TableInfo<$HutangsTable, HutangRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HutangsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penerimaanIdMeta = const VerificationMeta(
    'penerimaanId',
  );
  @override
  late final GeneratedColumn<String> penerimaanId = GeneratedColumn<String>(
    'penerimaan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES penerimaans (id)',
    ),
  );
  static const VerificationMeta _supplierIdMeta = const VerificationMeta(
    'supplierId',
  );
  @override
  late final GeneratedColumn<String> supplierId = GeneratedColumn<String>(
    'supplier_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES suppliers (id)',
    ),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jatuhTempoMeta = const VerificationMeta(
    'jatuhTempo',
  );
  @override
  late final GeneratedColumn<DateTime> jatuhTempo = GeneratedColumn<DateTime>(
    'jatuh_tempo',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('belum_lunas'),
  );
  static const VerificationMeta _tglLunasMeta = const VerificationMeta(
    'tglLunas',
  );
  @override
  late final GeneratedColumn<DateTime> tglLunas = GeneratedColumn<DateTime>(
    'tgl_lunas',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _buktiUrlMeta = const VerificationMeta(
    'buktiUrl',
  );
  @override
  late final GeneratedColumn<String> buktiUrl = GeneratedColumn<String>(
    'bukti_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    penerimaanId,
    supplierId,
    total,
    jatuhTempo,
    status,
    tglLunas,
    buktiUrl,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hutangs';
  @override
  VerificationContext validateIntegrity(
    Insertable<HutangRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('penerimaan_id')) {
      context.handle(
        _penerimaanIdMeta,
        penerimaanId.isAcceptableOrUnknown(
          data['penerimaan_id']!,
          _penerimaanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_penerimaanIdMeta);
    }
    if (data.containsKey('supplier_id')) {
      context.handle(
        _supplierIdMeta,
        supplierId.isAcceptableOrUnknown(data['supplier_id']!, _supplierIdMeta),
      );
    } else if (isInserting) {
      context.missing(_supplierIdMeta);
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('jatuh_tempo')) {
      context.handle(
        _jatuhTempoMeta,
        jatuhTempo.isAcceptableOrUnknown(data['jatuh_tempo']!, _jatuhTempoMeta),
      );
    } else if (isInserting) {
      context.missing(_jatuhTempoMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('tgl_lunas')) {
      context.handle(
        _tglLunasMeta,
        tglLunas.isAcceptableOrUnknown(data['tgl_lunas']!, _tglLunasMeta),
      );
    }
    if (data.containsKey('bukti_url')) {
      context.handle(
        _buktiUrlMeta,
        buktiUrl.isAcceptableOrUnknown(data['bukti_url']!, _buktiUrlMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HutangRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HutangRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      penerimaanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penerimaan_id'],
      )!,
      supplierId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplier_id'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total'],
      )!,
      jatuhTempo: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}jatuh_tempo'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      tglLunas: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tgl_lunas'],
      ),
      buktiUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bukti_url'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $HutangsTable createAlias(String alias) {
    return $HutangsTable(attachedDatabase, alias);
  }
}

class HutangRow extends DataClass implements Insertable<HutangRow> {
  final String id;
  final String outletId;
  final String penerimaanId;
  final String supplierId;
  final int total;
  final DateTime jatuhTempo;
  final String status;
  final DateTime? tglLunas;
  final String? buktiUrl;
  final String? catatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const HutangRow({
    required this.id,
    required this.outletId,
    required this.penerimaanId,
    required this.supplierId,
    required this.total,
    required this.jatuhTempo,
    required this.status,
    this.tglLunas,
    this.buktiUrl,
    this.catatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['penerimaan_id'] = Variable<String>(penerimaanId);
    map['supplier_id'] = Variable<String>(supplierId);
    map['total'] = Variable<int>(total);
    map['jatuh_tempo'] = Variable<DateTime>(jatuhTempo);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || tglLunas != null) {
      map['tgl_lunas'] = Variable<DateTime>(tglLunas);
    }
    if (!nullToAbsent || buktiUrl != null) {
      map['bukti_url'] = Variable<String>(buktiUrl);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  HutangsCompanion toCompanion(bool nullToAbsent) {
    return HutangsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      penerimaanId: Value(penerimaanId),
      supplierId: Value(supplierId),
      total: Value(total),
      jatuhTempo: Value(jatuhTempo),
      status: Value(status),
      tglLunas: tglLunas == null && nullToAbsent
          ? const Value.absent()
          : Value(tglLunas),
      buktiUrl: buktiUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(buktiUrl),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory HutangRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HutangRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      penerimaanId: serializer.fromJson<String>(json['penerimaanId']),
      supplierId: serializer.fromJson<String>(json['supplierId']),
      total: serializer.fromJson<int>(json['total']),
      jatuhTempo: serializer.fromJson<DateTime>(json['jatuhTempo']),
      status: serializer.fromJson<String>(json['status']),
      tglLunas: serializer.fromJson<DateTime?>(json['tglLunas']),
      buktiUrl: serializer.fromJson<String?>(json['buktiUrl']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'penerimaanId': serializer.toJson<String>(penerimaanId),
      'supplierId': serializer.toJson<String>(supplierId),
      'total': serializer.toJson<int>(total),
      'jatuhTempo': serializer.toJson<DateTime>(jatuhTempo),
      'status': serializer.toJson<String>(status),
      'tglLunas': serializer.toJson<DateTime?>(tglLunas),
      'buktiUrl': serializer.toJson<String?>(buktiUrl),
      'catatan': serializer.toJson<String?>(catatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  HutangRow copyWith({
    String? id,
    String? outletId,
    String? penerimaanId,
    String? supplierId,
    int? total,
    DateTime? jatuhTempo,
    String? status,
    Value<DateTime?> tglLunas = const Value.absent(),
    Value<String?> buktiUrl = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => HutangRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    penerimaanId: penerimaanId ?? this.penerimaanId,
    supplierId: supplierId ?? this.supplierId,
    total: total ?? this.total,
    jatuhTempo: jatuhTempo ?? this.jatuhTempo,
    status: status ?? this.status,
    tglLunas: tglLunas.present ? tglLunas.value : this.tglLunas,
    buktiUrl: buktiUrl.present ? buktiUrl.value : this.buktiUrl,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  HutangRow copyWithCompanion(HutangsCompanion data) {
    return HutangRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      penerimaanId: data.penerimaanId.present
          ? data.penerimaanId.value
          : this.penerimaanId,
      supplierId: data.supplierId.present
          ? data.supplierId.value
          : this.supplierId,
      total: data.total.present ? data.total.value : this.total,
      jatuhTempo: data.jatuhTempo.present
          ? data.jatuhTempo.value
          : this.jatuhTempo,
      status: data.status.present ? data.status.value : this.status,
      tglLunas: data.tglLunas.present ? data.tglLunas.value : this.tglLunas,
      buktiUrl: data.buktiUrl.present ? data.buktiUrl.value : this.buktiUrl,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HutangRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penerimaanId: $penerimaanId, ')
          ..write('supplierId: $supplierId, ')
          ..write('total: $total, ')
          ..write('jatuhTempo: $jatuhTempo, ')
          ..write('status: $status, ')
          ..write('tglLunas: $tglLunas, ')
          ..write('buktiUrl: $buktiUrl, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    penerimaanId,
    supplierId,
    total,
    jatuhTempo,
    status,
    tglLunas,
    buktiUrl,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HutangRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.penerimaanId == this.penerimaanId &&
          other.supplierId == this.supplierId &&
          other.total == this.total &&
          other.jatuhTempo == this.jatuhTempo &&
          other.status == this.status &&
          other.tglLunas == this.tglLunas &&
          other.buktiUrl == this.buktiUrl &&
          other.catatan == this.catatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class HutangsCompanion extends UpdateCompanion<HutangRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> penerimaanId;
  final Value<String> supplierId;
  final Value<int> total;
  final Value<DateTime> jatuhTempo;
  final Value<String> status;
  final Value<DateTime?> tglLunas;
  final Value<String?> buktiUrl;
  final Value<String?> catatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const HutangsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.penerimaanId = const Value.absent(),
    this.supplierId = const Value.absent(),
    this.total = const Value.absent(),
    this.jatuhTempo = const Value.absent(),
    this.status = const Value.absent(),
    this.tglLunas = const Value.absent(),
    this.buktiUrl = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HutangsCompanion.insert({
    required String id,
    required String outletId,
    required String penerimaanId,
    required String supplierId,
    required int total,
    required DateTime jatuhTempo,
    this.status = const Value.absent(),
    this.tglLunas = const Value.absent(),
    this.buktiUrl = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       penerimaanId = Value(penerimaanId),
       supplierId = Value(supplierId),
       total = Value(total),
       jatuhTempo = Value(jatuhTempo),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<HutangRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? penerimaanId,
    Expression<String>? supplierId,
    Expression<int>? total,
    Expression<DateTime>? jatuhTempo,
    Expression<String>? status,
    Expression<DateTime>? tglLunas,
    Expression<String>? buktiUrl,
    Expression<String>? catatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (penerimaanId != null) 'penerimaan_id': penerimaanId,
      if (supplierId != null) 'supplier_id': supplierId,
      if (total != null) 'total': total,
      if (jatuhTempo != null) 'jatuh_tempo': jatuhTempo,
      if (status != null) 'status': status,
      if (tglLunas != null) 'tgl_lunas': tglLunas,
      if (buktiUrl != null) 'bukti_url': buktiUrl,
      if (catatan != null) 'catatan': catatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HutangsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? penerimaanId,
    Value<String>? supplierId,
    Value<int>? total,
    Value<DateTime>? jatuhTempo,
    Value<String>? status,
    Value<DateTime?>? tglLunas,
    Value<String?>? buktiUrl,
    Value<String?>? catatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return HutangsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      penerimaanId: penerimaanId ?? this.penerimaanId,
      supplierId: supplierId ?? this.supplierId,
      total: total ?? this.total,
      jatuhTempo: jatuhTempo ?? this.jatuhTempo,
      status: status ?? this.status,
      tglLunas: tglLunas ?? this.tglLunas,
      buktiUrl: buktiUrl ?? this.buktiUrl,
      catatan: catatan ?? this.catatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (penerimaanId.present) {
      map['penerimaan_id'] = Variable<String>(penerimaanId.value);
    }
    if (supplierId.present) {
      map['supplier_id'] = Variable<String>(supplierId.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (jatuhTempo.present) {
      map['jatuh_tempo'] = Variable<DateTime>(jatuhTempo.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (tglLunas.present) {
      map['tgl_lunas'] = Variable<DateTime>(tglLunas.value);
    }
    if (buktiUrl.present) {
      map['bukti_url'] = Variable<String>(buktiUrl.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HutangsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penerimaanId: $penerimaanId, ')
          ..write('supplierId: $supplierId, ')
          ..write('total: $total, ')
          ..write('jatuhTempo: $jatuhTempo, ')
          ..write('status: $status, ')
          ..write('tglLunas: $tglLunas, ')
          ..write('buktiUrl: $buktiUrl, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ShiftsTable extends Shifts with TableInfo<$ShiftsTable, ShiftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ShiftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penggunaBukaMeta = const VerificationMeta(
    'penggunaBuka',
  );
  @override
  late final GeneratedColumn<String> penggunaBuka = GeneratedColumn<String>(
    'pengguna_buka',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waktuBukaMeta = const VerificationMeta(
    'waktuBuka',
  );
  @override
  late final GeneratedColumn<DateTime> waktuBuka = GeneratedColumn<DateTime>(
    'waktu_buka',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _modalAwalMeta = const VerificationMeta(
    'modalAwal',
  );
  @override
  late final GeneratedColumn<int> modalAwal = GeneratedColumn<int>(
    'modal_awal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penggunaTutupMeta = const VerificationMeta(
    'penggunaTutup',
  );
  @override
  late final GeneratedColumn<String> penggunaTutup = GeneratedColumn<String>(
    'pengguna_tutup',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _waktuTutupMeta = const VerificationMeta(
    'waktuTutup',
  );
  @override
  late final GeneratedColumn<DateTime> waktuTutup = GeneratedColumn<DateTime>(
    'waktu_tutup',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kasFisikMeta = const VerificationMeta(
    'kasFisik',
  );
  @override
  late final GeneratedColumn<int> kasFisik = GeneratedColumn<int>(
    'kas_fisik',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _kasSeharusnyaMeta = const VerificationMeta(
    'kasSeharusnya',
  );
  @override
  late final GeneratedColumn<int> kasSeharusnya = GeneratedColumn<int>(
    'kas_seharusnya',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _setoranMeta = const VerificationMeta(
    'setoran',
  );
  @override
  late final GeneratedColumn<int> setoran = GeneratedColumn<int>(
    'setoran',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _selisihMeta = const VerificationMeta(
    'selisih',
  );
  @override
  late final GeneratedColumn<int> selisih = GeneratedColumn<int>(
    'selisih',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diterimaOlehMeta = const VerificationMeta(
    'diterimaOleh',
  );
  @override
  late final GeneratedColumn<String> diterimaOleh = GeneratedColumn<String>(
    'diterima_oleh',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('buka'),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    penggunaBuka,
    waktuBuka,
    modalAwal,
    penggunaTutup,
    waktuTutup,
    kasFisik,
    kasSeharusnya,
    setoran,
    selisih,
    diterimaOleh,
    keterangan,
    status,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'shifts';
  @override
  VerificationContext validateIntegrity(
    Insertable<ShiftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('pengguna_buka')) {
      context.handle(
        _penggunaBukaMeta,
        penggunaBuka.isAcceptableOrUnknown(
          data['pengguna_buka']!,
          _penggunaBukaMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_penggunaBukaMeta);
    }
    if (data.containsKey('waktu_buka')) {
      context.handle(
        _waktuBukaMeta,
        waktuBuka.isAcceptableOrUnknown(data['waktu_buka']!, _waktuBukaMeta),
      );
    } else if (isInserting) {
      context.missing(_waktuBukaMeta);
    }
    if (data.containsKey('modal_awal')) {
      context.handle(
        _modalAwalMeta,
        modalAwal.isAcceptableOrUnknown(data['modal_awal']!, _modalAwalMeta),
      );
    } else if (isInserting) {
      context.missing(_modalAwalMeta);
    }
    if (data.containsKey('pengguna_tutup')) {
      context.handle(
        _penggunaTutupMeta,
        penggunaTutup.isAcceptableOrUnknown(
          data['pengguna_tutup']!,
          _penggunaTutupMeta,
        ),
      );
    }
    if (data.containsKey('waktu_tutup')) {
      context.handle(
        _waktuTutupMeta,
        waktuTutup.isAcceptableOrUnknown(data['waktu_tutup']!, _waktuTutupMeta),
      );
    }
    if (data.containsKey('kas_fisik')) {
      context.handle(
        _kasFisikMeta,
        kasFisik.isAcceptableOrUnknown(data['kas_fisik']!, _kasFisikMeta),
      );
    }
    if (data.containsKey('kas_seharusnya')) {
      context.handle(
        _kasSeharusnyaMeta,
        kasSeharusnya.isAcceptableOrUnknown(
          data['kas_seharusnya']!,
          _kasSeharusnyaMeta,
        ),
      );
    }
    if (data.containsKey('setoran')) {
      context.handle(
        _setoranMeta,
        setoran.isAcceptableOrUnknown(data['setoran']!, _setoranMeta),
      );
    }
    if (data.containsKey('selisih')) {
      context.handle(
        _selisihMeta,
        selisih.isAcceptableOrUnknown(data['selisih']!, _selisihMeta),
      );
    }
    if (data.containsKey('diterima_oleh')) {
      context.handle(
        _diterimaOlehMeta,
        diterimaOleh.isAcceptableOrUnknown(
          data['diterima_oleh']!,
          _diterimaOlehMeta,
        ),
      );
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ShiftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ShiftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      penggunaBuka: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pengguna_buka'],
      )!,
      waktuBuka: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waktu_buka'],
      )!,
      modalAwal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}modal_awal'],
      )!,
      penggunaTutup: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pengguna_tutup'],
      ),
      waktuTutup: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waktu_tutup'],
      ),
      kasFisik: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kas_fisik'],
      ),
      kasSeharusnya: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kas_seharusnya'],
      ),
      setoran: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}setoran'],
      )!,
      selisih: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selisih'],
      ),
      diterimaOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diterima_oleh'],
      ),
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ShiftsTable createAlias(String alias) {
    return $ShiftsTable(attachedDatabase, alias);
  }
}

class ShiftRow extends DataClass implements Insertable<ShiftRow> {
  final String id;
  final String outletId;
  final String penggunaBuka;
  final DateTime waktuBuka;
  final int modalAwal;
  final String? penggunaTutup;
  final DateTime? waktuTutup;
  final int? kasFisik;
  final int? kasSeharusnya;
  final int setoran;
  final int? selisih;
  final String? diterimaOleh;
  final String? keterangan;
  final String status;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ShiftRow({
    required this.id,
    required this.outletId,
    required this.penggunaBuka,
    required this.waktuBuka,
    required this.modalAwal,
    this.penggunaTutup,
    this.waktuTutup,
    this.kasFisik,
    this.kasSeharusnya,
    required this.setoran,
    this.selisih,
    this.diterimaOleh,
    this.keterangan,
    required this.status,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['pengguna_buka'] = Variable<String>(penggunaBuka);
    map['waktu_buka'] = Variable<DateTime>(waktuBuka);
    map['modal_awal'] = Variable<int>(modalAwal);
    if (!nullToAbsent || penggunaTutup != null) {
      map['pengguna_tutup'] = Variable<String>(penggunaTutup);
    }
    if (!nullToAbsent || waktuTutup != null) {
      map['waktu_tutup'] = Variable<DateTime>(waktuTutup);
    }
    if (!nullToAbsent || kasFisik != null) {
      map['kas_fisik'] = Variable<int>(kasFisik);
    }
    if (!nullToAbsent || kasSeharusnya != null) {
      map['kas_seharusnya'] = Variable<int>(kasSeharusnya);
    }
    map['setoran'] = Variable<int>(setoran);
    if (!nullToAbsent || selisih != null) {
      map['selisih'] = Variable<int>(selisih);
    }
    if (!nullToAbsent || diterimaOleh != null) {
      map['diterima_oleh'] = Variable<String>(diterimaOleh);
    }
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ShiftsCompanion toCompanion(bool nullToAbsent) {
    return ShiftsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      penggunaBuka: Value(penggunaBuka),
      waktuBuka: Value(waktuBuka),
      modalAwal: Value(modalAwal),
      penggunaTutup: penggunaTutup == null && nullToAbsent
          ? const Value.absent()
          : Value(penggunaTutup),
      waktuTutup: waktuTutup == null && nullToAbsent
          ? const Value.absent()
          : Value(waktuTutup),
      kasFisik: kasFisik == null && nullToAbsent
          ? const Value.absent()
          : Value(kasFisik),
      kasSeharusnya: kasSeharusnya == null && nullToAbsent
          ? const Value.absent()
          : Value(kasSeharusnya),
      setoran: Value(setoran),
      selisih: selisih == null && nullToAbsent
          ? const Value.absent()
          : Value(selisih),
      diterimaOleh: diterimaOleh == null && nullToAbsent
          ? const Value.absent()
          : Value(diterimaOleh),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      status: Value(status),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ShiftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ShiftRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      penggunaBuka: serializer.fromJson<String>(json['penggunaBuka']),
      waktuBuka: serializer.fromJson<DateTime>(json['waktuBuka']),
      modalAwal: serializer.fromJson<int>(json['modalAwal']),
      penggunaTutup: serializer.fromJson<String?>(json['penggunaTutup']),
      waktuTutup: serializer.fromJson<DateTime?>(json['waktuTutup']),
      kasFisik: serializer.fromJson<int?>(json['kasFisik']),
      kasSeharusnya: serializer.fromJson<int?>(json['kasSeharusnya']),
      setoran: serializer.fromJson<int>(json['setoran']),
      selisih: serializer.fromJson<int?>(json['selisih']),
      diterimaOleh: serializer.fromJson<String?>(json['diterimaOleh']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      status: serializer.fromJson<String>(json['status']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'penggunaBuka': serializer.toJson<String>(penggunaBuka),
      'waktuBuka': serializer.toJson<DateTime>(waktuBuka),
      'modalAwal': serializer.toJson<int>(modalAwal),
      'penggunaTutup': serializer.toJson<String?>(penggunaTutup),
      'waktuTutup': serializer.toJson<DateTime?>(waktuTutup),
      'kasFisik': serializer.toJson<int?>(kasFisik),
      'kasSeharusnya': serializer.toJson<int?>(kasSeharusnya),
      'setoran': serializer.toJson<int>(setoran),
      'selisih': serializer.toJson<int?>(selisih),
      'diterimaOleh': serializer.toJson<String?>(diterimaOleh),
      'keterangan': serializer.toJson<String?>(keterangan),
      'status': serializer.toJson<String>(status),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ShiftRow copyWith({
    String? id,
    String? outletId,
    String? penggunaBuka,
    DateTime? waktuBuka,
    int? modalAwal,
    Value<String?> penggunaTutup = const Value.absent(),
    Value<DateTime?> waktuTutup = const Value.absent(),
    Value<int?> kasFisik = const Value.absent(),
    Value<int?> kasSeharusnya = const Value.absent(),
    int? setoran,
    Value<int?> selisih = const Value.absent(),
    Value<String?> diterimaOleh = const Value.absent(),
    Value<String?> keterangan = const Value.absent(),
    String? status,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ShiftRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    penggunaBuka: penggunaBuka ?? this.penggunaBuka,
    waktuBuka: waktuBuka ?? this.waktuBuka,
    modalAwal: modalAwal ?? this.modalAwal,
    penggunaTutup: penggunaTutup.present
        ? penggunaTutup.value
        : this.penggunaTutup,
    waktuTutup: waktuTutup.present ? waktuTutup.value : this.waktuTutup,
    kasFisik: kasFisik.present ? kasFisik.value : this.kasFisik,
    kasSeharusnya: kasSeharusnya.present
        ? kasSeharusnya.value
        : this.kasSeharusnya,
    setoran: setoran ?? this.setoran,
    selisih: selisih.present ? selisih.value : this.selisih,
    diterimaOleh: diterimaOleh.present ? diterimaOleh.value : this.diterimaOleh,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    status: status ?? this.status,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ShiftRow copyWithCompanion(ShiftsCompanion data) {
    return ShiftRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      penggunaBuka: data.penggunaBuka.present
          ? data.penggunaBuka.value
          : this.penggunaBuka,
      waktuBuka: data.waktuBuka.present ? data.waktuBuka.value : this.waktuBuka,
      modalAwal: data.modalAwal.present ? data.modalAwal.value : this.modalAwal,
      penggunaTutup: data.penggunaTutup.present
          ? data.penggunaTutup.value
          : this.penggunaTutup,
      waktuTutup: data.waktuTutup.present
          ? data.waktuTutup.value
          : this.waktuTutup,
      kasFisik: data.kasFisik.present ? data.kasFisik.value : this.kasFisik,
      kasSeharusnya: data.kasSeharusnya.present
          ? data.kasSeharusnya.value
          : this.kasSeharusnya,
      setoran: data.setoran.present ? data.setoran.value : this.setoran,
      selisih: data.selisih.present ? data.selisih.value : this.selisih,
      diterimaOleh: data.diterimaOleh.present
          ? data.diterimaOleh.value
          : this.diterimaOleh,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      status: data.status.present ? data.status.value : this.status,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ShiftRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penggunaBuka: $penggunaBuka, ')
          ..write('waktuBuka: $waktuBuka, ')
          ..write('modalAwal: $modalAwal, ')
          ..write('penggunaTutup: $penggunaTutup, ')
          ..write('waktuTutup: $waktuTutup, ')
          ..write('kasFisik: $kasFisik, ')
          ..write('kasSeharusnya: $kasSeharusnya, ')
          ..write('setoran: $setoran, ')
          ..write('selisih: $selisih, ')
          ..write('diterimaOleh: $diterimaOleh, ')
          ..write('keterangan: $keterangan, ')
          ..write('status: $status, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    penggunaBuka,
    waktuBuka,
    modalAwal,
    penggunaTutup,
    waktuTutup,
    kasFisik,
    kasSeharusnya,
    setoran,
    selisih,
    diterimaOleh,
    keterangan,
    status,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ShiftRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.penggunaBuka == this.penggunaBuka &&
          other.waktuBuka == this.waktuBuka &&
          other.modalAwal == this.modalAwal &&
          other.penggunaTutup == this.penggunaTutup &&
          other.waktuTutup == this.waktuTutup &&
          other.kasFisik == this.kasFisik &&
          other.kasSeharusnya == this.kasSeharusnya &&
          other.setoran == this.setoran &&
          other.selisih == this.selisih &&
          other.diterimaOleh == this.diterimaOleh &&
          other.keterangan == this.keterangan &&
          other.status == this.status &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ShiftsCompanion extends UpdateCompanion<ShiftRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> penggunaBuka;
  final Value<DateTime> waktuBuka;
  final Value<int> modalAwal;
  final Value<String?> penggunaTutup;
  final Value<DateTime?> waktuTutup;
  final Value<int?> kasFisik;
  final Value<int?> kasSeharusnya;
  final Value<int> setoran;
  final Value<int?> selisih;
  final Value<String?> diterimaOleh;
  final Value<String?> keterangan;
  final Value<String> status;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ShiftsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.penggunaBuka = const Value.absent(),
    this.waktuBuka = const Value.absent(),
    this.modalAwal = const Value.absent(),
    this.penggunaTutup = const Value.absent(),
    this.waktuTutup = const Value.absent(),
    this.kasFisik = const Value.absent(),
    this.kasSeharusnya = const Value.absent(),
    this.setoran = const Value.absent(),
    this.selisih = const Value.absent(),
    this.diterimaOleh = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.status = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ShiftsCompanion.insert({
    required String id,
    required String outletId,
    required String penggunaBuka,
    required DateTime waktuBuka,
    required int modalAwal,
    this.penggunaTutup = const Value.absent(),
    this.waktuTutup = const Value.absent(),
    this.kasFisik = const Value.absent(),
    this.kasSeharusnya = const Value.absent(),
    this.setoran = const Value.absent(),
    this.selisih = const Value.absent(),
    this.diterimaOleh = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.status = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       penggunaBuka = Value(penggunaBuka),
       waktuBuka = Value(waktuBuka),
       modalAwal = Value(modalAwal),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ShiftRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? penggunaBuka,
    Expression<DateTime>? waktuBuka,
    Expression<int>? modalAwal,
    Expression<String>? penggunaTutup,
    Expression<DateTime>? waktuTutup,
    Expression<int>? kasFisik,
    Expression<int>? kasSeharusnya,
    Expression<int>? setoran,
    Expression<int>? selisih,
    Expression<String>? diterimaOleh,
    Expression<String>? keterangan,
    Expression<String>? status,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (penggunaBuka != null) 'pengguna_buka': penggunaBuka,
      if (waktuBuka != null) 'waktu_buka': waktuBuka,
      if (modalAwal != null) 'modal_awal': modalAwal,
      if (penggunaTutup != null) 'pengguna_tutup': penggunaTutup,
      if (waktuTutup != null) 'waktu_tutup': waktuTutup,
      if (kasFisik != null) 'kas_fisik': kasFisik,
      if (kasSeharusnya != null) 'kas_seharusnya': kasSeharusnya,
      if (setoran != null) 'setoran': setoran,
      if (selisih != null) 'selisih': selisih,
      if (diterimaOleh != null) 'diterima_oleh': diterimaOleh,
      if (keterangan != null) 'keterangan': keterangan,
      if (status != null) 'status': status,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ShiftsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? penggunaBuka,
    Value<DateTime>? waktuBuka,
    Value<int>? modalAwal,
    Value<String?>? penggunaTutup,
    Value<DateTime?>? waktuTutup,
    Value<int?>? kasFisik,
    Value<int?>? kasSeharusnya,
    Value<int>? setoran,
    Value<int?>? selisih,
    Value<String?>? diterimaOleh,
    Value<String?>? keterangan,
    Value<String>? status,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ShiftsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      penggunaBuka: penggunaBuka ?? this.penggunaBuka,
      waktuBuka: waktuBuka ?? this.waktuBuka,
      modalAwal: modalAwal ?? this.modalAwal,
      penggunaTutup: penggunaTutup ?? this.penggunaTutup,
      waktuTutup: waktuTutup ?? this.waktuTutup,
      kasFisik: kasFisik ?? this.kasFisik,
      kasSeharusnya: kasSeharusnya ?? this.kasSeharusnya,
      setoran: setoran ?? this.setoran,
      selisih: selisih ?? this.selisih,
      diterimaOleh: diterimaOleh ?? this.diterimaOleh,
      keterangan: keterangan ?? this.keterangan,
      status: status ?? this.status,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (penggunaBuka.present) {
      map['pengguna_buka'] = Variable<String>(penggunaBuka.value);
    }
    if (waktuBuka.present) {
      map['waktu_buka'] = Variable<DateTime>(waktuBuka.value);
    }
    if (modalAwal.present) {
      map['modal_awal'] = Variable<int>(modalAwal.value);
    }
    if (penggunaTutup.present) {
      map['pengguna_tutup'] = Variable<String>(penggunaTutup.value);
    }
    if (waktuTutup.present) {
      map['waktu_tutup'] = Variable<DateTime>(waktuTutup.value);
    }
    if (kasFisik.present) {
      map['kas_fisik'] = Variable<int>(kasFisik.value);
    }
    if (kasSeharusnya.present) {
      map['kas_seharusnya'] = Variable<int>(kasSeharusnya.value);
    }
    if (setoran.present) {
      map['setoran'] = Variable<int>(setoran.value);
    }
    if (selisih.present) {
      map['selisih'] = Variable<int>(selisih.value);
    }
    if (diterimaOleh.present) {
      map['diterima_oleh'] = Variable<String>(diterimaOleh.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ShiftsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penggunaBuka: $penggunaBuka, ')
          ..write('waktuBuka: $waktuBuka, ')
          ..write('modalAwal: $modalAwal, ')
          ..write('penggunaTutup: $penggunaTutup, ')
          ..write('waktuTutup: $waktuTutup, ')
          ..write('kasFisik: $kasFisik, ')
          ..write('kasSeharusnya: $kasSeharusnya, ')
          ..write('setoran: $setoran, ')
          ..write('selisih: $selisih, ')
          ..write('diterimaOleh: $diterimaOleh, ')
          ..write('keterangan: $keterangan, ')
          ..write('status: $status, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PenjualansTable extends Penjualans
    with TableInfo<$PenjualansTable, PenjualanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PenjualansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shiftIdMeta = const VerificationMeta(
    'shiftId',
  );
  @override
  late final GeneratedColumn<String> shiftId = GeneratedColumn<String>(
    'shift_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shifts (id)',
    ),
  );
  static const VerificationMeta _noStrukMeta = const VerificationMeta(
    'noStruk',
  );
  @override
  late final GeneratedColumn<String> noStruk = GeneratedColumn<String>(
    'no_struk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waktuMeta = const VerificationMeta('waktu');
  @override
  late final GeneratedColumn<DateTime> waktu = GeneratedColumn<DateTime>(
    'waktu',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<int> subtotal = GeneratedColumn<int>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diskonPersenMeta = const VerificationMeta(
    'diskonPersen',
  );
  @override
  late final GeneratedColumn<int> diskonPersen = GeneratedColumn<int>(
    'diskon_persen',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _diskonRupiahMeta = const VerificationMeta(
    'diskonRupiah',
  );
  @override
  late final GeneratedColumn<int> diskonRupiah = GeneratedColumn<int>(
    'diskon_rupiah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _metodeMeta = const VerificationMeta('metode');
  @override
  late final GeneratedColumn<String> metode = GeneratedColumn<String>(
    'metode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dibayarMeta = const VerificationMeta(
    'dibayar',
  );
  @override
  late final GeneratedColumn<int> dibayar = GeneratedColumn<int>(
    'dibayar',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kembaliMeta = const VerificationMeta(
    'kembali',
  );
  @override
  late final GeneratedColumn<int> kembali = GeneratedColumn<int>(
    'kembali',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('selesai'),
  );
  static const VerificationMeta _batalRefIdMeta = const VerificationMeta(
    'batalRefId',
  );
  @override
  late final GeneratedColumn<String> batalRefId = GeneratedColumn<String>(
    'batal_ref_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    shiftId,
    noStruk,
    waktu,
    subtotal,
    diskonPersen,
    diskonRupiah,
    total,
    metode,
    dibayar,
    kembali,
    status,
    batalRefId,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penjualans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PenjualanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('shift_id')) {
      context.handle(
        _shiftIdMeta,
        shiftId.isAcceptableOrUnknown(data['shift_id']!, _shiftIdMeta),
      );
    } else if (isInserting) {
      context.missing(_shiftIdMeta);
    }
    if (data.containsKey('no_struk')) {
      context.handle(
        _noStrukMeta,
        noStruk.isAcceptableOrUnknown(data['no_struk']!, _noStrukMeta),
      );
    } else if (isInserting) {
      context.missing(_noStrukMeta);
    }
    if (data.containsKey('waktu')) {
      context.handle(
        _waktuMeta,
        waktu.isAcceptableOrUnknown(data['waktu']!, _waktuMeta),
      );
    } else if (isInserting) {
      context.missing(_waktuMeta);
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('diskon_persen')) {
      context.handle(
        _diskonPersenMeta,
        diskonPersen.isAcceptableOrUnknown(
          data['diskon_persen']!,
          _diskonPersenMeta,
        ),
      );
    }
    if (data.containsKey('diskon_rupiah')) {
      context.handle(
        _diskonRupiahMeta,
        diskonRupiah.isAcceptableOrUnknown(
          data['diskon_rupiah']!,
          _diskonRupiahMeta,
        ),
      );
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    if (data.containsKey('metode')) {
      context.handle(
        _metodeMeta,
        metode.isAcceptableOrUnknown(data['metode']!, _metodeMeta),
      );
    } else if (isInserting) {
      context.missing(_metodeMeta);
    }
    if (data.containsKey('dibayar')) {
      context.handle(
        _dibayarMeta,
        dibayar.isAcceptableOrUnknown(data['dibayar']!, _dibayarMeta),
      );
    } else if (isInserting) {
      context.missing(_dibayarMeta);
    }
    if (data.containsKey('kembali')) {
      context.handle(
        _kembaliMeta,
        kembali.isAcceptableOrUnknown(data['kembali']!, _kembaliMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('batal_ref_id')) {
      context.handle(
        _batalRefIdMeta,
        batalRefId.isAcceptableOrUnknown(
          data['batal_ref_id']!,
          _batalRefIdMeta,
        ),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PenjualanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PenjualanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      shiftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_id'],
      )!,
      noStruk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}no_struk'],
      )!,
      waktu: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waktu'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal'],
      )!,
      diskonPersen: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diskon_persen'],
      )!,
      diskonRupiah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diskon_rupiah'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total'],
      )!,
      metode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metode'],
      )!,
      dibayar: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dibayar'],
      )!,
      kembali: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}kembali'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      batalRefId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batal_ref_id'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PenjualansTable createAlias(String alias) {
    return $PenjualansTable(attachedDatabase, alias);
  }
}

class PenjualanRow extends DataClass implements Insertable<PenjualanRow> {
  final String id;
  final String outletId;
  final String shiftId;
  final String noStruk;
  final DateTime waktu;
  final int subtotal;
  final int diskonPersen;
  final int diskonRupiah;
  final int total;
  final String metode;
  final int dibayar;
  final int kembali;
  final String status;
  final String? batalRefId;
  final String? catatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PenjualanRow({
    required this.id,
    required this.outletId,
    required this.shiftId,
    required this.noStruk,
    required this.waktu,
    required this.subtotal,
    required this.diskonPersen,
    required this.diskonRupiah,
    required this.total,
    required this.metode,
    required this.dibayar,
    required this.kembali,
    required this.status,
    this.batalRefId,
    this.catatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['shift_id'] = Variable<String>(shiftId);
    map['no_struk'] = Variable<String>(noStruk);
    map['waktu'] = Variable<DateTime>(waktu);
    map['subtotal'] = Variable<int>(subtotal);
    map['diskon_persen'] = Variable<int>(diskonPersen);
    map['diskon_rupiah'] = Variable<int>(diskonRupiah);
    map['total'] = Variable<int>(total);
    map['metode'] = Variable<String>(metode);
    map['dibayar'] = Variable<int>(dibayar);
    map['kembali'] = Variable<int>(kembali);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || batalRefId != null) {
      map['batal_ref_id'] = Variable<String>(batalRefId);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PenjualansCompanion toCompanion(bool nullToAbsent) {
    return PenjualansCompanion(
      id: Value(id),
      outletId: Value(outletId),
      shiftId: Value(shiftId),
      noStruk: Value(noStruk),
      waktu: Value(waktu),
      subtotal: Value(subtotal),
      diskonPersen: Value(diskonPersen),
      diskonRupiah: Value(diskonRupiah),
      total: Value(total),
      metode: Value(metode),
      dibayar: Value(dibayar),
      kembali: Value(kembali),
      status: Value(status),
      batalRefId: batalRefId == null && nullToAbsent
          ? const Value.absent()
          : Value(batalRefId),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PenjualanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PenjualanRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      shiftId: serializer.fromJson<String>(json['shiftId']),
      noStruk: serializer.fromJson<String>(json['noStruk']),
      waktu: serializer.fromJson<DateTime>(json['waktu']),
      subtotal: serializer.fromJson<int>(json['subtotal']),
      diskonPersen: serializer.fromJson<int>(json['diskonPersen']),
      diskonRupiah: serializer.fromJson<int>(json['diskonRupiah']),
      total: serializer.fromJson<int>(json['total']),
      metode: serializer.fromJson<String>(json['metode']),
      dibayar: serializer.fromJson<int>(json['dibayar']),
      kembali: serializer.fromJson<int>(json['kembali']),
      status: serializer.fromJson<String>(json['status']),
      batalRefId: serializer.fromJson<String?>(json['batalRefId']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'shiftId': serializer.toJson<String>(shiftId),
      'noStruk': serializer.toJson<String>(noStruk),
      'waktu': serializer.toJson<DateTime>(waktu),
      'subtotal': serializer.toJson<int>(subtotal),
      'diskonPersen': serializer.toJson<int>(diskonPersen),
      'diskonRupiah': serializer.toJson<int>(diskonRupiah),
      'total': serializer.toJson<int>(total),
      'metode': serializer.toJson<String>(metode),
      'dibayar': serializer.toJson<int>(dibayar),
      'kembali': serializer.toJson<int>(kembali),
      'status': serializer.toJson<String>(status),
      'batalRefId': serializer.toJson<String?>(batalRefId),
      'catatan': serializer.toJson<String?>(catatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PenjualanRow copyWith({
    String? id,
    String? outletId,
    String? shiftId,
    String? noStruk,
    DateTime? waktu,
    int? subtotal,
    int? diskonPersen,
    int? diskonRupiah,
    int? total,
    String? metode,
    int? dibayar,
    int? kembali,
    String? status,
    Value<String?> batalRefId = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PenjualanRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    shiftId: shiftId ?? this.shiftId,
    noStruk: noStruk ?? this.noStruk,
    waktu: waktu ?? this.waktu,
    subtotal: subtotal ?? this.subtotal,
    diskonPersen: diskonPersen ?? this.diskonPersen,
    diskonRupiah: diskonRupiah ?? this.diskonRupiah,
    total: total ?? this.total,
    metode: metode ?? this.metode,
    dibayar: dibayar ?? this.dibayar,
    kembali: kembali ?? this.kembali,
    status: status ?? this.status,
    batalRefId: batalRefId.present ? batalRefId.value : this.batalRefId,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PenjualanRow copyWithCompanion(PenjualansCompanion data) {
    return PenjualanRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      shiftId: data.shiftId.present ? data.shiftId.value : this.shiftId,
      noStruk: data.noStruk.present ? data.noStruk.value : this.noStruk,
      waktu: data.waktu.present ? data.waktu.value : this.waktu,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      diskonPersen: data.diskonPersen.present
          ? data.diskonPersen.value
          : this.diskonPersen,
      diskonRupiah: data.diskonRupiah.present
          ? data.diskonRupiah.value
          : this.diskonRupiah,
      total: data.total.present ? data.total.value : this.total,
      metode: data.metode.present ? data.metode.value : this.metode,
      dibayar: data.dibayar.present ? data.dibayar.value : this.dibayar,
      kembali: data.kembali.present ? data.kembali.value : this.kembali,
      status: data.status.present ? data.status.value : this.status,
      batalRefId: data.batalRefId.present
          ? data.batalRefId.value
          : this.batalRefId,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PenjualanRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('shiftId: $shiftId, ')
          ..write('noStruk: $noStruk, ')
          ..write('waktu: $waktu, ')
          ..write('subtotal: $subtotal, ')
          ..write('diskonPersen: $diskonPersen, ')
          ..write('diskonRupiah: $diskonRupiah, ')
          ..write('total: $total, ')
          ..write('metode: $metode, ')
          ..write('dibayar: $dibayar, ')
          ..write('kembali: $kembali, ')
          ..write('status: $status, ')
          ..write('batalRefId: $batalRefId, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    shiftId,
    noStruk,
    waktu,
    subtotal,
    diskonPersen,
    diskonRupiah,
    total,
    metode,
    dibayar,
    kembali,
    status,
    batalRefId,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PenjualanRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.shiftId == this.shiftId &&
          other.noStruk == this.noStruk &&
          other.waktu == this.waktu &&
          other.subtotal == this.subtotal &&
          other.diskonPersen == this.diskonPersen &&
          other.diskonRupiah == this.diskonRupiah &&
          other.total == this.total &&
          other.metode == this.metode &&
          other.dibayar == this.dibayar &&
          other.kembali == this.kembali &&
          other.status == this.status &&
          other.batalRefId == this.batalRefId &&
          other.catatan == this.catatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PenjualansCompanion extends UpdateCompanion<PenjualanRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> shiftId;
  final Value<String> noStruk;
  final Value<DateTime> waktu;
  final Value<int> subtotal;
  final Value<int> diskonPersen;
  final Value<int> diskonRupiah;
  final Value<int> total;
  final Value<String> metode;
  final Value<int> dibayar;
  final Value<int> kembali;
  final Value<String> status;
  final Value<String?> batalRefId;
  final Value<String?> catatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PenjualansCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.shiftId = const Value.absent(),
    this.noStruk = const Value.absent(),
    this.waktu = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.diskonPersen = const Value.absent(),
    this.diskonRupiah = const Value.absent(),
    this.total = const Value.absent(),
    this.metode = const Value.absent(),
    this.dibayar = const Value.absent(),
    this.kembali = const Value.absent(),
    this.status = const Value.absent(),
    this.batalRefId = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PenjualansCompanion.insert({
    required String id,
    required String outletId,
    required String shiftId,
    required String noStruk,
    required DateTime waktu,
    required int subtotal,
    this.diskonPersen = const Value.absent(),
    this.diskonRupiah = const Value.absent(),
    required int total,
    required String metode,
    required int dibayar,
    this.kembali = const Value.absent(),
    this.status = const Value.absent(),
    this.batalRefId = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       shiftId = Value(shiftId),
       noStruk = Value(noStruk),
       waktu = Value(waktu),
       subtotal = Value(subtotal),
       total = Value(total),
       metode = Value(metode),
       dibayar = Value(dibayar),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PenjualanRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? shiftId,
    Expression<String>? noStruk,
    Expression<DateTime>? waktu,
    Expression<int>? subtotal,
    Expression<int>? diskonPersen,
    Expression<int>? diskonRupiah,
    Expression<int>? total,
    Expression<String>? metode,
    Expression<int>? dibayar,
    Expression<int>? kembali,
    Expression<String>? status,
    Expression<String>? batalRefId,
    Expression<String>? catatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (shiftId != null) 'shift_id': shiftId,
      if (noStruk != null) 'no_struk': noStruk,
      if (waktu != null) 'waktu': waktu,
      if (subtotal != null) 'subtotal': subtotal,
      if (diskonPersen != null) 'diskon_persen': diskonPersen,
      if (diskonRupiah != null) 'diskon_rupiah': diskonRupiah,
      if (total != null) 'total': total,
      if (metode != null) 'metode': metode,
      if (dibayar != null) 'dibayar': dibayar,
      if (kembali != null) 'kembali': kembali,
      if (status != null) 'status': status,
      if (batalRefId != null) 'batal_ref_id': batalRefId,
      if (catatan != null) 'catatan': catatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PenjualansCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? shiftId,
    Value<String>? noStruk,
    Value<DateTime>? waktu,
    Value<int>? subtotal,
    Value<int>? diskonPersen,
    Value<int>? diskonRupiah,
    Value<int>? total,
    Value<String>? metode,
    Value<int>? dibayar,
    Value<int>? kembali,
    Value<String>? status,
    Value<String?>? batalRefId,
    Value<String?>? catatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PenjualansCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      shiftId: shiftId ?? this.shiftId,
      noStruk: noStruk ?? this.noStruk,
      waktu: waktu ?? this.waktu,
      subtotal: subtotal ?? this.subtotal,
      diskonPersen: diskonPersen ?? this.diskonPersen,
      diskonRupiah: diskonRupiah ?? this.diskonRupiah,
      total: total ?? this.total,
      metode: metode ?? this.metode,
      dibayar: dibayar ?? this.dibayar,
      kembali: kembali ?? this.kembali,
      status: status ?? this.status,
      batalRefId: batalRefId ?? this.batalRefId,
      catatan: catatan ?? this.catatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (shiftId.present) {
      map['shift_id'] = Variable<String>(shiftId.value);
    }
    if (noStruk.present) {
      map['no_struk'] = Variable<String>(noStruk.value);
    }
    if (waktu.present) {
      map['waktu'] = Variable<DateTime>(waktu.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<int>(subtotal.value);
    }
    if (diskonPersen.present) {
      map['diskon_persen'] = Variable<int>(diskonPersen.value);
    }
    if (diskonRupiah.present) {
      map['diskon_rupiah'] = Variable<int>(diskonRupiah.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    if (metode.present) {
      map['metode'] = Variable<String>(metode.value);
    }
    if (dibayar.present) {
      map['dibayar'] = Variable<int>(dibayar.value);
    }
    if (kembali.present) {
      map['kembali'] = Variable<int>(kembali.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (batalRefId.present) {
      map['batal_ref_id'] = Variable<String>(batalRefId.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PenjualansCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('shiftId: $shiftId, ')
          ..write('noStruk: $noStruk, ')
          ..write('waktu: $waktu, ')
          ..write('subtotal: $subtotal, ')
          ..write('diskonPersen: $diskonPersen, ')
          ..write('diskonRupiah: $diskonRupiah, ')
          ..write('total: $total, ')
          ..write('metode: $metode, ')
          ..write('dibayar: $dibayar, ')
          ..write('kembali: $kembali, ')
          ..write('status: $status, ')
          ..write('batalRefId: $batalRefId, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PenjualanItemsTable extends PenjualanItems
    with TableInfo<$PenjualanItemsTable, PenjualanItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PenjualanItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penjualanIdMeta = const VerificationMeta(
    'penjualanId',
  );
  @override
  late final GeneratedColumn<String> penjualanId = GeneratedColumn<String>(
    'penjualan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES penjualans (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<String> produkId = GeneratedColumn<String>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produks (id)',
    ),
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES batchs (id)',
    ),
  );
  static const VerificationMeta _qtyMeta = const VerificationMeta('qty');
  @override
  late final GeneratedColumn<int> qty = GeneratedColumn<int>(
    'qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaMeta = const VerificationMeta('harga');
  @override
  late final GeneratedColumn<int> harga = GeneratedColumn<int>(
    'harga',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hppMeta = const VerificationMeta('hpp');
  @override
  late final GeneratedColumn<int> hpp = GeneratedColumn<int>(
    'hpp',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diskonItemMeta = const VerificationMeta(
    'diskonItem',
  );
  @override
  late final GeneratedColumn<int> diskonItem = GeneratedColumn<int>(
    'diskon_item',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _subtotalMeta = const VerificationMeta(
    'subtotal',
  );
  @override
  late final GeneratedColumn<int> subtotal = GeneratedColumn<int>(
    'subtotal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    penjualanId,
    produkId,
    batchId,
    qty,
    harga,
    hpp,
    diskonItem,
    subtotal,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'penjualan_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<PenjualanItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('penjualan_id')) {
      context.handle(
        _penjualanIdMeta,
        penjualanId.isAcceptableOrUnknown(
          data['penjualan_id']!,
          _penjualanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_penjualanIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('qty')) {
      context.handle(
        _qtyMeta,
        qty.isAcceptableOrUnknown(data['qty']!, _qtyMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyMeta);
    }
    if (data.containsKey('harga')) {
      context.handle(
        _hargaMeta,
        harga.isAcceptableOrUnknown(data['harga']!, _hargaMeta),
      );
    } else if (isInserting) {
      context.missing(_hargaMeta);
    }
    if (data.containsKey('hpp')) {
      context.handle(
        _hppMeta,
        hpp.isAcceptableOrUnknown(data['hpp']!, _hppMeta),
      );
    } else if (isInserting) {
      context.missing(_hppMeta);
    }
    if (data.containsKey('diskon_item')) {
      context.handle(
        _diskonItemMeta,
        diskonItem.isAcceptableOrUnknown(data['diskon_item']!, _diskonItemMeta),
      );
    }
    if (data.containsKey('subtotal')) {
      context.handle(
        _subtotalMeta,
        subtotal.isAcceptableOrUnknown(data['subtotal']!, _subtotalMeta),
      );
    } else if (isInserting) {
      context.missing(_subtotalMeta);
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PenjualanItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PenjualanItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      penjualanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penjualan_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produk_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      qty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty'],
      )!,
      harga: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga'],
      )!,
      hpp: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}hpp'],
      )!,
      diskonItem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}diskon_item'],
      )!,
      subtotal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}subtotal'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PenjualanItemsTable createAlias(String alias) {
    return $PenjualanItemsTable(attachedDatabase, alias);
  }
}

class PenjualanItemRow extends DataClass
    implements Insertable<PenjualanItemRow> {
  final String id;
  final String outletId;
  final String penjualanId;
  final String produkId;
  final String batchId;
  final int qty;
  final int harga;
  final int hpp;
  final int diskonItem;
  final int subtotal;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PenjualanItemRow({
    required this.id,
    required this.outletId,
    required this.penjualanId,
    required this.produkId,
    required this.batchId,
    required this.qty,
    required this.harga,
    required this.hpp,
    required this.diskonItem,
    required this.subtotal,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['penjualan_id'] = Variable<String>(penjualanId);
    map['produk_id'] = Variable<String>(produkId);
    map['batch_id'] = Variable<String>(batchId);
    map['qty'] = Variable<int>(qty);
    map['harga'] = Variable<int>(harga);
    map['hpp'] = Variable<int>(hpp);
    map['diskon_item'] = Variable<int>(diskonItem);
    map['subtotal'] = Variable<int>(subtotal);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PenjualanItemsCompanion toCompanion(bool nullToAbsent) {
    return PenjualanItemsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      penjualanId: Value(penjualanId),
      produkId: Value(produkId),
      batchId: Value(batchId),
      qty: Value(qty),
      harga: Value(harga),
      hpp: Value(hpp),
      diskonItem: Value(diskonItem),
      subtotal: Value(subtotal),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PenjualanItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PenjualanItemRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      penjualanId: serializer.fromJson<String>(json['penjualanId']),
      produkId: serializer.fromJson<String>(json['produkId']),
      batchId: serializer.fromJson<String>(json['batchId']),
      qty: serializer.fromJson<int>(json['qty']),
      harga: serializer.fromJson<int>(json['harga']),
      hpp: serializer.fromJson<int>(json['hpp']),
      diskonItem: serializer.fromJson<int>(json['diskonItem']),
      subtotal: serializer.fromJson<int>(json['subtotal']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'penjualanId': serializer.toJson<String>(penjualanId),
      'produkId': serializer.toJson<String>(produkId),
      'batchId': serializer.toJson<String>(batchId),
      'qty': serializer.toJson<int>(qty),
      'harga': serializer.toJson<int>(harga),
      'hpp': serializer.toJson<int>(hpp),
      'diskonItem': serializer.toJson<int>(diskonItem),
      'subtotal': serializer.toJson<int>(subtotal),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PenjualanItemRow copyWith({
    String? id,
    String? outletId,
    String? penjualanId,
    String? produkId,
    String? batchId,
    int? qty,
    int? harga,
    int? hpp,
    int? diskonItem,
    int? subtotal,
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PenjualanItemRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    penjualanId: penjualanId ?? this.penjualanId,
    produkId: produkId ?? this.produkId,
    batchId: batchId ?? this.batchId,
    qty: qty ?? this.qty,
    harga: harga ?? this.harga,
    hpp: hpp ?? this.hpp,
    diskonItem: diskonItem ?? this.diskonItem,
    subtotal: subtotal ?? this.subtotal,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PenjualanItemRow copyWithCompanion(PenjualanItemsCompanion data) {
    return PenjualanItemRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      penjualanId: data.penjualanId.present
          ? data.penjualanId.value
          : this.penjualanId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      qty: data.qty.present ? data.qty.value : this.qty,
      harga: data.harga.present ? data.harga.value : this.harga,
      hpp: data.hpp.present ? data.hpp.value : this.hpp,
      diskonItem: data.diskonItem.present
          ? data.diskonItem.value
          : this.diskonItem,
      subtotal: data.subtotal.present ? data.subtotal.value : this.subtotal,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PenjualanItemRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penjualanId: $penjualanId, ')
          ..write('produkId: $produkId, ')
          ..write('batchId: $batchId, ')
          ..write('qty: $qty, ')
          ..write('harga: $harga, ')
          ..write('hpp: $hpp, ')
          ..write('diskonItem: $diskonItem, ')
          ..write('subtotal: $subtotal, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    penjualanId,
    produkId,
    batchId,
    qty,
    harga,
    hpp,
    diskonItem,
    subtotal,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PenjualanItemRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.penjualanId == this.penjualanId &&
          other.produkId == this.produkId &&
          other.batchId == this.batchId &&
          other.qty == this.qty &&
          other.harga == this.harga &&
          other.hpp == this.hpp &&
          other.diskonItem == this.diskonItem &&
          other.subtotal == this.subtotal &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PenjualanItemsCompanion extends UpdateCompanion<PenjualanItemRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> penjualanId;
  final Value<String> produkId;
  final Value<String> batchId;
  final Value<int> qty;
  final Value<int> harga;
  final Value<int> hpp;
  final Value<int> diskonItem;
  final Value<int> subtotal;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PenjualanItemsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.penjualanId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.qty = const Value.absent(),
    this.harga = const Value.absent(),
    this.hpp = const Value.absent(),
    this.diskonItem = const Value.absent(),
    this.subtotal = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PenjualanItemsCompanion.insert({
    required String id,
    required String outletId,
    required String penjualanId,
    required String produkId,
    required String batchId,
    required int qty,
    required int harga,
    required int hpp,
    this.diskonItem = const Value.absent(),
    required int subtotal,
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       penjualanId = Value(penjualanId),
       produkId = Value(produkId),
       batchId = Value(batchId),
       qty = Value(qty),
       harga = Value(harga),
       hpp = Value(hpp),
       subtotal = Value(subtotal),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PenjualanItemRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? penjualanId,
    Expression<String>? produkId,
    Expression<String>? batchId,
    Expression<int>? qty,
    Expression<int>? harga,
    Expression<int>? hpp,
    Expression<int>? diskonItem,
    Expression<int>? subtotal,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (penjualanId != null) 'penjualan_id': penjualanId,
      if (produkId != null) 'produk_id': produkId,
      if (batchId != null) 'batch_id': batchId,
      if (qty != null) 'qty': qty,
      if (harga != null) 'harga': harga,
      if (hpp != null) 'hpp': hpp,
      if (diskonItem != null) 'diskon_item': diskonItem,
      if (subtotal != null) 'subtotal': subtotal,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PenjualanItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? penjualanId,
    Value<String>? produkId,
    Value<String>? batchId,
    Value<int>? qty,
    Value<int>? harga,
    Value<int>? hpp,
    Value<int>? diskonItem,
    Value<int>? subtotal,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PenjualanItemsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      penjualanId: penjualanId ?? this.penjualanId,
      produkId: produkId ?? this.produkId,
      batchId: batchId ?? this.batchId,
      qty: qty ?? this.qty,
      harga: harga ?? this.harga,
      hpp: hpp ?? this.hpp,
      diskonItem: diskonItem ?? this.diskonItem,
      subtotal: subtotal ?? this.subtotal,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (penjualanId.present) {
      map['penjualan_id'] = Variable<String>(penjualanId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<String>(produkId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (qty.present) {
      map['qty'] = Variable<int>(qty.value);
    }
    if (harga.present) {
      map['harga'] = Variable<int>(harga.value);
    }
    if (hpp.present) {
      map['hpp'] = Variable<int>(hpp.value);
    }
    if (diskonItem.present) {
      map['diskon_item'] = Variable<int>(diskonItem.value);
    }
    if (subtotal.present) {
      map['subtotal'] = Variable<int>(subtotal.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PenjualanItemsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penjualanId: $penjualanId, ')
          ..write('produkId: $produkId, ')
          ..write('batchId: $batchId, ')
          ..write('qty: $qty, ')
          ..write('harga: $harga, ')
          ..write('hpp: $hpp, ')
          ..write('diskonItem: $diskonItem, ')
          ..write('subtotal: $subtotal, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ResepsTable extends Reseps with TableInfo<$ResepsTable, ResepRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ResepsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penjualanIdMeta = const VerificationMeta(
    'penjualanId',
  );
  @override
  late final GeneratedColumn<String> penjualanId = GeneratedColumn<String>(
    'penjualan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES penjualans (id)',
    ),
  );
  static const VerificationMeta _namaPasienMeta = const VerificationMeta(
    'namaPasien',
  );
  @override
  late final GeneratedColumn<String> namaPasien = GeneratedColumn<String>(
    'nama_pasien',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _namaDokterMeta = const VerificationMeta(
    'namaDokter',
  );
  @override
  late final GeneratedColumn<String> namaDokter = GeneratedColumn<String>(
    'nama_dokter',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fotoUrlMeta = const VerificationMeta(
    'fotoUrl',
  );
  @override
  late final GeneratedColumn<String> fotoUrl = GeneratedColumn<String>(
    'foto_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    penjualanId,
    namaPasien,
    namaDokter,
    fotoUrl,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reseps';
  @override
  VerificationContext validateIntegrity(
    Insertable<ResepRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('penjualan_id')) {
      context.handle(
        _penjualanIdMeta,
        penjualanId.isAcceptableOrUnknown(
          data['penjualan_id']!,
          _penjualanIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_penjualanIdMeta);
    }
    if (data.containsKey('nama_pasien')) {
      context.handle(
        _namaPasienMeta,
        namaPasien.isAcceptableOrUnknown(data['nama_pasien']!, _namaPasienMeta),
      );
    } else if (isInserting) {
      context.missing(_namaPasienMeta);
    }
    if (data.containsKey('nama_dokter')) {
      context.handle(
        _namaDokterMeta,
        namaDokter.isAcceptableOrUnknown(data['nama_dokter']!, _namaDokterMeta),
      );
    } else if (isInserting) {
      context.missing(_namaDokterMeta);
    }
    if (data.containsKey('foto_url')) {
      context.handle(
        _fotoUrlMeta,
        fotoUrl.isAcceptableOrUnknown(data['foto_url']!, _fotoUrlMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ResepRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ResepRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      penjualanId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}penjualan_id'],
      )!,
      namaPasien: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_pasien'],
      )!,
      namaDokter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nama_dokter'],
      )!,
      fotoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_url'],
      ),
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $ResepsTable createAlias(String alias) {
    return $ResepsTable(attachedDatabase, alias);
  }
}

class ResepRow extends DataClass implements Insertable<ResepRow> {
  final String id;
  final String outletId;
  final String penjualanId;
  final String namaPasien;
  final String namaDokter;
  final String? fotoUrl;
  final String? catatan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const ResepRow({
    required this.id,
    required this.outletId,
    required this.penjualanId,
    required this.namaPasien,
    required this.namaDokter,
    this.fotoUrl,
    this.catatan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['penjualan_id'] = Variable<String>(penjualanId);
    map['nama_pasien'] = Variable<String>(namaPasien);
    map['nama_dokter'] = Variable<String>(namaDokter);
    if (!nullToAbsent || fotoUrl != null) {
      map['foto_url'] = Variable<String>(fotoUrl);
    }
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  ResepsCompanion toCompanion(bool nullToAbsent) {
    return ResepsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      penjualanId: Value(penjualanId),
      namaPasien: Value(namaPasien),
      namaDokter: Value(namaDokter),
      fotoUrl: fotoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoUrl),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory ResepRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ResepRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      penjualanId: serializer.fromJson<String>(json['penjualanId']),
      namaPasien: serializer.fromJson<String>(json['namaPasien']),
      namaDokter: serializer.fromJson<String>(json['namaDokter']),
      fotoUrl: serializer.fromJson<String?>(json['fotoUrl']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'penjualanId': serializer.toJson<String>(penjualanId),
      'namaPasien': serializer.toJson<String>(namaPasien),
      'namaDokter': serializer.toJson<String>(namaDokter),
      'fotoUrl': serializer.toJson<String?>(fotoUrl),
      'catatan': serializer.toJson<String?>(catatan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  ResepRow copyWith({
    String? id,
    String? outletId,
    String? penjualanId,
    String? namaPasien,
    String? namaDokter,
    Value<String?> fotoUrl = const Value.absent(),
    Value<String?> catatan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => ResepRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    penjualanId: penjualanId ?? this.penjualanId,
    namaPasien: namaPasien ?? this.namaPasien,
    namaDokter: namaDokter ?? this.namaDokter,
    fotoUrl: fotoUrl.present ? fotoUrl.value : this.fotoUrl,
    catatan: catatan.present ? catatan.value : this.catatan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  ResepRow copyWithCompanion(ResepsCompanion data) {
    return ResepRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      penjualanId: data.penjualanId.present
          ? data.penjualanId.value
          : this.penjualanId,
      namaPasien: data.namaPasien.present
          ? data.namaPasien.value
          : this.namaPasien,
      namaDokter: data.namaDokter.present
          ? data.namaDokter.value
          : this.namaDokter,
      fotoUrl: data.fotoUrl.present ? data.fotoUrl.value : this.fotoUrl,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ResepRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penjualanId: $penjualanId, ')
          ..write('namaPasien: $namaPasien, ')
          ..write('namaDokter: $namaDokter, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    penjualanId,
    namaPasien,
    namaDokter,
    fotoUrl,
    catatan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ResepRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.penjualanId == this.penjualanId &&
          other.namaPasien == this.namaPasien &&
          other.namaDokter == this.namaDokter &&
          other.fotoUrl == this.fotoUrl &&
          other.catatan == this.catatan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class ResepsCompanion extends UpdateCompanion<ResepRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> penjualanId;
  final Value<String> namaPasien;
  final Value<String> namaDokter;
  final Value<String?> fotoUrl;
  final Value<String?> catatan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const ResepsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.penjualanId = const Value.absent(),
    this.namaPasien = const Value.absent(),
    this.namaDokter = const Value.absent(),
    this.fotoUrl = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ResepsCompanion.insert({
    required String id,
    required String outletId,
    required String penjualanId,
    required String namaPasien,
    required String namaDokter,
    this.fotoUrl = const Value.absent(),
    this.catatan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       penjualanId = Value(penjualanId),
       namaPasien = Value(namaPasien),
       namaDokter = Value(namaDokter),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ResepRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? penjualanId,
    Expression<String>? namaPasien,
    Expression<String>? namaDokter,
    Expression<String>? fotoUrl,
    Expression<String>? catatan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (penjualanId != null) 'penjualan_id': penjualanId,
      if (namaPasien != null) 'nama_pasien': namaPasien,
      if (namaDokter != null) 'nama_dokter': namaDokter,
      if (fotoUrl != null) 'foto_url': fotoUrl,
      if (catatan != null) 'catatan': catatan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ResepsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? penjualanId,
    Value<String>? namaPasien,
    Value<String>? namaDokter,
    Value<String?>? fotoUrl,
    Value<String?>? catatan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return ResepsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      penjualanId: penjualanId ?? this.penjualanId,
      namaPasien: namaPasien ?? this.namaPasien,
      namaDokter: namaDokter ?? this.namaDokter,
      fotoUrl: fotoUrl ?? this.fotoUrl,
      catatan: catatan ?? this.catatan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (penjualanId.present) {
      map['penjualan_id'] = Variable<String>(penjualanId.value);
    }
    if (namaPasien.present) {
      map['nama_pasien'] = Variable<String>(namaPasien.value);
    }
    if (namaDokter.present) {
      map['nama_dokter'] = Variable<String>(namaDokter.value);
    }
    if (fotoUrl.present) {
      map['foto_url'] = Variable<String>(fotoUrl.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ResepsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penjualanId: $penjualanId, ')
          ..write('namaPasien: $namaPasien, ')
          ..write('namaDokter: $namaDokter, ')
          ..write('fotoUrl: $fotoUrl, ')
          ..write('catatan: $catatan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PengeluaransTable extends Pengeluarans
    with TableInfo<$PengeluaransTable, PengeluaranRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PengeluaransTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shiftIdMeta = const VerificationMeta(
    'shiftId',
  );
  @override
  late final GeneratedColumn<String> shiftId = GeneratedColumn<String>(
    'shift_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES shifts (id)',
    ),
  );
  static const VerificationMeta _kategoriMeta = const VerificationMeta(
    'kategori',
  );
  @override
  late final GeneratedColumn<String> kategori = GeneratedColumn<String>(
    'kategori',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jumlahMeta = const VerificationMeta('jumlah');
  @override
  late final GeneratedColumn<int> jumlah = GeneratedColumn<int>(
    'jumlah',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sumberMeta = const VerificationMeta('sumber');
  @override
  late final GeneratedColumn<String> sumber = GeneratedColumn<String>(
    'sumber',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waktuMeta = const VerificationMeta('waktu');
  @override
  late final GeneratedColumn<DateTime> waktu = GeneratedColumn<DateTime>(
    'waktu',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fotoNotaUrlMeta = const VerificationMeta(
    'fotoNotaUrl',
  );
  @override
  late final GeneratedColumn<String> fotoNotaUrl = GeneratedColumn<String>(
    'foto_nota_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _hutangIdMeta = const VerificationMeta(
    'hutangId',
  );
  @override
  late final GeneratedColumn<String> hutangId = GeneratedColumn<String>(
    'hutang_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES hutangs (id)',
    ),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    shiftId,
    kategori,
    jumlah,
    sumber,
    waktu,
    keterangan,
    fotoNotaUrl,
    hutangId,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pengeluarans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PengeluaranRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('shift_id')) {
      context.handle(
        _shiftIdMeta,
        shiftId.isAcceptableOrUnknown(data['shift_id']!, _shiftIdMeta),
      );
    }
    if (data.containsKey('kategori')) {
      context.handle(
        _kategoriMeta,
        kategori.isAcceptableOrUnknown(data['kategori']!, _kategoriMeta),
      );
    } else if (isInserting) {
      context.missing(_kategoriMeta);
    }
    if (data.containsKey('jumlah')) {
      context.handle(
        _jumlahMeta,
        jumlah.isAcceptableOrUnknown(data['jumlah']!, _jumlahMeta),
      );
    } else if (isInserting) {
      context.missing(_jumlahMeta);
    }
    if (data.containsKey('sumber')) {
      context.handle(
        _sumberMeta,
        sumber.isAcceptableOrUnknown(data['sumber']!, _sumberMeta),
      );
    } else if (isInserting) {
      context.missing(_sumberMeta);
    }
    if (data.containsKey('waktu')) {
      context.handle(
        _waktuMeta,
        waktu.isAcceptableOrUnknown(data['waktu']!, _waktuMeta),
      );
    } else if (isInserting) {
      context.missing(_waktuMeta);
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('foto_nota_url')) {
      context.handle(
        _fotoNotaUrlMeta,
        fotoNotaUrl.isAcceptableOrUnknown(
          data['foto_nota_url']!,
          _fotoNotaUrlMeta,
        ),
      );
    }
    if (data.containsKey('hutang_id')) {
      context.handle(
        _hutangIdMeta,
        hutangId.isAcceptableOrUnknown(data['hutang_id']!, _hutangIdMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PengeluaranRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PengeluaranRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      shiftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shift_id'],
      ),
      kategori: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}kategori'],
      )!,
      jumlah: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}jumlah'],
      )!,
      sumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sumber'],
      )!,
      waktu: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}waktu'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      fotoNotaUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}foto_nota_url'],
      ),
      hutangId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}hutang_id'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PengeluaransTable createAlias(String alias) {
    return $PengeluaransTable(attachedDatabase, alias);
  }
}

class PengeluaranRow extends DataClass implements Insertable<PengeluaranRow> {
  final String id;
  final String outletId;
  final String? shiftId;
  final String kategori;
  final int jumlah;
  final String sumber;
  final DateTime waktu;
  final String? keterangan;
  final String? fotoNotaUrl;
  final String? hutangId;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PengeluaranRow({
    required this.id,
    required this.outletId,
    this.shiftId,
    required this.kategori,
    required this.jumlah,
    required this.sumber,
    required this.waktu,
    this.keterangan,
    this.fotoNotaUrl,
    this.hutangId,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    if (!nullToAbsent || shiftId != null) {
      map['shift_id'] = Variable<String>(shiftId);
    }
    map['kategori'] = Variable<String>(kategori);
    map['jumlah'] = Variable<int>(jumlah);
    map['sumber'] = Variable<String>(sumber);
    map['waktu'] = Variable<DateTime>(waktu);
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    if (!nullToAbsent || fotoNotaUrl != null) {
      map['foto_nota_url'] = Variable<String>(fotoNotaUrl);
    }
    if (!nullToAbsent || hutangId != null) {
      map['hutang_id'] = Variable<String>(hutangId);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PengeluaransCompanion toCompanion(bool nullToAbsent) {
    return PengeluaransCompanion(
      id: Value(id),
      outletId: Value(outletId),
      shiftId: shiftId == null && nullToAbsent
          ? const Value.absent()
          : Value(shiftId),
      kategori: Value(kategori),
      jumlah: Value(jumlah),
      sumber: Value(sumber),
      waktu: Value(waktu),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      fotoNotaUrl: fotoNotaUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(fotoNotaUrl),
      hutangId: hutangId == null && nullToAbsent
          ? const Value.absent()
          : Value(hutangId),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PengeluaranRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PengeluaranRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      shiftId: serializer.fromJson<String?>(json['shiftId']),
      kategori: serializer.fromJson<String>(json['kategori']),
      jumlah: serializer.fromJson<int>(json['jumlah']),
      sumber: serializer.fromJson<String>(json['sumber']),
      waktu: serializer.fromJson<DateTime>(json['waktu']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      fotoNotaUrl: serializer.fromJson<String?>(json['fotoNotaUrl']),
      hutangId: serializer.fromJson<String?>(json['hutangId']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'shiftId': serializer.toJson<String?>(shiftId),
      'kategori': serializer.toJson<String>(kategori),
      'jumlah': serializer.toJson<int>(jumlah),
      'sumber': serializer.toJson<String>(sumber),
      'waktu': serializer.toJson<DateTime>(waktu),
      'keterangan': serializer.toJson<String?>(keterangan),
      'fotoNotaUrl': serializer.toJson<String?>(fotoNotaUrl),
      'hutangId': serializer.toJson<String?>(hutangId),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PengeluaranRow copyWith({
    String? id,
    String? outletId,
    Value<String?> shiftId = const Value.absent(),
    String? kategori,
    int? jumlah,
    String? sumber,
    DateTime? waktu,
    Value<String?> keterangan = const Value.absent(),
    Value<String?> fotoNotaUrl = const Value.absent(),
    Value<String?> hutangId = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PengeluaranRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    shiftId: shiftId.present ? shiftId.value : this.shiftId,
    kategori: kategori ?? this.kategori,
    jumlah: jumlah ?? this.jumlah,
    sumber: sumber ?? this.sumber,
    waktu: waktu ?? this.waktu,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    fotoNotaUrl: fotoNotaUrl.present ? fotoNotaUrl.value : this.fotoNotaUrl,
    hutangId: hutangId.present ? hutangId.value : this.hutangId,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PengeluaranRow copyWithCompanion(PengeluaransCompanion data) {
    return PengeluaranRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      shiftId: data.shiftId.present ? data.shiftId.value : this.shiftId,
      kategori: data.kategori.present ? data.kategori.value : this.kategori,
      jumlah: data.jumlah.present ? data.jumlah.value : this.jumlah,
      sumber: data.sumber.present ? data.sumber.value : this.sumber,
      waktu: data.waktu.present ? data.waktu.value : this.waktu,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      fotoNotaUrl: data.fotoNotaUrl.present
          ? data.fotoNotaUrl.value
          : this.fotoNotaUrl,
      hutangId: data.hutangId.present ? data.hutangId.value : this.hutangId,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PengeluaranRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('shiftId: $shiftId, ')
          ..write('kategori: $kategori, ')
          ..write('jumlah: $jumlah, ')
          ..write('sumber: $sumber, ')
          ..write('waktu: $waktu, ')
          ..write('keterangan: $keterangan, ')
          ..write('fotoNotaUrl: $fotoNotaUrl, ')
          ..write('hutangId: $hutangId, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    shiftId,
    kategori,
    jumlah,
    sumber,
    waktu,
    keterangan,
    fotoNotaUrl,
    hutangId,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PengeluaranRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.shiftId == this.shiftId &&
          other.kategori == this.kategori &&
          other.jumlah == this.jumlah &&
          other.sumber == this.sumber &&
          other.waktu == this.waktu &&
          other.keterangan == this.keterangan &&
          other.fotoNotaUrl == this.fotoNotaUrl &&
          other.hutangId == this.hutangId &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PengeluaransCompanion extends UpdateCompanion<PengeluaranRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String?> shiftId;
  final Value<String> kategori;
  final Value<int> jumlah;
  final Value<String> sumber;
  final Value<DateTime> waktu;
  final Value<String?> keterangan;
  final Value<String?> fotoNotaUrl;
  final Value<String?> hutangId;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PengeluaransCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.shiftId = const Value.absent(),
    this.kategori = const Value.absent(),
    this.jumlah = const Value.absent(),
    this.sumber = const Value.absent(),
    this.waktu = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.fotoNotaUrl = const Value.absent(),
    this.hutangId = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PengeluaransCompanion.insert({
    required String id,
    required String outletId,
    this.shiftId = const Value.absent(),
    required String kategori,
    required int jumlah,
    required String sumber,
    required DateTime waktu,
    this.keterangan = const Value.absent(),
    this.fotoNotaUrl = const Value.absent(),
    this.hutangId = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       kategori = Value(kategori),
       jumlah = Value(jumlah),
       sumber = Value(sumber),
       waktu = Value(waktu),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PengeluaranRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? shiftId,
    Expression<String>? kategori,
    Expression<int>? jumlah,
    Expression<String>? sumber,
    Expression<DateTime>? waktu,
    Expression<String>? keterangan,
    Expression<String>? fotoNotaUrl,
    Expression<String>? hutangId,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (shiftId != null) 'shift_id': shiftId,
      if (kategori != null) 'kategori': kategori,
      if (jumlah != null) 'jumlah': jumlah,
      if (sumber != null) 'sumber': sumber,
      if (waktu != null) 'waktu': waktu,
      if (keterangan != null) 'keterangan': keterangan,
      if (fotoNotaUrl != null) 'foto_nota_url': fotoNotaUrl,
      if (hutangId != null) 'hutang_id': hutangId,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PengeluaransCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String?>? shiftId,
    Value<String>? kategori,
    Value<int>? jumlah,
    Value<String>? sumber,
    Value<DateTime>? waktu,
    Value<String?>? keterangan,
    Value<String?>? fotoNotaUrl,
    Value<String?>? hutangId,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PengeluaransCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      shiftId: shiftId ?? this.shiftId,
      kategori: kategori ?? this.kategori,
      jumlah: jumlah ?? this.jumlah,
      sumber: sumber ?? this.sumber,
      waktu: waktu ?? this.waktu,
      keterangan: keterangan ?? this.keterangan,
      fotoNotaUrl: fotoNotaUrl ?? this.fotoNotaUrl,
      hutangId: hutangId ?? this.hutangId,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (shiftId.present) {
      map['shift_id'] = Variable<String>(shiftId.value);
    }
    if (kategori.present) {
      map['kategori'] = Variable<String>(kategori.value);
    }
    if (jumlah.present) {
      map['jumlah'] = Variable<int>(jumlah.value);
    }
    if (sumber.present) {
      map['sumber'] = Variable<String>(sumber.value);
    }
    if (waktu.present) {
      map['waktu'] = Variable<DateTime>(waktu.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (fotoNotaUrl.present) {
      map['foto_nota_url'] = Variable<String>(fotoNotaUrl.value);
    }
    if (hutangId.present) {
      map['hutang_id'] = Variable<String>(hutangId.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PengeluaransCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('shiftId: $shiftId, ')
          ..write('kategori: $kategori, ')
          ..write('jumlah: $jumlah, ')
          ..write('sumber: $sumber, ')
          ..write('waktu: $waktu, ')
          ..write('keterangan: $keterangan, ')
          ..write('fotoNotaUrl: $fotoNotaUrl, ')
          ..write('hutangId: $hutangId, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StokOpnamesTable extends StokOpnames
    with TableInfo<$StokOpnamesTable, StokOpnameRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StokOpnamesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tanggalMeta = const VerificationMeta(
    'tanggal',
  );
  @override
  late final GeneratedColumn<DateTime> tanggal = GeneratedColumn<DateTime>(
    'tanggal',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rakFilterMeta = const VerificationMeta(
    'rakFilter',
  );
  @override
  late final GeneratedColumn<String> rakFilter = GeneratedColumn<String>(
    'rak_filter',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('draft'),
  );
  static const VerificationMeta _catatanMeta = const VerificationMeta(
    'catatan',
  );
  @override
  late final GeneratedColumn<String> catatan = GeneratedColumn<String>(
    'catatan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disetujuiOlehMeta = const VerificationMeta(
    'disetujuiOleh',
  );
  @override
  late final GeneratedColumn<String> disetujuiOleh = GeneratedColumn<String>(
    'disetujui_oleh',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disetujuiPadaMeta = const VerificationMeta(
    'disetujuiPada',
  );
  @override
  late final GeneratedColumn<DateTime> disetujuiPada =
      GeneratedColumn<DateTime>(
        'disetujui_pada',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    tanggal,
    rakFilter,
    status,
    catatan,
    disetujuiOleh,
    disetujuiPada,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stok_opnames';
  @override
  VerificationContext validateIntegrity(
    Insertable<StokOpnameRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('tanggal')) {
      context.handle(
        _tanggalMeta,
        tanggal.isAcceptableOrUnknown(data['tanggal']!, _tanggalMeta),
      );
    } else if (isInserting) {
      context.missing(_tanggalMeta);
    }
    if (data.containsKey('rak_filter')) {
      context.handle(
        _rakFilterMeta,
        rakFilter.isAcceptableOrUnknown(data['rak_filter']!, _rakFilterMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('catatan')) {
      context.handle(
        _catatanMeta,
        catatan.isAcceptableOrUnknown(data['catatan']!, _catatanMeta),
      );
    }
    if (data.containsKey('disetujui_oleh')) {
      context.handle(
        _disetujuiOlehMeta,
        disetujuiOleh.isAcceptableOrUnknown(
          data['disetujui_oleh']!,
          _disetujuiOlehMeta,
        ),
      );
    }
    if (data.containsKey('disetujui_pada')) {
      context.handle(
        _disetujuiPadaMeta,
        disetujuiPada.isAcceptableOrUnknown(
          data['disetujui_pada']!,
          _disetujuiPadaMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StokOpnameRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StokOpnameRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      tanggal: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}tanggal'],
      )!,
      rakFilter: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rak_filter'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      catatan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}catatan'],
      ),
      disetujuiOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}disetujui_oleh'],
      ),
      disetujuiPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}disetujui_pada'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $StokOpnamesTable createAlias(String alias) {
    return $StokOpnamesTable(attachedDatabase, alias);
  }
}

class StokOpnameRow extends DataClass implements Insertable<StokOpnameRow> {
  final String id;
  final String outletId;
  final DateTime tanggal;
  final String? rakFilter;
  final String status;
  final String? catatan;
  final String? disetujuiOleh;
  final DateTime? disetujuiPada;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const StokOpnameRow({
    required this.id,
    required this.outletId,
    required this.tanggal,
    this.rakFilter,
    required this.status,
    this.catatan,
    this.disetujuiOleh,
    this.disetujuiPada,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['tanggal'] = Variable<DateTime>(tanggal);
    if (!nullToAbsent || rakFilter != null) {
      map['rak_filter'] = Variable<String>(rakFilter);
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || catatan != null) {
      map['catatan'] = Variable<String>(catatan);
    }
    if (!nullToAbsent || disetujuiOleh != null) {
      map['disetujui_oleh'] = Variable<String>(disetujuiOleh);
    }
    if (!nullToAbsent || disetujuiPada != null) {
      map['disetujui_pada'] = Variable<DateTime>(disetujuiPada);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  StokOpnamesCompanion toCompanion(bool nullToAbsent) {
    return StokOpnamesCompanion(
      id: Value(id),
      outletId: Value(outletId),
      tanggal: Value(tanggal),
      rakFilter: rakFilter == null && nullToAbsent
          ? const Value.absent()
          : Value(rakFilter),
      status: Value(status),
      catatan: catatan == null && nullToAbsent
          ? const Value.absent()
          : Value(catatan),
      disetujuiOleh: disetujuiOleh == null && nullToAbsent
          ? const Value.absent()
          : Value(disetujuiOleh),
      disetujuiPada: disetujuiPada == null && nullToAbsent
          ? const Value.absent()
          : Value(disetujuiPada),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory StokOpnameRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StokOpnameRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      tanggal: serializer.fromJson<DateTime>(json['tanggal']),
      rakFilter: serializer.fromJson<String?>(json['rakFilter']),
      status: serializer.fromJson<String>(json['status']),
      catatan: serializer.fromJson<String?>(json['catatan']),
      disetujuiOleh: serializer.fromJson<String?>(json['disetujuiOleh']),
      disetujuiPada: serializer.fromJson<DateTime?>(json['disetujuiPada']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'tanggal': serializer.toJson<DateTime>(tanggal),
      'rakFilter': serializer.toJson<String?>(rakFilter),
      'status': serializer.toJson<String>(status),
      'catatan': serializer.toJson<String?>(catatan),
      'disetujuiOleh': serializer.toJson<String?>(disetujuiOleh),
      'disetujuiPada': serializer.toJson<DateTime?>(disetujuiPada),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  StokOpnameRow copyWith({
    String? id,
    String? outletId,
    DateTime? tanggal,
    Value<String?> rakFilter = const Value.absent(),
    String? status,
    Value<String?> catatan = const Value.absent(),
    Value<String?> disetujuiOleh = const Value.absent(),
    Value<DateTime?> disetujuiPada = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => StokOpnameRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    tanggal: tanggal ?? this.tanggal,
    rakFilter: rakFilter.present ? rakFilter.value : this.rakFilter,
    status: status ?? this.status,
    catatan: catatan.present ? catatan.value : this.catatan,
    disetujuiOleh: disetujuiOleh.present
        ? disetujuiOleh.value
        : this.disetujuiOleh,
    disetujuiPada: disetujuiPada.present
        ? disetujuiPada.value
        : this.disetujuiPada,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  StokOpnameRow copyWithCompanion(StokOpnamesCompanion data) {
    return StokOpnameRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      tanggal: data.tanggal.present ? data.tanggal.value : this.tanggal,
      rakFilter: data.rakFilter.present ? data.rakFilter.value : this.rakFilter,
      status: data.status.present ? data.status.value : this.status,
      catatan: data.catatan.present ? data.catatan.value : this.catatan,
      disetujuiOleh: data.disetujuiOleh.present
          ? data.disetujuiOleh.value
          : this.disetujuiOleh,
      disetujuiPada: data.disetujuiPada.present
          ? data.disetujuiPada.value
          : this.disetujuiPada,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StokOpnameRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('tanggal: $tanggal, ')
          ..write('rakFilter: $rakFilter, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('disetujuiOleh: $disetujuiOleh, ')
          ..write('disetujuiPada: $disetujuiPada, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    tanggal,
    rakFilter,
    status,
    catatan,
    disetujuiOleh,
    disetujuiPada,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StokOpnameRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.tanggal == this.tanggal &&
          other.rakFilter == this.rakFilter &&
          other.status == this.status &&
          other.catatan == this.catatan &&
          other.disetujuiOleh == this.disetujuiOleh &&
          other.disetujuiPada == this.disetujuiPada &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class StokOpnamesCompanion extends UpdateCompanion<StokOpnameRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<DateTime> tanggal;
  final Value<String?> rakFilter;
  final Value<String> status;
  final Value<String?> catatan;
  final Value<String?> disetujuiOleh;
  final Value<DateTime?> disetujuiPada;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const StokOpnamesCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.tanggal = const Value.absent(),
    this.rakFilter = const Value.absent(),
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.disetujuiOleh = const Value.absent(),
    this.disetujuiPada = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StokOpnamesCompanion.insert({
    required String id,
    required String outletId,
    required DateTime tanggal,
    this.rakFilter = const Value.absent(),
    this.status = const Value.absent(),
    this.catatan = const Value.absent(),
    this.disetujuiOleh = const Value.absent(),
    this.disetujuiPada = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       tanggal = Value(tanggal),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<StokOpnameRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<DateTime>? tanggal,
    Expression<String>? rakFilter,
    Expression<String>? status,
    Expression<String>? catatan,
    Expression<String>? disetujuiOleh,
    Expression<DateTime>? disetujuiPada,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (tanggal != null) 'tanggal': tanggal,
      if (rakFilter != null) 'rak_filter': rakFilter,
      if (status != null) 'status': status,
      if (catatan != null) 'catatan': catatan,
      if (disetujuiOleh != null) 'disetujui_oleh': disetujuiOleh,
      if (disetujuiPada != null) 'disetujui_pada': disetujuiPada,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StokOpnamesCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<DateTime>? tanggal,
    Value<String?>? rakFilter,
    Value<String>? status,
    Value<String?>? catatan,
    Value<String?>? disetujuiOleh,
    Value<DateTime?>? disetujuiPada,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return StokOpnamesCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      tanggal: tanggal ?? this.tanggal,
      rakFilter: rakFilter ?? this.rakFilter,
      status: status ?? this.status,
      catatan: catatan ?? this.catatan,
      disetujuiOleh: disetujuiOleh ?? this.disetujuiOleh,
      disetujuiPada: disetujuiPada ?? this.disetujuiPada,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (tanggal.present) {
      map['tanggal'] = Variable<DateTime>(tanggal.value);
    }
    if (rakFilter.present) {
      map['rak_filter'] = Variable<String>(rakFilter.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (catatan.present) {
      map['catatan'] = Variable<String>(catatan.value);
    }
    if (disetujuiOleh.present) {
      map['disetujui_oleh'] = Variable<String>(disetujuiOleh.value);
    }
    if (disetujuiPada.present) {
      map['disetujui_pada'] = Variable<DateTime>(disetujuiPada.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StokOpnamesCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('tanggal: $tanggal, ')
          ..write('rakFilter: $rakFilter, ')
          ..write('status: $status, ')
          ..write('catatan: $catatan, ')
          ..write('disetujuiOleh: $disetujuiOleh, ')
          ..write('disetujuiPada: $disetujuiPada, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OpnameItemsTable extends OpnameItems
    with TableInfo<$OpnameItemsTable, OpnameItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OpnameItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opnameIdMeta = const VerificationMeta(
    'opnameId',
  );
  @override
  late final GeneratedColumn<String> opnameId = GeneratedColumn<String>(
    'opname_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES stok_opnames (id)',
    ),
  );
  static const VerificationMeta _produkIdMeta = const VerificationMeta(
    'produkId',
  );
  @override
  late final GeneratedColumn<String> produkId = GeneratedColumn<String>(
    'produk_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES produks (id)',
    ),
  );
  static const VerificationMeta _batchIdMeta = const VerificationMeta(
    'batchId',
  );
  @override
  late final GeneratedColumn<String> batchId = GeneratedColumn<String>(
    'batch_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES batchs (id)',
    ),
  );
  static const VerificationMeta _qtySistemMeta = const VerificationMeta(
    'qtySistem',
  );
  @override
  late final GeneratedColumn<int> qtySistem = GeneratedColumn<int>(
    'qty_sistem',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _qtyFisikMeta = const VerificationMeta(
    'qtyFisik',
  );
  @override
  late final GeneratedColumn<int> qtyFisik = GeneratedColumn<int>(
    'qty_fisik',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _selisihQtyMeta = const VerificationMeta(
    'selisihQty',
  );
  @override
  late final GeneratedColumn<int> selisihQty = GeneratedColumn<int>(
    'selisih_qty',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _hargaBeliSatuanMeta = const VerificationMeta(
    'hargaBeliSatuan',
  );
  @override
  late final GeneratedColumn<int> hargaBeliSatuan = GeneratedColumn<int>(
    'harga_beli_satuan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _keteranganMeta = const VerificationMeta(
    'keterangan',
  );
  @override
  late final GeneratedColumn<String> keterangan = GeneratedColumn<String>(
    'keterangan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    opnameId,
    produkId,
    batchId,
    qtySistem,
    qtyFisik,
    selisihQty,
    hargaBeliSatuan,
    keterangan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'opname_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<OpnameItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('opname_id')) {
      context.handle(
        _opnameIdMeta,
        opnameId.isAcceptableOrUnknown(data['opname_id']!, _opnameIdMeta),
      );
    } else if (isInserting) {
      context.missing(_opnameIdMeta);
    }
    if (data.containsKey('produk_id')) {
      context.handle(
        _produkIdMeta,
        produkId.isAcceptableOrUnknown(data['produk_id']!, _produkIdMeta),
      );
    } else if (isInserting) {
      context.missing(_produkIdMeta);
    }
    if (data.containsKey('batch_id')) {
      context.handle(
        _batchIdMeta,
        batchId.isAcceptableOrUnknown(data['batch_id']!, _batchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_batchIdMeta);
    }
    if (data.containsKey('qty_sistem')) {
      context.handle(
        _qtySistemMeta,
        qtySistem.isAcceptableOrUnknown(data['qty_sistem']!, _qtySistemMeta),
      );
    } else if (isInserting) {
      context.missing(_qtySistemMeta);
    }
    if (data.containsKey('qty_fisik')) {
      context.handle(
        _qtyFisikMeta,
        qtyFisik.isAcceptableOrUnknown(data['qty_fisik']!, _qtyFisikMeta),
      );
    } else if (isInserting) {
      context.missing(_qtyFisikMeta);
    }
    if (data.containsKey('selisih_qty')) {
      context.handle(
        _selisihQtyMeta,
        selisihQty.isAcceptableOrUnknown(data['selisih_qty']!, _selisihQtyMeta),
      );
    } else if (isInserting) {
      context.missing(_selisihQtyMeta);
    }
    if (data.containsKey('harga_beli_satuan')) {
      context.handle(
        _hargaBeliSatuanMeta,
        hargaBeliSatuan.isAcceptableOrUnknown(
          data['harga_beli_satuan']!,
          _hargaBeliSatuanMeta,
        ),
      );
    }
    if (data.containsKey('keterangan')) {
      context.handle(
        _keteranganMeta,
        keterangan.isAcceptableOrUnknown(data['keterangan']!, _keteranganMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OpnameItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OpnameItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      opnameId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}opname_id'],
      )!,
      produkId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}produk_id'],
      )!,
      batchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}batch_id'],
      )!,
      qtySistem: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty_sistem'],
      )!,
      qtyFisik: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}qty_fisik'],
      )!,
      selisihQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}selisih_qty'],
      )!,
      hargaBeliSatuan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}harga_beli_satuan'],
      )!,
      keterangan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}keterangan'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $OpnameItemsTable createAlias(String alias) {
    return $OpnameItemsTable(attachedDatabase, alias);
  }
}

class OpnameItemRow extends DataClass implements Insertable<OpnameItemRow> {
  final String id;
  final String outletId;
  final String opnameId;
  final String produkId;
  final String batchId;
  final int qtySistem;
  final int qtyFisik;
  final int selisihQty;
  final int hargaBeliSatuan;
  final String? keterangan;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const OpnameItemRow({
    required this.id,
    required this.outletId,
    required this.opnameId,
    required this.produkId,
    required this.batchId,
    required this.qtySistem,
    required this.qtyFisik,
    required this.selisihQty,
    required this.hargaBeliSatuan,
    this.keterangan,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['opname_id'] = Variable<String>(opnameId);
    map['produk_id'] = Variable<String>(produkId);
    map['batch_id'] = Variable<String>(batchId);
    map['qty_sistem'] = Variable<int>(qtySistem);
    map['qty_fisik'] = Variable<int>(qtyFisik);
    map['selisih_qty'] = Variable<int>(selisihQty);
    map['harga_beli_satuan'] = Variable<int>(hargaBeliSatuan);
    if (!nullToAbsent || keterangan != null) {
      map['keterangan'] = Variable<String>(keterangan);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  OpnameItemsCompanion toCompanion(bool nullToAbsent) {
    return OpnameItemsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      opnameId: Value(opnameId),
      produkId: Value(produkId),
      batchId: Value(batchId),
      qtySistem: Value(qtySistem),
      qtyFisik: Value(qtyFisik),
      selisihQty: Value(selisihQty),
      hargaBeliSatuan: Value(hargaBeliSatuan),
      keterangan: keterangan == null && nullToAbsent
          ? const Value.absent()
          : Value(keterangan),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory OpnameItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OpnameItemRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      opnameId: serializer.fromJson<String>(json['opnameId']),
      produkId: serializer.fromJson<String>(json['produkId']),
      batchId: serializer.fromJson<String>(json['batchId']),
      qtySistem: serializer.fromJson<int>(json['qtySistem']),
      qtyFisik: serializer.fromJson<int>(json['qtyFisik']),
      selisihQty: serializer.fromJson<int>(json['selisihQty']),
      hargaBeliSatuan: serializer.fromJson<int>(json['hargaBeliSatuan']),
      keterangan: serializer.fromJson<String?>(json['keterangan']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'opnameId': serializer.toJson<String>(opnameId),
      'produkId': serializer.toJson<String>(produkId),
      'batchId': serializer.toJson<String>(batchId),
      'qtySistem': serializer.toJson<int>(qtySistem),
      'qtyFisik': serializer.toJson<int>(qtyFisik),
      'selisihQty': serializer.toJson<int>(selisihQty),
      'hargaBeliSatuan': serializer.toJson<int>(hargaBeliSatuan),
      'keterangan': serializer.toJson<String?>(keterangan),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  OpnameItemRow copyWith({
    String? id,
    String? outletId,
    String? opnameId,
    String? produkId,
    String? batchId,
    int? qtySistem,
    int? qtyFisik,
    int? selisihQty,
    int? hargaBeliSatuan,
    Value<String?> keterangan = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => OpnameItemRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    opnameId: opnameId ?? this.opnameId,
    produkId: produkId ?? this.produkId,
    batchId: batchId ?? this.batchId,
    qtySistem: qtySistem ?? this.qtySistem,
    qtyFisik: qtyFisik ?? this.qtyFisik,
    selisihQty: selisihQty ?? this.selisihQty,
    hargaBeliSatuan: hargaBeliSatuan ?? this.hargaBeliSatuan,
    keterangan: keterangan.present ? keterangan.value : this.keterangan,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  OpnameItemRow copyWithCompanion(OpnameItemsCompanion data) {
    return OpnameItemRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      opnameId: data.opnameId.present ? data.opnameId.value : this.opnameId,
      produkId: data.produkId.present ? data.produkId.value : this.produkId,
      batchId: data.batchId.present ? data.batchId.value : this.batchId,
      qtySistem: data.qtySistem.present ? data.qtySistem.value : this.qtySistem,
      qtyFisik: data.qtyFisik.present ? data.qtyFisik.value : this.qtyFisik,
      selisihQty: data.selisihQty.present
          ? data.selisihQty.value
          : this.selisihQty,
      hargaBeliSatuan: data.hargaBeliSatuan.present
          ? data.hargaBeliSatuan.value
          : this.hargaBeliSatuan,
      keterangan: data.keterangan.present
          ? data.keterangan.value
          : this.keterangan,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OpnameItemRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('opnameId: $opnameId, ')
          ..write('produkId: $produkId, ')
          ..write('batchId: $batchId, ')
          ..write('qtySistem: $qtySistem, ')
          ..write('qtyFisik: $qtyFisik, ')
          ..write('selisihQty: $selisihQty, ')
          ..write('hargaBeliSatuan: $hargaBeliSatuan, ')
          ..write('keterangan: $keterangan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    opnameId,
    produkId,
    batchId,
    qtySistem,
    qtyFisik,
    selisihQty,
    hargaBeliSatuan,
    keterangan,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OpnameItemRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.opnameId == this.opnameId &&
          other.produkId == this.produkId &&
          other.batchId == this.batchId &&
          other.qtySistem == this.qtySistem &&
          other.qtyFisik == this.qtyFisik &&
          other.selisihQty == this.selisihQty &&
          other.hargaBeliSatuan == this.hargaBeliSatuan &&
          other.keterangan == this.keterangan &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class OpnameItemsCompanion extends UpdateCompanion<OpnameItemRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> opnameId;
  final Value<String> produkId;
  final Value<String> batchId;
  final Value<int> qtySistem;
  final Value<int> qtyFisik;
  final Value<int> selisihQty;
  final Value<int> hargaBeliSatuan;
  final Value<String?> keterangan;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const OpnameItemsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.opnameId = const Value.absent(),
    this.produkId = const Value.absent(),
    this.batchId = const Value.absent(),
    this.qtySistem = const Value.absent(),
    this.qtyFisik = const Value.absent(),
    this.selisihQty = const Value.absent(),
    this.hargaBeliSatuan = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OpnameItemsCompanion.insert({
    required String id,
    required String outletId,
    required String opnameId,
    required String produkId,
    required String batchId,
    required int qtySistem,
    required int qtyFisik,
    required int selisihQty,
    this.hargaBeliSatuan = const Value.absent(),
    this.keterangan = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       opnameId = Value(opnameId),
       produkId = Value(produkId),
       batchId = Value(batchId),
       qtySistem = Value(qtySistem),
       qtyFisik = Value(qtyFisik),
       selisihQty = Value(selisihQty),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<OpnameItemRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? opnameId,
    Expression<String>? produkId,
    Expression<String>? batchId,
    Expression<int>? qtySistem,
    Expression<int>? qtyFisik,
    Expression<int>? selisihQty,
    Expression<int>? hargaBeliSatuan,
    Expression<String>? keterangan,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (opnameId != null) 'opname_id': opnameId,
      if (produkId != null) 'produk_id': produkId,
      if (batchId != null) 'batch_id': batchId,
      if (qtySistem != null) 'qty_sistem': qtySistem,
      if (qtyFisik != null) 'qty_fisik': qtyFisik,
      if (selisihQty != null) 'selisih_qty': selisihQty,
      if (hargaBeliSatuan != null) 'harga_beli_satuan': hargaBeliSatuan,
      if (keterangan != null) 'keterangan': keterangan,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OpnameItemsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? opnameId,
    Value<String>? produkId,
    Value<String>? batchId,
    Value<int>? qtySistem,
    Value<int>? qtyFisik,
    Value<int>? selisihQty,
    Value<int>? hargaBeliSatuan,
    Value<String?>? keterangan,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return OpnameItemsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      opnameId: opnameId ?? this.opnameId,
      produkId: produkId ?? this.produkId,
      batchId: batchId ?? this.batchId,
      qtySistem: qtySistem ?? this.qtySistem,
      qtyFisik: qtyFisik ?? this.qtyFisik,
      selisihQty: selisihQty ?? this.selisihQty,
      hargaBeliSatuan: hargaBeliSatuan ?? this.hargaBeliSatuan,
      keterangan: keterangan ?? this.keterangan,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (opnameId.present) {
      map['opname_id'] = Variable<String>(opnameId.value);
    }
    if (produkId.present) {
      map['produk_id'] = Variable<String>(produkId.value);
    }
    if (batchId.present) {
      map['batch_id'] = Variable<String>(batchId.value);
    }
    if (qtySistem.present) {
      map['qty_sistem'] = Variable<int>(qtySistem.value);
    }
    if (qtyFisik.present) {
      map['qty_fisik'] = Variable<int>(qtyFisik.value);
    }
    if (selisihQty.present) {
      map['selisih_qty'] = Variable<int>(selisihQty.value);
    }
    if (hargaBeliSatuan.present) {
      map['harga_beli_satuan'] = Variable<int>(hargaBeliSatuan.value);
    }
    if (keterangan.present) {
      map['keterangan'] = Variable<String>(keterangan.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OpnameItemsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('opnameId: $opnameId, ')
          ..write('produkId: $produkId, ')
          ..write('batchId: $batchId, ')
          ..write('qtySistem: $qtySistem, ')
          ..write('qtyFisik: $qtyFisik, ')
          ..write('selisihQty: $selisihQty, ')
          ..write('hargaBeliSatuan: $hargaBeliSatuan, ')
          ..write('keterangan: $keterangan, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PersetujuansTable extends Persetujuans
    with TableInfo<$PersetujuansTable, PersetujuanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PersetujuansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _jenisMeta = const VerificationMeta('jenis');
  @override
  late final GeneratedColumn<String> jenis = GeneratedColumn<String>(
    'jenis',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tabelTargetMeta = const VerificationMeta(
    'tabelTarget',
  );
  @override
  late final GeneratedColumn<String> tabelTarget = GeneratedColumn<String>(
    'tabel_target',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataJsonMeta = const VerificationMeta(
    'dataJson',
  );
  @override
  late final GeneratedColumn<String> dataJson = GeneratedColumn<String>(
    'data_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _alasanMeta = const VerificationMeta('alasan');
  @override
  late final GeneratedColumn<String> alasan = GeneratedColumn<String>(
    'alasan',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dimintaOlehMeta = const VerificationMeta(
    'dimintaOleh',
  );
  @override
  late final GeneratedColumn<String> dimintaOleh = GeneratedColumn<String>(
    'diminta_oleh',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diputusOlehMeta = const VerificationMeta(
    'diputusOleh',
  );
  @override
  late final GeneratedColumn<String> diputusOleh = GeneratedColumn<String>(
    'diputus_oleh',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _diputusPadaMeta = const VerificationMeta(
    'diputusPada',
  );
  @override
  late final GeneratedColumn<DateTime> diputusPada = GeneratedColumn<DateTime>(
    'diputus_pada',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _metodeMeta = const VerificationMeta('metode');
  @override
  late final GeneratedColumn<String> metode = GeneratedColumn<String>(
    'metode',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    jenis,
    tabelTarget,
    refId,
    dataJson,
    alasan,
    dimintaOleh,
    status,
    diputusOleh,
    diputusPada,
    metode,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'persetujuans';
  @override
  VerificationContext validateIntegrity(
    Insertable<PersetujuanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('jenis')) {
      context.handle(
        _jenisMeta,
        jenis.isAcceptableOrUnknown(data['jenis']!, _jenisMeta),
      );
    } else if (isInserting) {
      context.missing(_jenisMeta);
    }
    if (data.containsKey('tabel_target')) {
      context.handle(
        _tabelTargetMeta,
        tabelTarget.isAcceptableOrUnknown(
          data['tabel_target']!,
          _tabelTargetMeta,
        ),
      );
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refIdMeta);
    }
    if (data.containsKey('data_json')) {
      context.handle(
        _dataJsonMeta,
        dataJson.isAcceptableOrUnknown(data['data_json']!, _dataJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_dataJsonMeta);
    }
    if (data.containsKey('alasan')) {
      context.handle(
        _alasanMeta,
        alasan.isAcceptableOrUnknown(data['alasan']!, _alasanMeta),
      );
    }
    if (data.containsKey('diminta_oleh')) {
      context.handle(
        _dimintaOlehMeta,
        dimintaOleh.isAcceptableOrUnknown(
          data['diminta_oleh']!,
          _dimintaOlehMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dimintaOlehMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('diputus_oleh')) {
      context.handle(
        _diputusOlehMeta,
        diputusOleh.isAcceptableOrUnknown(
          data['diputus_oleh']!,
          _diputusOlehMeta,
        ),
      );
    }
    if (data.containsKey('diputus_pada')) {
      context.handle(
        _diputusPadaMeta,
        diputusPada.isAcceptableOrUnknown(
          data['diputus_pada']!,
          _diputusPadaMeta,
        ),
      );
    }
    if (data.containsKey('metode')) {
      context.handle(
        _metodeMeta,
        metode.isAcceptableOrUnknown(data['metode']!, _metodeMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PersetujuanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PersetujuanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      jenis: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}jenis'],
      )!,
      tabelTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tabel_target'],
      ),
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      dataJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_json'],
      )!,
      alasan: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}alasan'],
      ),
      dimintaOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diminta_oleh'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      diputusOleh: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}diputus_oleh'],
      ),
      diputusPada: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}diputus_pada'],
      ),
      metode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}metode'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $PersetujuansTable createAlias(String alias) {
    return $PersetujuansTable(attachedDatabase, alias);
  }
}

class PersetujuanRow extends DataClass implements Insertable<PersetujuanRow> {
  final String id;
  final String outletId;
  final String jenis;
  final String? tabelTarget;
  final String refId;
  final String dataJson;
  final String? alasan;
  final String dimintaOleh;
  final String status;
  final String? diputusOleh;
  final DateTime? diputusPada;
  final String? metode;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const PersetujuanRow({
    required this.id,
    required this.outletId,
    required this.jenis,
    this.tabelTarget,
    required this.refId,
    required this.dataJson,
    this.alasan,
    required this.dimintaOleh,
    required this.status,
    this.diputusOleh,
    this.diputusPada,
    this.metode,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['jenis'] = Variable<String>(jenis);
    if (!nullToAbsent || tabelTarget != null) {
      map['tabel_target'] = Variable<String>(tabelTarget);
    }
    map['ref_id'] = Variable<String>(refId);
    map['data_json'] = Variable<String>(dataJson);
    if (!nullToAbsent || alasan != null) {
      map['alasan'] = Variable<String>(alasan);
    }
    map['diminta_oleh'] = Variable<String>(dimintaOleh);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || diputusOleh != null) {
      map['diputus_oleh'] = Variable<String>(diputusOleh);
    }
    if (!nullToAbsent || diputusPada != null) {
      map['diputus_pada'] = Variable<DateTime>(diputusPada);
    }
    if (!nullToAbsent || metode != null) {
      map['metode'] = Variable<String>(metode);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  PersetujuansCompanion toCompanion(bool nullToAbsent) {
    return PersetujuansCompanion(
      id: Value(id),
      outletId: Value(outletId),
      jenis: Value(jenis),
      tabelTarget: tabelTarget == null && nullToAbsent
          ? const Value.absent()
          : Value(tabelTarget),
      refId: Value(refId),
      dataJson: Value(dataJson),
      alasan: alasan == null && nullToAbsent
          ? const Value.absent()
          : Value(alasan),
      dimintaOleh: Value(dimintaOleh),
      status: Value(status),
      diputusOleh: diputusOleh == null && nullToAbsent
          ? const Value.absent()
          : Value(diputusOleh),
      diputusPada: diputusPada == null && nullToAbsent
          ? const Value.absent()
          : Value(diputusPada),
      metode: metode == null && nullToAbsent
          ? const Value.absent()
          : Value(metode),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory PersetujuanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PersetujuanRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      jenis: serializer.fromJson<String>(json['jenis']),
      tabelTarget: serializer.fromJson<String?>(json['tabelTarget']),
      refId: serializer.fromJson<String>(json['refId']),
      dataJson: serializer.fromJson<String>(json['dataJson']),
      alasan: serializer.fromJson<String?>(json['alasan']),
      dimintaOleh: serializer.fromJson<String>(json['dimintaOleh']),
      status: serializer.fromJson<String>(json['status']),
      diputusOleh: serializer.fromJson<String?>(json['diputusOleh']),
      diputusPada: serializer.fromJson<DateTime?>(json['diputusPada']),
      metode: serializer.fromJson<String?>(json['metode']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'jenis': serializer.toJson<String>(jenis),
      'tabelTarget': serializer.toJson<String?>(tabelTarget),
      'refId': serializer.toJson<String>(refId),
      'dataJson': serializer.toJson<String>(dataJson),
      'alasan': serializer.toJson<String?>(alasan),
      'dimintaOleh': serializer.toJson<String>(dimintaOleh),
      'status': serializer.toJson<String>(status),
      'diputusOleh': serializer.toJson<String?>(diputusOleh),
      'diputusPada': serializer.toJson<DateTime?>(diputusPada),
      'metode': serializer.toJson<String?>(metode),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  PersetujuanRow copyWith({
    String? id,
    String? outletId,
    String? jenis,
    Value<String?> tabelTarget = const Value.absent(),
    String? refId,
    String? dataJson,
    Value<String?> alasan = const Value.absent(),
    String? dimintaOleh,
    String? status,
    Value<String?> diputusOleh = const Value.absent(),
    Value<DateTime?> diputusPada = const Value.absent(),
    Value<String?> metode = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => PersetujuanRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    jenis: jenis ?? this.jenis,
    tabelTarget: tabelTarget.present ? tabelTarget.value : this.tabelTarget,
    refId: refId ?? this.refId,
    dataJson: dataJson ?? this.dataJson,
    alasan: alasan.present ? alasan.value : this.alasan,
    dimintaOleh: dimintaOleh ?? this.dimintaOleh,
    status: status ?? this.status,
    diputusOleh: diputusOleh.present ? diputusOleh.value : this.diputusOleh,
    diputusPada: diputusPada.present ? diputusPada.value : this.diputusPada,
    metode: metode.present ? metode.value : this.metode,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  PersetujuanRow copyWithCompanion(PersetujuansCompanion data) {
    return PersetujuanRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      jenis: data.jenis.present ? data.jenis.value : this.jenis,
      tabelTarget: data.tabelTarget.present
          ? data.tabelTarget.value
          : this.tabelTarget,
      refId: data.refId.present ? data.refId.value : this.refId,
      dataJson: data.dataJson.present ? data.dataJson.value : this.dataJson,
      alasan: data.alasan.present ? data.alasan.value : this.alasan,
      dimintaOleh: data.dimintaOleh.present
          ? data.dimintaOleh.value
          : this.dimintaOleh,
      status: data.status.present ? data.status.value : this.status,
      diputusOleh: data.diputusOleh.present
          ? data.diputusOleh.value
          : this.diputusOleh,
      diputusPada: data.diputusPada.present
          ? data.diputusPada.value
          : this.diputusPada,
      metode: data.metode.present ? data.metode.value : this.metode,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PersetujuanRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('jenis: $jenis, ')
          ..write('tabelTarget: $tabelTarget, ')
          ..write('refId: $refId, ')
          ..write('dataJson: $dataJson, ')
          ..write('alasan: $alasan, ')
          ..write('dimintaOleh: $dimintaOleh, ')
          ..write('status: $status, ')
          ..write('diputusOleh: $diputusOleh, ')
          ..write('diputusPada: $diputusPada, ')
          ..write('metode: $metode, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    jenis,
    tabelTarget,
    refId,
    dataJson,
    alasan,
    dimintaOleh,
    status,
    diputusOleh,
    diputusPada,
    metode,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PersetujuanRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.jenis == this.jenis &&
          other.tabelTarget == this.tabelTarget &&
          other.refId == this.refId &&
          other.dataJson == this.dataJson &&
          other.alasan == this.alasan &&
          other.dimintaOleh == this.dimintaOleh &&
          other.status == this.status &&
          other.diputusOleh == this.diputusOleh &&
          other.diputusPada == this.diputusPada &&
          other.metode == this.metode &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class PersetujuansCompanion extends UpdateCompanion<PersetujuanRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> jenis;
  final Value<String?> tabelTarget;
  final Value<String> refId;
  final Value<String> dataJson;
  final Value<String?> alasan;
  final Value<String> dimintaOleh;
  final Value<String> status;
  final Value<String?> diputusOleh;
  final Value<DateTime?> diputusPada;
  final Value<String?> metode;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const PersetujuansCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.jenis = const Value.absent(),
    this.tabelTarget = const Value.absent(),
    this.refId = const Value.absent(),
    this.dataJson = const Value.absent(),
    this.alasan = const Value.absent(),
    this.dimintaOleh = const Value.absent(),
    this.status = const Value.absent(),
    this.diputusOleh = const Value.absent(),
    this.diputusPada = const Value.absent(),
    this.metode = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PersetujuansCompanion.insert({
    required String id,
    required String outletId,
    required String jenis,
    this.tabelTarget = const Value.absent(),
    required String refId,
    required String dataJson,
    this.alasan = const Value.absent(),
    required String dimintaOleh,
    required String status,
    this.diputusOleh = const Value.absent(),
    this.diputusPada = const Value.absent(),
    this.metode = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       jenis = Value(jenis),
       refId = Value(refId),
       dataJson = Value(dataJson),
       dimintaOleh = Value(dimintaOleh),
       status = Value(status),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PersetujuanRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? jenis,
    Expression<String>? tabelTarget,
    Expression<String>? refId,
    Expression<String>? dataJson,
    Expression<String>? alasan,
    Expression<String>? dimintaOleh,
    Expression<String>? status,
    Expression<String>? diputusOleh,
    Expression<DateTime>? diputusPada,
    Expression<String>? metode,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (jenis != null) 'jenis': jenis,
      if (tabelTarget != null) 'tabel_target': tabelTarget,
      if (refId != null) 'ref_id': refId,
      if (dataJson != null) 'data_json': dataJson,
      if (alasan != null) 'alasan': alasan,
      if (dimintaOleh != null) 'diminta_oleh': dimintaOleh,
      if (status != null) 'status': status,
      if (diputusOleh != null) 'diputus_oleh': diputusOleh,
      if (diputusPada != null) 'diputus_pada': diputusPada,
      if (metode != null) 'metode': metode,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PersetujuansCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? jenis,
    Value<String?>? tabelTarget,
    Value<String>? refId,
    Value<String>? dataJson,
    Value<String?>? alasan,
    Value<String>? dimintaOleh,
    Value<String>? status,
    Value<String?>? diputusOleh,
    Value<DateTime?>? diputusPada,
    Value<String?>? metode,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return PersetujuansCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      jenis: jenis ?? this.jenis,
      tabelTarget: tabelTarget ?? this.tabelTarget,
      refId: refId ?? this.refId,
      dataJson: dataJson ?? this.dataJson,
      alasan: alasan ?? this.alasan,
      dimintaOleh: dimintaOleh ?? this.dimintaOleh,
      status: status ?? this.status,
      diputusOleh: diputusOleh ?? this.diputusOleh,
      diputusPada: diputusPada ?? this.diputusPada,
      metode: metode ?? this.metode,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (jenis.present) {
      map['jenis'] = Variable<String>(jenis.value);
    }
    if (tabelTarget.present) {
      map['tabel_target'] = Variable<String>(tabelTarget.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (dataJson.present) {
      map['data_json'] = Variable<String>(dataJson.value);
    }
    if (alasan.present) {
      map['alasan'] = Variable<String>(alasan.value);
    }
    if (dimintaOleh.present) {
      map['diminta_oleh'] = Variable<String>(dimintaOleh.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (diputusOleh.present) {
      map['diputus_oleh'] = Variable<String>(diputusOleh.value);
    }
    if (diputusPada.present) {
      map['diputus_pada'] = Variable<DateTime>(diputusPada.value);
    }
    if (metode.present) {
      map['metode'] = Variable<String>(metode.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PersetujuansCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('jenis: $jenis, ')
          ..write('tabelTarget: $tabelTarget, ')
          ..write('refId: $refId, ')
          ..write('dataJson: $dataJson, ')
          ..write('alasan: $alasan, ')
          ..write('dimintaOleh: $dimintaOleh, ')
          ..write('status: $status, ')
          ..write('diputusOleh: $diputusOleh, ')
          ..write('diputusPada: $diputusPada, ')
          ..write('metode: $metode, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LogAktivitassTable extends LogAktivitass
    with TableInfo<$LogAktivitassTable, LogAktivitasRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LogAktivitassTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _penggunaIdMeta = const VerificationMeta(
    'penggunaId',
  );
  @override
  late final GeneratedColumn<String> penggunaId = GeneratedColumn<String>(
    'pengguna_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _aksiMeta = const VerificationMeta('aksi');
  @override
  late final GeneratedColumn<String> aksi = GeneratedColumn<String>(
    'aksi',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tabelMeta = const VerificationMeta('tabel');
  @override
  late final GeneratedColumn<String> tabel = GeneratedColumn<String>(
    'tabel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sebelumJsonMeta = const VerificationMeta(
    'sebelumJson',
  );
  @override
  late final GeneratedColumn<String> sebelumJson = GeneratedColumn<String>(
    'sebelum_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sesudahJsonMeta = const VerificationMeta(
    'sesudahJson',
  );
  @override
  late final GeneratedColumn<String> sesudahJson = GeneratedColumn<String>(
    'sesudah_json',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    penggunaId,
    aksi,
    tabel,
    refId,
    sebelumJson,
    sesudahJson,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'log_aktivitass';
  @override
  VerificationContext validateIntegrity(
    Insertable<LogAktivitasRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('pengguna_id')) {
      context.handle(
        _penggunaIdMeta,
        penggunaId.isAcceptableOrUnknown(data['pengguna_id']!, _penggunaIdMeta),
      );
    } else if (isInserting) {
      context.missing(_penggunaIdMeta);
    }
    if (data.containsKey('aksi')) {
      context.handle(
        _aksiMeta,
        aksi.isAcceptableOrUnknown(data['aksi']!, _aksiMeta),
      );
    } else if (isInserting) {
      context.missing(_aksiMeta);
    }
    if (data.containsKey('tabel')) {
      context.handle(
        _tabelMeta,
        tabel.isAcceptableOrUnknown(data['tabel']!, _tabelMeta),
      );
    } else if (isInserting) {
      context.missing(_tabelMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refIdMeta);
    }
    if (data.containsKey('sebelum_json')) {
      context.handle(
        _sebelumJsonMeta,
        sebelumJson.isAcceptableOrUnknown(
          data['sebelum_json']!,
          _sebelumJsonMeta,
        ),
      );
    }
    if (data.containsKey('sesudah_json')) {
      context.handle(
        _sesudahJsonMeta,
        sesudahJson.isAcceptableOrUnknown(
          data['sesudah_json']!,
          _sesudahJsonMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LogAktivitasRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LogAktivitasRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      penggunaId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pengguna_id'],
      )!,
      aksi: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}aksi'],
      )!,
      tabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tabel'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      sebelumJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sebelum_json'],
      ),
      sesudahJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sesudah_json'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
    );
  }

  @override
  $LogAktivitassTable createAlias(String alias) {
    return $LogAktivitassTable(attachedDatabase, alias);
  }
}

class LogAktivitasRow extends DataClass implements Insertable<LogAktivitasRow> {
  final String id;
  final String outletId;
  final String penggunaId;
  final String aksi;
  final String tabel;
  final String refId;
  final String? sebelumJson;
  final String? sesudahJson;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? deletedAt;
  const LogAktivitasRow({
    required this.id,
    required this.outletId,
    required this.penggunaId,
    required this.aksi,
    required this.tabel,
    required this.refId,
    this.sebelumJson,
    this.sesudahJson,
    this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['pengguna_id'] = Variable<String>(penggunaId);
    map['aksi'] = Variable<String>(aksi);
    map['tabel'] = Variable<String>(tabel);
    map['ref_id'] = Variable<String>(refId);
    if (!nullToAbsent || sebelumJson != null) {
      map['sebelum_json'] = Variable<String>(sebelumJson);
    }
    if (!nullToAbsent || sesudahJson != null) {
      map['sesudah_json'] = Variable<String>(sesudahJson);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    return map;
  }

  LogAktivitassCompanion toCompanion(bool nullToAbsent) {
    return LogAktivitassCompanion(
      id: Value(id),
      outletId: Value(outletId),
      penggunaId: Value(penggunaId),
      aksi: Value(aksi),
      tabel: Value(tabel),
      refId: Value(refId),
      sebelumJson: sebelumJson == null && nullToAbsent
          ? const Value.absent()
          : Value(sebelumJson),
      sesudahJson: sesudahJson == null && nullToAbsent
          ? const Value.absent()
          : Value(sesudahJson),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
    );
  }

  factory LogAktivitasRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LogAktivitasRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      penggunaId: serializer.fromJson<String>(json['penggunaId']),
      aksi: serializer.fromJson<String>(json['aksi']),
      tabel: serializer.fromJson<String>(json['tabel']),
      refId: serializer.fromJson<String>(json['refId']),
      sebelumJson: serializer.fromJson<String?>(json['sebelumJson']),
      sesudahJson: serializer.fromJson<String?>(json['sesudahJson']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'penggunaId': serializer.toJson<String>(penggunaId),
      'aksi': serializer.toJson<String>(aksi),
      'tabel': serializer.toJson<String>(tabel),
      'refId': serializer.toJson<String>(refId),
      'sebelumJson': serializer.toJson<String?>(sebelumJson),
      'sesudahJson': serializer.toJson<String?>(sesudahJson),
      'createdBy': serializer.toJson<String?>(createdBy),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
    };
  }

  LogAktivitasRow copyWith({
    String? id,
    String? outletId,
    String? penggunaId,
    String? aksi,
    String? tabel,
    String? refId,
    Value<String?> sebelumJson = const Value.absent(),
    Value<String?> sesudahJson = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
  }) => LogAktivitasRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    penggunaId: penggunaId ?? this.penggunaId,
    aksi: aksi ?? this.aksi,
    tabel: tabel ?? this.tabel,
    refId: refId ?? this.refId,
    sebelumJson: sebelumJson.present ? sebelumJson.value : this.sebelumJson,
    sesudahJson: sesudahJson.present ? sesudahJson.value : this.sesudahJson,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
  );
  LogAktivitasRow copyWithCompanion(LogAktivitassCompanion data) {
    return LogAktivitasRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      penggunaId: data.penggunaId.present
          ? data.penggunaId.value
          : this.penggunaId,
      aksi: data.aksi.present ? data.aksi.value : this.aksi,
      tabel: data.tabel.present ? data.tabel.value : this.tabel,
      refId: data.refId.present ? data.refId.value : this.refId,
      sebelumJson: data.sebelumJson.present
          ? data.sebelumJson.value
          : this.sebelumJson,
      sesudahJson: data.sesudahJson.present
          ? data.sesudahJson.value
          : this.sesudahJson,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LogAktivitasRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penggunaId: $penggunaId, ')
          ..write('aksi: $aksi, ')
          ..write('tabel: $tabel, ')
          ..write('refId: $refId, ')
          ..write('sebelumJson: $sebelumJson, ')
          ..write('sesudahJson: $sesudahJson, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    penggunaId,
    aksi,
    tabel,
    refId,
    sebelumJson,
    sesudahJson,
    createdBy,
    createdAt,
    updatedAt,
    deletedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LogAktivitasRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.penggunaId == this.penggunaId &&
          other.aksi == this.aksi &&
          other.tabel == this.tabel &&
          other.refId == this.refId &&
          other.sebelumJson == this.sebelumJson &&
          other.sesudahJson == this.sesudahJson &&
          other.createdBy == this.createdBy &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt);
}

class LogAktivitassCompanion extends UpdateCompanion<LogAktivitasRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> penggunaId;
  final Value<String> aksi;
  final Value<String> tabel;
  final Value<String> refId;
  final Value<String?> sebelumJson;
  final Value<String?> sesudahJson;
  final Value<String?> createdBy;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> rowid;
  const LogAktivitassCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.penggunaId = const Value.absent(),
    this.aksi = const Value.absent(),
    this.tabel = const Value.absent(),
    this.refId = const Value.absent(),
    this.sebelumJson = const Value.absent(),
    this.sesudahJson = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LogAktivitassCompanion.insert({
    required String id,
    required String outletId,
    required String penggunaId,
    required String aksi,
    required String tabel,
    required String refId,
    this.sebelumJson = const Value.absent(),
    this.sesudahJson = const Value.absent(),
    this.createdBy = const Value.absent(),
    required DateTime createdAt,
    required DateTime updatedAt,
    this.deletedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       penggunaId = Value(penggunaId),
       aksi = Value(aksi),
       tabel = Value(tabel),
       refId = Value(refId),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<LogAktivitasRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? penggunaId,
    Expression<String>? aksi,
    Expression<String>? tabel,
    Expression<String>? refId,
    Expression<String>? sebelumJson,
    Expression<String>? sesudahJson,
    Expression<String>? createdBy,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (penggunaId != null) 'pengguna_id': penggunaId,
      if (aksi != null) 'aksi': aksi,
      if (tabel != null) 'tabel': tabel,
      if (refId != null) 'ref_id': refId,
      if (sebelumJson != null) 'sebelum_json': sebelumJson,
      if (sesudahJson != null) 'sesudah_json': sesudahJson,
      if (createdBy != null) 'created_by': createdBy,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LogAktivitassCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? penggunaId,
    Value<String>? aksi,
    Value<String>? tabel,
    Value<String>? refId,
    Value<String?>? sebelumJson,
    Value<String?>? sesudahJson,
    Value<String?>? createdBy,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? rowid,
  }) {
    return LogAktivitassCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      penggunaId: penggunaId ?? this.penggunaId,
      aksi: aksi ?? this.aksi,
      tabel: tabel ?? this.tabel,
      refId: refId ?? this.refId,
      sebelumJson: sebelumJson ?? this.sebelumJson,
      sesudahJson: sesudahJson ?? this.sesudahJson,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (penggunaId.present) {
      map['pengguna_id'] = Variable<String>(penggunaId.value);
    }
    if (aksi.present) {
      map['aksi'] = Variable<String>(aksi.value);
    }
    if (tabel.present) {
      map['tabel'] = Variable<String>(tabel.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (sebelumJson.present) {
      map['sebelum_json'] = Variable<String>(sebelumJson.value);
    }
    if (sesudahJson.present) {
      map['sesudah_json'] = Variable<String>(sesudahJson.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LogAktivitassCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('penggunaId: $penggunaId, ')
          ..write('aksi: $aksi, ')
          ..write('tabel: $tabel, ')
          ..write('refId: $refId, ')
          ..write('sebelumJson: $sebelumJson, ')
          ..write('sesudahJson: $sesudahJson, ')
          ..write('createdBy: $createdBy, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $OutboxsTable extends Outboxs with TableInfo<$OutboxsTable, OutboxRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $OutboxsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _outletIdMeta = const VerificationMeta(
    'outletId',
  );
  @override
  late final GeneratedColumn<String> outletId = GeneratedColumn<String>(
    'outlet_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tabelMeta = const VerificationMeta('tabel');
  @override
  late final GeneratedColumn<String> tabel = GeneratedColumn<String>(
    'tabel',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordIdMeta = const VerificationMeta(
    'recordId',
  );
  @override
  late final GeneratedColumn<String> recordId = GeneratedColumn<String>(
    'record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _opMeta = const VerificationMeta('op');
  @override
  late final GeneratedColumn<String> op = GeneratedColumn<String>(
    'op',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadJsonMeta = const VerificationMeta(
    'payloadJson',
  );
  @override
  late final GeneratedColumn<String> payloadJson = GeneratedColumn<String>(
    'payload_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _percobaanMeta = const VerificationMeta(
    'percobaan',
  );
  @override
  late final GeneratedColumn<int> percobaan = GeneratedColumn<int>(
    'percobaan',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('menunggu'),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    outletId,
    tabel,
    recordId,
    op,
    payloadJson,
    percobaan,
    status,
    lastError,
    createdAt,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outboxs';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('outlet_id')) {
      context.handle(
        _outletIdMeta,
        outletId.isAcceptableOrUnknown(data['outlet_id']!, _outletIdMeta),
      );
    } else if (isInserting) {
      context.missing(_outletIdMeta);
    }
    if (data.containsKey('tabel')) {
      context.handle(
        _tabelMeta,
        tabel.isAcceptableOrUnknown(data['tabel']!, _tabelMeta),
      );
    } else if (isInserting) {
      context.missing(_tabelMeta);
    }
    if (data.containsKey('record_id')) {
      context.handle(
        _recordIdMeta,
        recordId.isAcceptableOrUnknown(data['record_id']!, _recordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_recordIdMeta);
    }
    if (data.containsKey('op')) {
      context.handle(_opMeta, op.isAcceptableOrUnknown(data['op']!, _opMeta));
    } else if (isInserting) {
      context.missing(_opMeta);
    }
    if (data.containsKey('payload_json')) {
      context.handle(
        _payloadJsonMeta,
        payloadJson.isAcceptableOrUnknown(
          data['payload_json']!,
          _payloadJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_payloadJsonMeta);
    }
    if (data.containsKey('percobaan')) {
      context.handle(
        _percobaanMeta,
        percobaan.isAcceptableOrUnknown(data['percobaan']!, _percobaanMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  OutboxRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      outletId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}outlet_id'],
      )!,
      tabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tabel'],
      )!,
      recordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}record_id'],
      )!,
      op: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}op'],
      )!,
      payloadJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload_json'],
      )!,
      percobaan: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}percobaan'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $OutboxsTable createAlias(String alias) {
    return $OutboxsTable(attachedDatabase, alias);
  }
}

class OutboxRow extends DataClass implements Insertable<OutboxRow> {
  final String id;
  final String outletId;
  final String tabel;
  final String recordId;
  final String op;
  final String payloadJson;
  final int percobaan;
  final String status;
  final String? lastError;
  final DateTime createdAt;
  final DateTime? syncedAt;
  const OutboxRow({
    required this.id,
    required this.outletId,
    required this.tabel,
    required this.recordId,
    required this.op,
    required this.payloadJson,
    required this.percobaan,
    required this.status,
    this.lastError,
    required this.createdAt,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['outlet_id'] = Variable<String>(outletId);
    map['tabel'] = Variable<String>(tabel);
    map['record_id'] = Variable<String>(recordId);
    map['op'] = Variable<String>(op);
    map['payload_json'] = Variable<String>(payloadJson);
    map['percobaan'] = Variable<int>(percobaan);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  OutboxsCompanion toCompanion(bool nullToAbsent) {
    return OutboxsCompanion(
      id: Value(id),
      outletId: Value(outletId),
      tabel: Value(tabel),
      recordId: Value(recordId),
      op: Value(op),
      payloadJson: Value(payloadJson),
      percobaan: Value(percobaan),
      status: Value(status),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      createdAt: Value(createdAt),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory OutboxRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxRow(
      id: serializer.fromJson<String>(json['id']),
      outletId: serializer.fromJson<String>(json['outletId']),
      tabel: serializer.fromJson<String>(json['tabel']),
      recordId: serializer.fromJson<String>(json['recordId']),
      op: serializer.fromJson<String>(json['op']),
      payloadJson: serializer.fromJson<String>(json['payloadJson']),
      percobaan: serializer.fromJson<int>(json['percobaan']),
      status: serializer.fromJson<String>(json['status']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'outletId': serializer.toJson<String>(outletId),
      'tabel': serializer.toJson<String>(tabel),
      'recordId': serializer.toJson<String>(recordId),
      'op': serializer.toJson<String>(op),
      'payloadJson': serializer.toJson<String>(payloadJson),
      'percobaan': serializer.toJson<int>(percobaan),
      'status': serializer.toJson<String>(status),
      'lastError': serializer.toJson<String?>(lastError),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  OutboxRow copyWith({
    String? id,
    String? outletId,
    String? tabel,
    String? recordId,
    String? op,
    String? payloadJson,
    int? percobaan,
    String? status,
    Value<String?> lastError = const Value.absent(),
    DateTime? createdAt,
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => OutboxRow(
    id: id ?? this.id,
    outletId: outletId ?? this.outletId,
    tabel: tabel ?? this.tabel,
    recordId: recordId ?? this.recordId,
    op: op ?? this.op,
    payloadJson: payloadJson ?? this.payloadJson,
    percobaan: percobaan ?? this.percobaan,
    status: status ?? this.status,
    lastError: lastError.present ? lastError.value : this.lastError,
    createdAt: createdAt ?? this.createdAt,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  OutboxRow copyWithCompanion(OutboxsCompanion data) {
    return OutboxRow(
      id: data.id.present ? data.id.value : this.id,
      outletId: data.outletId.present ? data.outletId.value : this.outletId,
      tabel: data.tabel.present ? data.tabel.value : this.tabel,
      recordId: data.recordId.present ? data.recordId.value : this.recordId,
      op: data.op.present ? data.op.value : this.op,
      payloadJson: data.payloadJson.present
          ? data.payloadJson.value
          : this.payloadJson,
      percobaan: data.percobaan.present ? data.percobaan.value : this.percobaan,
      status: data.status.present ? data.status.value : this.status,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxRow(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('tabel: $tabel, ')
          ..write('recordId: $recordId, ')
          ..write('op: $op, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('percobaan: $percobaan, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    outletId,
    tabel,
    recordId,
    op,
    payloadJson,
    percobaan,
    status,
    lastError,
    createdAt,
    syncedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxRow &&
          other.id == this.id &&
          other.outletId == this.outletId &&
          other.tabel == this.tabel &&
          other.recordId == this.recordId &&
          other.op == this.op &&
          other.payloadJson == this.payloadJson &&
          other.percobaan == this.percobaan &&
          other.status == this.status &&
          other.lastError == this.lastError &&
          other.createdAt == this.createdAt &&
          other.syncedAt == this.syncedAt);
}

class OutboxsCompanion extends UpdateCompanion<OutboxRow> {
  final Value<String> id;
  final Value<String> outletId;
  final Value<String> tabel;
  final Value<String> recordId;
  final Value<String> op;
  final Value<String> payloadJson;
  final Value<int> percobaan;
  final Value<String> status;
  final Value<String?> lastError;
  final Value<DateTime> createdAt;
  final Value<DateTime?> syncedAt;
  final Value<int> rowid;
  const OutboxsCompanion({
    this.id = const Value.absent(),
    this.outletId = const Value.absent(),
    this.tabel = const Value.absent(),
    this.recordId = const Value.absent(),
    this.op = const Value.absent(),
    this.payloadJson = const Value.absent(),
    this.percobaan = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxsCompanion.insert({
    required String id,
    required String outletId,
    required String tabel,
    required String recordId,
    required String op,
    required String payloadJson,
    this.percobaan = const Value.absent(),
    this.status = const Value.absent(),
    this.lastError = const Value.absent(),
    required DateTime createdAt,
    this.syncedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       outletId = Value(outletId),
       tabel = Value(tabel),
       recordId = Value(recordId),
       op = Value(op),
       payloadJson = Value(payloadJson),
       createdAt = Value(createdAt);
  static Insertable<OutboxRow> custom({
    Expression<String>? id,
    Expression<String>? outletId,
    Expression<String>? tabel,
    Expression<String>? recordId,
    Expression<String>? op,
    Expression<String>? payloadJson,
    Expression<int>? percobaan,
    Expression<String>? status,
    Expression<String>? lastError,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? syncedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (outletId != null) 'outlet_id': outletId,
      if (tabel != null) 'tabel': tabel,
      if (recordId != null) 'record_id': recordId,
      if (op != null) 'op': op,
      if (payloadJson != null) 'payload_json': payloadJson,
      if (percobaan != null) 'percobaan': percobaan,
      if (status != null) 'status': status,
      if (lastError != null) 'last_error': lastError,
      if (createdAt != null) 'created_at': createdAt,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxsCompanion copyWith({
    Value<String>? id,
    Value<String>? outletId,
    Value<String>? tabel,
    Value<String>? recordId,
    Value<String>? op,
    Value<String>? payloadJson,
    Value<int>? percobaan,
    Value<String>? status,
    Value<String?>? lastError,
    Value<DateTime>? createdAt,
    Value<DateTime?>? syncedAt,
    Value<int>? rowid,
  }) {
    return OutboxsCompanion(
      id: id ?? this.id,
      outletId: outletId ?? this.outletId,
      tabel: tabel ?? this.tabel,
      recordId: recordId ?? this.recordId,
      op: op ?? this.op,
      payloadJson: payloadJson ?? this.payloadJson,
      percobaan: percobaan ?? this.percobaan,
      status: status ?? this.status,
      lastError: lastError ?? this.lastError,
      createdAt: createdAt ?? this.createdAt,
      syncedAt: syncedAt ?? this.syncedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (outletId.present) {
      map['outlet_id'] = Variable<String>(outletId.value);
    }
    if (tabel.present) {
      map['tabel'] = Variable<String>(tabel.value);
    }
    if (recordId.present) {
      map['record_id'] = Variable<String>(recordId.value);
    }
    if (op.present) {
      map['op'] = Variable<String>(op.value);
    }
    if (payloadJson.present) {
      map['payload_json'] = Variable<String>(payloadJson.value);
    }
    if (percobaan.present) {
      map['percobaan'] = Variable<int>(percobaan.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxsCompanion(')
          ..write('id: $id, ')
          ..write('outletId: $outletId, ')
          ..write('tabel: $tabel, ')
          ..write('recordId: $recordId, ')
          ..write('op: $op, ')
          ..write('payloadJson: $payloadJson, ')
          ..write('percobaan: $percobaan, ')
          ..write('status: $status, ')
          ..write('lastError: $lastError, ')
          ..write('createdAt: $createdAt, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $OutletsTable outlets = $OutletsTable(this);
  late final $PenggunasTable penggunas = $PenggunasTable(this);
  late final $PengaturansTable pengaturans = $PengaturansTable(this);
  late final $SuppliersTable suppliers = $SuppliersTable(this);
  late final $ProduksTable produks = $ProduksTable(this);
  late final $BatchsTable batchs = $BatchsTable(this);
  late final $MutasiStoksTable mutasiStoks = $MutasiStoksTable(this);
  late final $PurchaseOrdersTable purchaseOrders = $PurchaseOrdersTable(this);
  late final $PoItemsTable poItems = $PoItemsTable(this);
  late final $PenerimaansTable penerimaans = $PenerimaansTable(this);
  late final $PenerimaanItemsTable penerimaanItems = $PenerimaanItemsTable(
    this,
  );
  late final $HutangsTable hutangs = $HutangsTable(this);
  late final $ShiftsTable shifts = $ShiftsTable(this);
  late final $PenjualansTable penjualans = $PenjualansTable(this);
  late final $PenjualanItemsTable penjualanItems = $PenjualanItemsTable(this);
  late final $ResepsTable reseps = $ResepsTable(this);
  late final $PengeluaransTable pengeluarans = $PengeluaransTable(this);
  late final $StokOpnamesTable stokOpnames = $StokOpnamesTable(this);
  late final $OpnameItemsTable opnameItems = $OpnameItemsTable(this);
  late final $PersetujuansTable persetujuans = $PersetujuansTable(this);
  late final $LogAktivitassTable logAktivitass = $LogAktivitassTable(this);
  late final $OutboxsTable outboxs = $OutboxsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    outlets,
    penggunas,
    pengaturans,
    suppliers,
    produks,
    batchs,
    mutasiStoks,
    purchaseOrders,
    poItems,
    penerimaans,
    penerimaanItems,
    hutangs,
    shifts,
    penjualans,
    penjualanItems,
    reseps,
    pengeluarans,
    stokOpnames,
    opnameItems,
    persetujuans,
    logAktivitass,
    outboxs,
  ];
}

typedef $$OutletsTableCreateCompanionBuilder =
    OutletsCompanion Function({
      required String id,
      required String nama,
      required String alamat,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$OutletsTableUpdateCompanionBuilder =
    OutletsCompanion Function({
      Value<String> id,
      Value<String> nama,
      Value<String> alamat,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$OutletsTableFilterComposer
    extends Composer<_$AppDatabase, $OutletsTable> {
  $$OutletsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutletsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutletsTable> {
  $$OutletsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutletsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutletsTable> {
  $$OutletsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$OutletsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutletsTable,
          OutletRow,
          $$OutletsTableFilterComposer,
          $$OutletsTableOrderingComposer,
          $$OutletsTableAnnotationComposer,
          $$OutletsTableCreateCompanionBuilder,
          $$OutletsTableUpdateCompanionBuilder,
          (OutletRow, BaseReferences<_$AppDatabase, $OutletsTable, OutletRow>),
          OutletRow,
          PrefetchHooks Function()
        > {
  $$OutletsTableTableManager(_$AppDatabase db, $OutletsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutletsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutletsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutletsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> alamat = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutletsCompanion(
                id: id,
                nama: nama,
                alamat: alamat,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nama,
                required String alamat,
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutletsCompanion.insert(
                id: id,
                nama: nama,
                alamat: alamat,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutletsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutletsTable,
      OutletRow,
      $$OutletsTableFilterComposer,
      $$OutletsTableOrderingComposer,
      $$OutletsTableAnnotationComposer,
      $$OutletsTableCreateCompanionBuilder,
      $$OutletsTableUpdateCompanionBuilder,
      (OutletRow, BaseReferences<_$AppDatabase, $OutletsTable, OutletRow>),
      OutletRow,
      PrefetchHooks Function()
    >;
typedef $$PenggunasTableCreateCompanionBuilder =
    PenggunasCompanion Function({
      required String id,
      required String outletId,
      required String nama,
      required String peran,
      required String pinHash,
      required bool aktif,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PenggunasTableUpdateCompanionBuilder =
    PenggunasCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> nama,
      Value<String> peran,
      Value<String> pinHash,
      Value<bool> aktif,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$PenggunasTableFilterComposer
    extends Composer<_$AppDatabase, $PenggunasTable> {
  $$PenggunasTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peran => $composableBuilder(
    column: $table.peran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PenggunasTableOrderingComposer
    extends Composer<_$AppDatabase, $PenggunasTable> {
  $$PenggunasTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peran => $composableBuilder(
    column: $table.peran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinHash => $composableBuilder(
    column: $table.pinHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get aktif => $composableBuilder(
    column: $table.aktif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PenggunasTableAnnotationComposer
    extends Composer<_$AppDatabase, $PenggunasTable> {
  $$PenggunasTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get peran =>
      $composableBuilder(column: $table.peran, builder: (column) => column);

  GeneratedColumn<String> get pinHash =>
      $composableBuilder(column: $table.pinHash, builder: (column) => column);

  GeneratedColumn<bool> get aktif =>
      $composableBuilder(column: $table.aktif, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PenggunasTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PenggunasTable,
          PenggunaRow,
          $$PenggunasTableFilterComposer,
          $$PenggunasTableOrderingComposer,
          $$PenggunasTableAnnotationComposer,
          $$PenggunasTableCreateCompanionBuilder,
          $$PenggunasTableUpdateCompanionBuilder,
          (
            PenggunaRow,
            BaseReferences<_$AppDatabase, $PenggunasTable, PenggunaRow>,
          ),
          PenggunaRow,
          PrefetchHooks Function()
        > {
  $$PenggunasTableTableManager(_$AppDatabase db, $PenggunasTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PenggunasTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PenggunasTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PenggunasTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> peran = const Value.absent(),
                Value<String> pinHash = const Value.absent(),
                Value<bool> aktif = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenggunasCompanion(
                id: id,
                outletId: outletId,
                nama: nama,
                peran: peran,
                pinHash: pinHash,
                aktif: aktif,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String nama,
                required String peran,
                required String pinHash,
                required bool aktif,
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenggunasCompanion.insert(
                id: id,
                outletId: outletId,
                nama: nama,
                peran: peran,
                pinHash: pinHash,
                aktif: aktif,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PenggunasTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PenggunasTable,
      PenggunaRow,
      $$PenggunasTableFilterComposer,
      $$PenggunasTableOrderingComposer,
      $$PenggunasTableAnnotationComposer,
      $$PenggunasTableCreateCompanionBuilder,
      $$PenggunasTableUpdateCompanionBuilder,
      (
        PenggunaRow,
        BaseReferences<_$AppDatabase, $PenggunasTable, PenggunaRow>,
      ),
      PenggunaRow,
      PrefetchHooks Function()
    >;
typedef $$PengaturansTableCreateCompanionBuilder =
    PengaturansCompanion Function({
      required String id,
      required String outletId,
      Value<int> modalLaciDefault,
      Value<int> batasDiskonPersen,
      required String marginPerGolonganJson,
      Value<String> peringatanEdBulanJson,
      Value<bool> wajibFotoResep,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PengaturansTableUpdateCompanionBuilder =
    PengaturansCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<int> modalLaciDefault,
      Value<int> batasDiskonPersen,
      Value<String> marginPerGolonganJson,
      Value<String> peringatanEdBulanJson,
      Value<bool> wajibFotoResep,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$PengaturansTableFilterComposer
    extends Composer<_$AppDatabase, $PengaturansTable> {
  $$PengaturansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modalLaciDefault => $composableBuilder(
    column: $table.modalLaciDefault,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get batasDiskonPersen => $composableBuilder(
    column: $table.batasDiskonPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get marginPerGolonganJson => $composableBuilder(
    column: $table.marginPerGolonganJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get peringatanEdBulanJson => $composableBuilder(
    column: $table.peringatanEdBulanJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wajibFotoResep => $composableBuilder(
    column: $table.wajibFotoResep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PengaturansTableOrderingComposer
    extends Composer<_$AppDatabase, $PengaturansTable> {
  $$PengaturansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modalLaciDefault => $composableBuilder(
    column: $table.modalLaciDefault,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get batasDiskonPersen => $composableBuilder(
    column: $table.batasDiskonPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get marginPerGolonganJson => $composableBuilder(
    column: $table.marginPerGolonganJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get peringatanEdBulanJson => $composableBuilder(
    column: $table.peringatanEdBulanJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wajibFotoResep => $composableBuilder(
    column: $table.wajibFotoResep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PengaturansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PengaturansTable> {
  $$PengaturansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<int> get modalLaciDefault => $composableBuilder(
    column: $table.modalLaciDefault,
    builder: (column) => column,
  );

  GeneratedColumn<int> get batasDiskonPersen => $composableBuilder(
    column: $table.batasDiskonPersen,
    builder: (column) => column,
  );

  GeneratedColumn<String> get marginPerGolonganJson => $composableBuilder(
    column: $table.marginPerGolonganJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get peringatanEdBulanJson => $composableBuilder(
    column: $table.peringatanEdBulanJson,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get wajibFotoResep => $composableBuilder(
    column: $table.wajibFotoResep,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PengaturansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PengaturansTable,
          PengaturanRow,
          $$PengaturansTableFilterComposer,
          $$PengaturansTableOrderingComposer,
          $$PengaturansTableAnnotationComposer,
          $$PengaturansTableCreateCompanionBuilder,
          $$PengaturansTableUpdateCompanionBuilder,
          (
            PengaturanRow,
            BaseReferences<_$AppDatabase, $PengaturansTable, PengaturanRow>,
          ),
          PengaturanRow,
          PrefetchHooks Function()
        > {
  $$PengaturansTableTableManager(_$AppDatabase db, $PengaturansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PengaturansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PengaturansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PengaturansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<int> modalLaciDefault = const Value.absent(),
                Value<int> batasDiskonPersen = const Value.absent(),
                Value<String> marginPerGolonganJson = const Value.absent(),
                Value<String> peringatanEdBulanJson = const Value.absent(),
                Value<bool> wajibFotoResep = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengaturansCompanion(
                id: id,
                outletId: outletId,
                modalLaciDefault: modalLaciDefault,
                batasDiskonPersen: batasDiskonPersen,
                marginPerGolonganJson: marginPerGolonganJson,
                peringatanEdBulanJson: peringatanEdBulanJson,
                wajibFotoResep: wajibFotoResep,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                Value<int> modalLaciDefault = const Value.absent(),
                Value<int> batasDiskonPersen = const Value.absent(),
                required String marginPerGolonganJson,
                Value<String> peringatanEdBulanJson = const Value.absent(),
                Value<bool> wajibFotoResep = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengaturansCompanion.insert(
                id: id,
                outletId: outletId,
                modalLaciDefault: modalLaciDefault,
                batasDiskonPersen: batasDiskonPersen,
                marginPerGolonganJson: marginPerGolonganJson,
                peringatanEdBulanJson: peringatanEdBulanJson,
                wajibFotoResep: wajibFotoResep,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PengaturansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PengaturansTable,
      PengaturanRow,
      $$PengaturansTableFilterComposer,
      $$PengaturansTableOrderingComposer,
      $$PengaturansTableAnnotationComposer,
      $$PengaturansTableCreateCompanionBuilder,
      $$PengaturansTableUpdateCompanionBuilder,
      (
        PengaturanRow,
        BaseReferences<_$AppDatabase, $PengaturansTable, PengaturanRow>,
      ),
      PengaturanRow,
      PrefetchHooks Function()
    >;
typedef $$SuppliersTableCreateCompanionBuilder =
    SuppliersCompanion Function({
      required String id,
      required String outletId,
      required String nama,
      Value<String?> noWa,
      Value<int> terminHari,
      Value<String?> alamat,
      Value<String?> catatan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$SuppliersTableUpdateCompanionBuilder =
    SuppliersCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> nama,
      Value<String?> noWa,
      Value<int> terminHari,
      Value<String?> alamat,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$SuppliersTableReferences
    extends BaseReferences<_$AppDatabase, $SuppliersTable, SupplierRow> {
  $$SuppliersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PurchaseOrdersTable, List<PurchaseOrderRow>>
  _purchaseOrdersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchaseOrders,
    aliasName: $_aliasNameGenerator(
      db.suppliers.id,
      db.purchaseOrders.supplierId,
    ),
  );

  $$PurchaseOrdersTableProcessedTableManager get purchaseOrdersRefs {
    final manager = $$PurchaseOrdersTableTableManager(
      $_db,
      $_db.purchaseOrders,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchaseOrdersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PenerimaansTable, List<PenerimaanRow>>
  _penerimaansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penerimaans,
    aliasName: $_aliasNameGenerator(db.suppliers.id, db.penerimaans.supplierId),
  );

  $$PenerimaansTableProcessedTableManager get penerimaansRefs {
    final manager = $$PenerimaansTableTableManager(
      $_db,
      $_db.penerimaans,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_penerimaansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HutangsTable, List<HutangRow>> _hutangsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.hutangs,
    aliasName: $_aliasNameGenerator(db.suppliers.id, db.hutangs.supplierId),
  );

  $$HutangsTableProcessedTableManager get hutangsRefs {
    final manager = $$HutangsTableTableManager(
      $_db,
      $_db.hutangs,
    ).filter((f) => f.supplierId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_hutangsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SuppliersTableFilterComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noWa => $composableBuilder(
    column: $table.noWa,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get terminHari => $composableBuilder(
    column: $table.terminHari,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> purchaseOrdersRefs(
    Expression<bool> Function($$PurchaseOrdersTableFilterComposer f) f,
  ) {
    final $$PurchaseOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> penerimaansRefs(
    Expression<bool> Function($$PenerimaansTableFilterComposer f) f,
  ) {
    final $$PenerimaansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableFilterComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hutangsRefs(
    Expression<bool> Function($$HutangsTableFilterComposer f) f,
  ) {
    final $$HutangsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableFilterComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SuppliersTableOrderingComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noWa => $composableBuilder(
    column: $table.noWa,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get terminHari => $composableBuilder(
    column: $table.terminHari,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alamat => $composableBuilder(
    column: $table.alamat,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SuppliersTableAnnotationComposer
    extends Composer<_$AppDatabase, $SuppliersTable> {
  $$SuppliersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get noWa =>
      $composableBuilder(column: $table.noWa, builder: (column) => column);

  GeneratedColumn<int> get terminHari => $composableBuilder(
    column: $table.terminHari,
    builder: (column) => column,
  );

  GeneratedColumn<String> get alamat =>
      $composableBuilder(column: $table.alamat, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> purchaseOrdersRefs<T extends Object>(
    Expression<T> Function($$PurchaseOrdersTableAnnotationComposer a) f,
  ) {
    final $$PurchaseOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> penerimaansRefs<T extends Object>(
    Expression<T> Function($$PenerimaansTableAnnotationComposer a) f,
  ) {
    final $$PenerimaansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hutangsRefs<T extends Object>(
    Expression<T> Function($$HutangsTableAnnotationComposer a) f,
  ) {
    final $$HutangsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.supplierId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableAnnotationComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SuppliersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SuppliersTable,
          SupplierRow,
          $$SuppliersTableFilterComposer,
          $$SuppliersTableOrderingComposer,
          $$SuppliersTableAnnotationComposer,
          $$SuppliersTableCreateCompanionBuilder,
          $$SuppliersTableUpdateCompanionBuilder,
          (SupplierRow, $$SuppliersTableReferences),
          SupplierRow,
          PrefetchHooks Function({
            bool purchaseOrdersRefs,
            bool penerimaansRefs,
            bool hutangsRefs,
          })
        > {
  $$SuppliersTableTableManager(_$AppDatabase db, $SuppliersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SuppliersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SuppliersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SuppliersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String?> noWa = const Value.absent(),
                Value<int> terminHari = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SuppliersCompanion(
                id: id,
                outletId: outletId,
                nama: nama,
                noWa: noWa,
                terminHari: terminHari,
                alamat: alamat,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String nama,
                Value<String?> noWa = const Value.absent(),
                Value<int> terminHari = const Value.absent(),
                Value<String?> alamat = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SuppliersCompanion.insert(
                id: id,
                outletId: outletId,
                nama: nama,
                noWa: noWa,
                terminHari: terminHari,
                alamat: alamat,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$SuppliersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                purchaseOrdersRefs = false,
                penerimaansRefs = false,
                hutangsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchaseOrdersRefs) db.purchaseOrders,
                    if (penerimaansRefs) db.penerimaans,
                    if (hutangsRefs) db.hutangs,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (purchaseOrdersRefs)
                        await $_getPrefetchedData<
                          SupplierRow,
                          $SuppliersTable,
                          PurchaseOrderRow
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._purchaseOrdersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).purchaseOrdersRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (penerimaansRefs)
                        await $_getPrefetchedData<
                          SupplierRow,
                          $SuppliersTable,
                          PenerimaanRow
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._penerimaansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).penerimaansRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hutangsRefs)
                        await $_getPrefetchedData<
                          SupplierRow,
                          $SuppliersTable,
                          HutangRow
                        >(
                          currentTable: table,
                          referencedTable: $$SuppliersTableReferences
                              ._hutangsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SuppliersTableReferences(
                                db,
                                table,
                                p0,
                              ).hutangsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.supplierId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SuppliersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SuppliersTable,
      SupplierRow,
      $$SuppliersTableFilterComposer,
      $$SuppliersTableOrderingComposer,
      $$SuppliersTableAnnotationComposer,
      $$SuppliersTableCreateCompanionBuilder,
      $$SuppliersTableUpdateCompanionBuilder,
      (SupplierRow, $$SuppliersTableReferences),
      SupplierRow,
      PrefetchHooks Function({
        bool purchaseOrdersRefs,
        bool penerimaansRefs,
        bool hutangsRefs,
      })
    >;
typedef $$ProduksTableCreateCompanionBuilder =
    ProduksCompanion Function({
      required String id,
      required String outletId,
      Value<String?> barcode,
      required String nama,
      required String golongan,
      Value<String?> kategori,
      Value<String> satuanDasar,
      Value<int> isiPerBox,
      Value<int> stokMinimum,
      Value<int?> marginPersen,
      Value<int> hargaBeliTerakhir,
      required int hargaJual,
      Value<bool> perluCekHarga,
      Value<bool> wajibResep,
      Value<String?> rak,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ProduksTableUpdateCompanionBuilder =
    ProduksCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String?> barcode,
      Value<String> nama,
      Value<String> golongan,
      Value<String?> kategori,
      Value<String> satuanDasar,
      Value<int> isiPerBox,
      Value<int> stokMinimum,
      Value<int?> marginPersen,
      Value<int> hargaBeliTerakhir,
      Value<int> hargaJual,
      Value<bool> perluCekHarga,
      Value<bool> wajibResep,
      Value<String?> rak,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$ProduksTableReferences
    extends BaseReferences<_$AppDatabase, $ProduksTable, ProdukRow> {
  $$ProduksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$BatchsTable, List<BatchRow>> _batchsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.batchs,
    aliasName: $_aliasNameGenerator(db.produks.id, db.batchs.produkId),
  );

  $$BatchsTableProcessedTableManager get batchsRefs {
    final manager = $$BatchsTableTableManager(
      $_db,
      $_db.batchs,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_batchsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MutasiStoksTable, List<MutasiStokRow>>
  _mutasiStoksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mutasiStoks,
    aliasName: $_aliasNameGenerator(db.produks.id, db.mutasiStoks.produkId),
  );

  $$MutasiStoksTableProcessedTableManager get mutasiStoksRefs {
    final manager = $$MutasiStoksTableTableManager(
      $_db,
      $_db.mutasiStoks,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mutasiStoksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PoItemsTable, List<PoItemRow>> _poItemsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.poItems,
    aliasName: $_aliasNameGenerator(db.produks.id, db.poItems.produkId),
  );

  $$PoItemsTableProcessedTableManager get poItemsRefs {
    final manager = $$PoItemsTableTableManager(
      $_db,
      $_db.poItems,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_poItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PenerimaanItemsTable, List<PenerimaanItemRow>>
  _penerimaanItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penerimaanItems,
    aliasName: $_aliasNameGenerator(db.produks.id, db.penerimaanItems.produkId),
  );

  $$PenerimaanItemsTableProcessedTableManager get penerimaanItemsRefs {
    final manager = $$PenerimaanItemsTableTableManager(
      $_db,
      $_db.penerimaanItems,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _penerimaanItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PenjualanItemsTable, List<PenjualanItemRow>>
  _penjualanItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penjualanItems,
    aliasName: $_aliasNameGenerator(db.produks.id, db.penjualanItems.produkId),
  );

  $$PenjualanItemsTableProcessedTableManager get penjualanItemsRefs {
    final manager = $$PenjualanItemsTableTableManager(
      $_db,
      $_db.penjualanItems,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_penjualanItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OpnameItemsTable, List<OpnameItemRow>>
  _opnameItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.opnameItems,
    aliasName: $_aliasNameGenerator(db.produks.id, db.opnameItems.produkId),
  );

  $$OpnameItemsTableProcessedTableManager get opnameItemsRefs {
    final manager = $$OpnameItemsTableTableManager(
      $_db,
      $_db.opnameItems,
    ).filter((f) => f.produkId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_opnameItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProduksTableFilterComposer
    extends Composer<_$AppDatabase, $ProduksTable> {
  $$ProduksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get golongan => $composableBuilder(
    column: $table.golongan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get satuanDasar => $composableBuilder(
    column: $table.satuanDasar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isiPerBox => $composableBuilder(
    column: $table.isiPerBox,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stokMinimum => $composableBuilder(
    column: $table.stokMinimum,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get marginPersen => $composableBuilder(
    column: $table.marginPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaBeliTerakhir => $composableBuilder(
    column: $table.hargaBeliTerakhir,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get perluCekHarga => $composableBuilder(
    column: $table.perluCekHarga,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get wajibResep => $composableBuilder(
    column: $table.wajibResep,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rak => $composableBuilder(
    column: $table.rak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> batchsRefs(
    Expression<bool> Function($$BatchsTableFilterComposer f) f,
  ) {
    final $$BatchsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableFilterComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mutasiStoksRefs(
    Expression<bool> Function($$MutasiStoksTableFilterComposer f) f,
  ) {
    final $$MutasiStoksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mutasiStoks,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MutasiStoksTableFilterComposer(
            $db: $db,
            $table: $db.mutasiStoks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> poItemsRefs(
    Expression<bool> Function($$PoItemsTableFilterComposer f) f,
  ) {
    final $$PoItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.poItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PoItemsTableFilterComposer(
            $db: $db,
            $table: $db.poItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> penerimaanItemsRefs(
    Expression<bool> Function($$PenerimaanItemsTableFilterComposer f) f,
  ) {
    final $$PenerimaanItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaanItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaanItemsTableFilterComposer(
            $db: $db,
            $table: $db.penerimaanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> penjualanItemsRefs(
    Expression<bool> Function($$PenjualanItemsTableFilterComposer f) f,
  ) {
    final $$PenjualanItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualanItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualanItemsTableFilterComposer(
            $db: $db,
            $table: $db.penjualanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> opnameItemsRefs(
    Expression<bool> Function($$OpnameItemsTableFilterComposer f) f,
  ) {
    final $$OpnameItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.opnameItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OpnameItemsTableFilterComposer(
            $db: $db,
            $table: $db.opnameItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProduksTableOrderingComposer
    extends Composer<_$AppDatabase, $ProduksTable> {
  $$ProduksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get barcode => $composableBuilder(
    column: $table.barcode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nama => $composableBuilder(
    column: $table.nama,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get golongan => $composableBuilder(
    column: $table.golongan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get satuanDasar => $composableBuilder(
    column: $table.satuanDasar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isiPerBox => $composableBuilder(
    column: $table.isiPerBox,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stokMinimum => $composableBuilder(
    column: $table.stokMinimum,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get marginPersen => $composableBuilder(
    column: $table.marginPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaBeliTerakhir => $composableBuilder(
    column: $table.hargaBeliTerakhir,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaJual => $composableBuilder(
    column: $table.hargaJual,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get perluCekHarga => $composableBuilder(
    column: $table.perluCekHarga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get wajibResep => $composableBuilder(
    column: $table.wajibResep,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rak => $composableBuilder(
    column: $table.rak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProduksTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProduksTable> {
  $$ProduksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get barcode =>
      $composableBuilder(column: $table.barcode, builder: (column) => column);

  GeneratedColumn<String> get nama =>
      $composableBuilder(column: $table.nama, builder: (column) => column);

  GeneratedColumn<String> get golongan =>
      $composableBuilder(column: $table.golongan, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<String> get satuanDasar => $composableBuilder(
    column: $table.satuanDasar,
    builder: (column) => column,
  );

  GeneratedColumn<int> get isiPerBox =>
      $composableBuilder(column: $table.isiPerBox, builder: (column) => column);

  GeneratedColumn<int> get stokMinimum => $composableBuilder(
    column: $table.stokMinimum,
    builder: (column) => column,
  );

  GeneratedColumn<int> get marginPersen => $composableBuilder(
    column: $table.marginPersen,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaBeliTerakhir => $composableBuilder(
    column: $table.hargaBeliTerakhir,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaJual =>
      $composableBuilder(column: $table.hargaJual, builder: (column) => column);

  GeneratedColumn<bool> get perluCekHarga => $composableBuilder(
    column: $table.perluCekHarga,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get wajibResep => $composableBuilder(
    column: $table.wajibResep,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rak =>
      $composableBuilder(column: $table.rak, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> batchsRefs<T extends Object>(
    Expression<T> Function($$BatchsTableAnnotationComposer a) f,
  ) {
    final $$BatchsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableAnnotationComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mutasiStoksRefs<T extends Object>(
    Expression<T> Function($$MutasiStoksTableAnnotationComposer a) f,
  ) {
    final $$MutasiStoksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mutasiStoks,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MutasiStoksTableAnnotationComposer(
            $db: $db,
            $table: $db.mutasiStoks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> poItemsRefs<T extends Object>(
    Expression<T> Function($$PoItemsTableAnnotationComposer a) f,
  ) {
    final $$PoItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.poItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PoItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.poItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> penerimaanItemsRefs<T extends Object>(
    Expression<T> Function($$PenerimaanItemsTableAnnotationComposer a) f,
  ) {
    final $$PenerimaanItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaanItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaanItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> penjualanItemsRefs<T extends Object>(
    Expression<T> Function($$PenjualanItemsTableAnnotationComposer a) f,
  ) {
    final $$PenjualanItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualanItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualanItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.penjualanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> opnameItemsRefs<T extends Object>(
    Expression<T> Function($$OpnameItemsTableAnnotationComposer a) f,
  ) {
    final $$OpnameItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.opnameItems,
      getReferencedColumn: (t) => t.produkId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OpnameItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.opnameItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProduksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProduksTable,
          ProdukRow,
          $$ProduksTableFilterComposer,
          $$ProduksTableOrderingComposer,
          $$ProduksTableAnnotationComposer,
          $$ProduksTableCreateCompanionBuilder,
          $$ProduksTableUpdateCompanionBuilder,
          (ProdukRow, $$ProduksTableReferences),
          ProdukRow,
          PrefetchHooks Function({
            bool batchsRefs,
            bool mutasiStoksRefs,
            bool poItemsRefs,
            bool penerimaanItemsRefs,
            bool penjualanItemsRefs,
            bool opnameItemsRefs,
          })
        > {
  $$ProduksTableTableManager(_$AppDatabase db, $ProduksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProduksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProduksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProduksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String?> barcode = const Value.absent(),
                Value<String> nama = const Value.absent(),
                Value<String> golongan = const Value.absent(),
                Value<String?> kategori = const Value.absent(),
                Value<String> satuanDasar = const Value.absent(),
                Value<int> isiPerBox = const Value.absent(),
                Value<int> stokMinimum = const Value.absent(),
                Value<int?> marginPersen = const Value.absent(),
                Value<int> hargaBeliTerakhir = const Value.absent(),
                Value<int> hargaJual = const Value.absent(),
                Value<bool> perluCekHarga = const Value.absent(),
                Value<bool> wajibResep = const Value.absent(),
                Value<String?> rak = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProduksCompanion(
                id: id,
                outletId: outletId,
                barcode: barcode,
                nama: nama,
                golongan: golongan,
                kategori: kategori,
                satuanDasar: satuanDasar,
                isiPerBox: isiPerBox,
                stokMinimum: stokMinimum,
                marginPersen: marginPersen,
                hargaBeliTerakhir: hargaBeliTerakhir,
                hargaJual: hargaJual,
                perluCekHarga: perluCekHarga,
                wajibResep: wajibResep,
                rak: rak,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                Value<String?> barcode = const Value.absent(),
                required String nama,
                required String golongan,
                Value<String?> kategori = const Value.absent(),
                Value<String> satuanDasar = const Value.absent(),
                Value<int> isiPerBox = const Value.absent(),
                Value<int> stokMinimum = const Value.absent(),
                Value<int?> marginPersen = const Value.absent(),
                Value<int> hargaBeliTerakhir = const Value.absent(),
                required int hargaJual,
                Value<bool> perluCekHarga = const Value.absent(),
                Value<bool> wajibResep = const Value.absent(),
                Value<String?> rak = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProduksCompanion.insert(
                id: id,
                outletId: outletId,
                barcode: barcode,
                nama: nama,
                golongan: golongan,
                kategori: kategori,
                satuanDasar: satuanDasar,
                isiPerBox: isiPerBox,
                stokMinimum: stokMinimum,
                marginPersen: marginPersen,
                hargaBeliTerakhir: hargaBeliTerakhir,
                hargaJual: hargaJual,
                perluCekHarga: perluCekHarga,
                wajibResep: wajibResep,
                rak: rak,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ProduksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                batchsRefs = false,
                mutasiStoksRefs = false,
                poItemsRefs = false,
                penerimaanItemsRefs = false,
                penjualanItemsRefs = false,
                opnameItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (batchsRefs) db.batchs,
                    if (mutasiStoksRefs) db.mutasiStoks,
                    if (poItemsRefs) db.poItems,
                    if (penerimaanItemsRefs) db.penerimaanItems,
                    if (penjualanItemsRefs) db.penjualanItems,
                    if (opnameItemsRefs) db.opnameItems,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (batchsRefs)
                        await $_getPrefetchedData<
                          ProdukRow,
                          $ProduksTable,
                          BatchRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProduksTableReferences
                              ._batchsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProduksTableReferences(
                                db,
                                table,
                                p0,
                              ).batchsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (mutasiStoksRefs)
                        await $_getPrefetchedData<
                          ProdukRow,
                          $ProduksTable,
                          MutasiStokRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProduksTableReferences
                              ._mutasiStoksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProduksTableReferences(
                                db,
                                table,
                                p0,
                              ).mutasiStoksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (poItemsRefs)
                        await $_getPrefetchedData<
                          ProdukRow,
                          $ProduksTable,
                          PoItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProduksTableReferences
                              ._poItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProduksTableReferences(
                                db,
                                table,
                                p0,
                              ).poItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (penerimaanItemsRefs)
                        await $_getPrefetchedData<
                          ProdukRow,
                          $ProduksTable,
                          PenerimaanItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProduksTableReferences
                              ._penerimaanItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProduksTableReferences(
                                db,
                                table,
                                p0,
                              ).penerimaanItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (penjualanItemsRefs)
                        await $_getPrefetchedData<
                          ProdukRow,
                          $ProduksTable,
                          PenjualanItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProduksTableReferences
                              ._penjualanItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProduksTableReferences(
                                db,
                                table,
                                p0,
                              ).penjualanItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (opnameItemsRefs)
                        await $_getPrefetchedData<
                          ProdukRow,
                          $ProduksTable,
                          OpnameItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$ProduksTableReferences
                              ._opnameItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProduksTableReferences(
                                db,
                                table,
                                p0,
                              ).opnameItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.produkId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProduksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProduksTable,
      ProdukRow,
      $$ProduksTableFilterComposer,
      $$ProduksTableOrderingComposer,
      $$ProduksTableAnnotationComposer,
      $$ProduksTableCreateCompanionBuilder,
      $$ProduksTableUpdateCompanionBuilder,
      (ProdukRow, $$ProduksTableReferences),
      ProdukRow,
      PrefetchHooks Function({
        bool batchsRefs,
        bool mutasiStoksRefs,
        bool poItemsRefs,
        bool penerimaanItemsRefs,
        bool penjualanItemsRefs,
        bool opnameItemsRefs,
      })
    >;
typedef $$BatchsTableCreateCompanionBuilder =
    BatchsCompanion Function({
      required String id,
      required String outletId,
      required String produkId,
      required String noBatch,
      required DateTime tglEd,
      required int hargaBeliPerSatuan,
      Value<String?> penerimaanId,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$BatchsTableUpdateCompanionBuilder =
    BatchsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> produkId,
      Value<String> noBatch,
      Value<DateTime> tglEd,
      Value<int> hargaBeliPerSatuan,
      Value<String?> penerimaanId,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$BatchsTableReferences
    extends BaseReferences<_$AppDatabase, $BatchsTable, BatchRow> {
  $$BatchsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProduksTable _produkIdTable(_$AppDatabase db) => db.produks
      .createAlias($_aliasNameGenerator(db.batchs.produkId, db.produks.id));

  $$ProduksTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<String>('produk_id')!;

    final manager = $$ProduksTableTableManager(
      $_db,
      $_db.produks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MutasiStoksTable, List<MutasiStokRow>>
  _mutasiStoksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mutasiStoks,
    aliasName: $_aliasNameGenerator(db.batchs.id, db.mutasiStoks.batchId),
  );

  $$MutasiStoksTableProcessedTableManager get mutasiStoksRefs {
    final manager = $$MutasiStoksTableTableManager(
      $_db,
      $_db.mutasiStoks,
    ).filter((f) => f.batchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mutasiStoksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PenerimaanItemsTable, List<PenerimaanItemRow>>
  _penerimaanItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penerimaanItems,
    aliasName: $_aliasNameGenerator(db.batchs.id, db.penerimaanItems.batchId),
  );

  $$PenerimaanItemsTableProcessedTableManager get penerimaanItemsRefs {
    final manager = $$PenerimaanItemsTableTableManager(
      $_db,
      $_db.penerimaanItems,
    ).filter((f) => f.batchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _penerimaanItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PenjualanItemsTable, List<PenjualanItemRow>>
  _penjualanItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penjualanItems,
    aliasName: $_aliasNameGenerator(db.batchs.id, db.penjualanItems.batchId),
  );

  $$PenjualanItemsTableProcessedTableManager get penjualanItemsRefs {
    final manager = $$PenjualanItemsTableTableManager(
      $_db,
      $_db.penjualanItems,
    ).filter((f) => f.batchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_penjualanItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$OpnameItemsTable, List<OpnameItemRow>>
  _opnameItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.opnameItems,
    aliasName: $_aliasNameGenerator(db.batchs.id, db.opnameItems.batchId),
  );

  $$OpnameItemsTableProcessedTableManager get opnameItemsRefs {
    final manager = $$OpnameItemsTableTableManager(
      $_db,
      $_db.opnameItems,
    ).filter((f) => f.batchId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_opnameItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BatchsTableFilterComposer
    extends Composer<_$AppDatabase, $BatchsTable> {
  $$BatchsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noBatch => $composableBuilder(
    column: $table.noBatch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tglEd => $composableBuilder(
    column: $table.tglEd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaBeliPerSatuan => $composableBuilder(
    column: $table.hargaBeliPerSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penerimaanId => $composableBuilder(
    column: $table.penerimaanId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProduksTableFilterComposer get produkId {
    final $$ProduksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableFilterComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mutasiStoksRefs(
    Expression<bool> Function($$MutasiStoksTableFilterComposer f) f,
  ) {
    final $$MutasiStoksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mutasiStoks,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MutasiStoksTableFilterComposer(
            $db: $db,
            $table: $db.mutasiStoks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> penerimaanItemsRefs(
    Expression<bool> Function($$PenerimaanItemsTableFilterComposer f) f,
  ) {
    final $$PenerimaanItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaanItems,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaanItemsTableFilterComposer(
            $db: $db,
            $table: $db.penerimaanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> penjualanItemsRefs(
    Expression<bool> Function($$PenjualanItemsTableFilterComposer f) f,
  ) {
    final $$PenjualanItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualanItems,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualanItemsTableFilterComposer(
            $db: $db,
            $table: $db.penjualanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> opnameItemsRefs(
    Expression<bool> Function($$OpnameItemsTableFilterComposer f) f,
  ) {
    final $$OpnameItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.opnameItems,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OpnameItemsTableFilterComposer(
            $db: $db,
            $table: $db.opnameItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BatchsTableOrderingComposer
    extends Composer<_$AppDatabase, $BatchsTable> {
  $$BatchsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noBatch => $composableBuilder(
    column: $table.noBatch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tglEd => $composableBuilder(
    column: $table.tglEd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaBeliPerSatuan => $composableBuilder(
    column: $table.hargaBeliPerSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penerimaanId => $composableBuilder(
    column: $table.penerimaanId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProduksTableOrderingComposer get produkId {
    final $$ProduksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableOrderingComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$BatchsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BatchsTable> {
  $$BatchsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get noBatch =>
      $composableBuilder(column: $table.noBatch, builder: (column) => column);

  GeneratedColumn<DateTime> get tglEd =>
      $composableBuilder(column: $table.tglEd, builder: (column) => column);

  GeneratedColumn<int> get hargaBeliPerSatuan => $composableBuilder(
    column: $table.hargaBeliPerSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get penerimaanId => $composableBuilder(
    column: $table.penerimaanId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$ProduksTableAnnotationComposer get produkId {
    final $$ProduksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableAnnotationComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mutasiStoksRefs<T extends Object>(
    Expression<T> Function($$MutasiStoksTableAnnotationComposer a) f,
  ) {
    final $$MutasiStoksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mutasiStoks,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MutasiStoksTableAnnotationComposer(
            $db: $db,
            $table: $db.mutasiStoks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> penerimaanItemsRefs<T extends Object>(
    Expression<T> Function($$PenerimaanItemsTableAnnotationComposer a) f,
  ) {
    final $$PenerimaanItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaanItems,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaanItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> penjualanItemsRefs<T extends Object>(
    Expression<T> Function($$PenjualanItemsTableAnnotationComposer a) f,
  ) {
    final $$PenjualanItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualanItems,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualanItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.penjualanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> opnameItemsRefs<T extends Object>(
    Expression<T> Function($$OpnameItemsTableAnnotationComposer a) f,
  ) {
    final $$OpnameItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.opnameItems,
      getReferencedColumn: (t) => t.batchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OpnameItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.opnameItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BatchsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BatchsTable,
          BatchRow,
          $$BatchsTableFilterComposer,
          $$BatchsTableOrderingComposer,
          $$BatchsTableAnnotationComposer,
          $$BatchsTableCreateCompanionBuilder,
          $$BatchsTableUpdateCompanionBuilder,
          (BatchRow, $$BatchsTableReferences),
          BatchRow,
          PrefetchHooks Function({
            bool produkId,
            bool mutasiStoksRefs,
            bool penerimaanItemsRefs,
            bool penjualanItemsRefs,
            bool opnameItemsRefs,
          })
        > {
  $$BatchsTableTableManager(_$AppDatabase db, $BatchsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BatchsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BatchsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BatchsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> produkId = const Value.absent(),
                Value<String> noBatch = const Value.absent(),
                Value<DateTime> tglEd = const Value.absent(),
                Value<int> hargaBeliPerSatuan = const Value.absent(),
                Value<String?> penerimaanId = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BatchsCompanion(
                id: id,
                outletId: outletId,
                produkId: produkId,
                noBatch: noBatch,
                tglEd: tglEd,
                hargaBeliPerSatuan: hargaBeliPerSatuan,
                penerimaanId: penerimaanId,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String produkId,
                required String noBatch,
                required DateTime tglEd,
                required int hargaBeliPerSatuan,
                Value<String?> penerimaanId = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => BatchsCompanion.insert(
                id: id,
                outletId: outletId,
                produkId: produkId,
                noBatch: noBatch,
                tglEd: tglEd,
                hargaBeliPerSatuan: hargaBeliPerSatuan,
                penerimaanId: penerimaanId,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$BatchsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                produkId = false,
                mutasiStoksRefs = false,
                penerimaanItemsRefs = false,
                penjualanItemsRefs = false,
                opnameItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mutasiStoksRefs) db.mutasiStoks,
                    if (penerimaanItemsRefs) db.penerimaanItems,
                    if (penjualanItemsRefs) db.penjualanItems,
                    if (opnameItemsRefs) db.opnameItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (produkId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.produkId,
                                    referencedTable: $$BatchsTableReferences
                                        ._produkIdTable(db),
                                    referencedColumn: $$BatchsTableReferences
                                        ._produkIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mutasiStoksRefs)
                        await $_getPrefetchedData<
                          BatchRow,
                          $BatchsTable,
                          MutasiStokRow
                        >(
                          currentTable: table,
                          referencedTable: $$BatchsTableReferences
                              ._mutasiStoksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BatchsTableReferences(
                                db,
                                table,
                                p0,
                              ).mutasiStoksRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.batchId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (penerimaanItemsRefs)
                        await $_getPrefetchedData<
                          BatchRow,
                          $BatchsTable,
                          PenerimaanItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$BatchsTableReferences
                              ._penerimaanItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BatchsTableReferences(
                                db,
                                table,
                                p0,
                              ).penerimaanItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.batchId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (penjualanItemsRefs)
                        await $_getPrefetchedData<
                          BatchRow,
                          $BatchsTable,
                          PenjualanItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$BatchsTableReferences
                              ._penjualanItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BatchsTableReferences(
                                db,
                                table,
                                p0,
                              ).penjualanItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.batchId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (opnameItemsRefs)
                        await $_getPrefetchedData<
                          BatchRow,
                          $BatchsTable,
                          OpnameItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$BatchsTableReferences
                              ._opnameItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$BatchsTableReferences(
                                db,
                                table,
                                p0,
                              ).opnameItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.batchId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$BatchsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BatchsTable,
      BatchRow,
      $$BatchsTableFilterComposer,
      $$BatchsTableOrderingComposer,
      $$BatchsTableAnnotationComposer,
      $$BatchsTableCreateCompanionBuilder,
      $$BatchsTableUpdateCompanionBuilder,
      (BatchRow, $$BatchsTableReferences),
      BatchRow,
      PrefetchHooks Function({
        bool produkId,
        bool mutasiStoksRefs,
        bool penerimaanItemsRefs,
        bool penjualanItemsRefs,
        bool opnameItemsRefs,
      })
    >;
typedef $$MutasiStoksTableCreateCompanionBuilder =
    MutasiStoksCompanion Function({
      required String id,
      required String outletId,
      required String batchId,
      required String produkId,
      required String jenis,
      required int qty,
      Value<String?> refId,
      Value<String?> keterangan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$MutasiStoksTableUpdateCompanionBuilder =
    MutasiStoksCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> batchId,
      Value<String> produkId,
      Value<String> jenis,
      Value<int> qty,
      Value<String?> refId,
      Value<String?> keterangan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$MutasiStoksTableReferences
    extends BaseReferences<_$AppDatabase, $MutasiStoksTable, MutasiStokRow> {
  $$MutasiStoksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $BatchsTable _batchIdTable(_$AppDatabase db) => db.batchs.createAlias(
    $_aliasNameGenerator(db.mutasiStoks.batchId, db.batchs.id),
  );

  $$BatchsTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<String>('batch_id')!;

    final manager = $$BatchsTableTableManager(
      $_db,
      $_db.batchs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProduksTable _produkIdTable(_$AppDatabase db) =>
      db.produks.createAlias(
        $_aliasNameGenerator(db.mutasiStoks.produkId, db.produks.id),
      );

  $$ProduksTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<String>('produk_id')!;

    final manager = $$ProduksTableTableManager(
      $_db,
      $_db.produks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MutasiStoksTableFilterComposer
    extends Composer<_$AppDatabase, $MutasiStoksTable> {
  $$MutasiStoksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$BatchsTableFilterComposer get batchId {
    final $$BatchsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableFilterComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableFilterComposer get produkId {
    final $$ProduksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableFilterComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MutasiStoksTableOrderingComposer
    extends Composer<_$AppDatabase, $MutasiStoksTable> {
  $$MutasiStoksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$BatchsTableOrderingComposer get batchId {
    final $$BatchsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableOrderingComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableOrderingComposer get produkId {
    final $$ProduksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableOrderingComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MutasiStoksTableAnnotationComposer
    extends Composer<_$AppDatabase, $MutasiStoksTable> {
  $$MutasiStoksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$BatchsTableAnnotationComposer get batchId {
    final $$BatchsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableAnnotationComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableAnnotationComposer get produkId {
    final $$ProduksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableAnnotationComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MutasiStoksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MutasiStoksTable,
          MutasiStokRow,
          $$MutasiStoksTableFilterComposer,
          $$MutasiStoksTableOrderingComposer,
          $$MutasiStoksTableAnnotationComposer,
          $$MutasiStoksTableCreateCompanionBuilder,
          $$MutasiStoksTableUpdateCompanionBuilder,
          (MutasiStokRow, $$MutasiStoksTableReferences),
          MutasiStokRow,
          PrefetchHooks Function({bool batchId, bool produkId})
        > {
  $$MutasiStoksTableTableManager(_$AppDatabase db, $MutasiStoksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MutasiStoksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MutasiStoksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MutasiStoksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> batchId = const Value.absent(),
                Value<String> produkId = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<String?> refId = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MutasiStoksCompanion(
                id: id,
                outletId: outletId,
                batchId: batchId,
                produkId: produkId,
                jenis: jenis,
                qty: qty,
                refId: refId,
                keterangan: keterangan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String batchId,
                required String produkId,
                required String jenis,
                required int qty,
                Value<String?> refId = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MutasiStoksCompanion.insert(
                id: id,
                outletId: outletId,
                batchId: batchId,
                produkId: produkId,
                jenis: jenis,
                qty: qty,
                refId: refId,
                keterangan: keterangan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$MutasiStoksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({batchId = false, produkId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (batchId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.batchId,
                                referencedTable: $$MutasiStoksTableReferences
                                    ._batchIdTable(db),
                                referencedColumn: $$MutasiStoksTableReferences
                                    ._batchIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (produkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.produkId,
                                referencedTable: $$MutasiStoksTableReferences
                                    ._produkIdTable(db),
                                referencedColumn: $$MutasiStoksTableReferences
                                    ._produkIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MutasiStoksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MutasiStoksTable,
      MutasiStokRow,
      $$MutasiStoksTableFilterComposer,
      $$MutasiStoksTableOrderingComposer,
      $$MutasiStoksTableAnnotationComposer,
      $$MutasiStoksTableCreateCompanionBuilder,
      $$MutasiStoksTableUpdateCompanionBuilder,
      (MutasiStokRow, $$MutasiStoksTableReferences),
      MutasiStokRow,
      PrefetchHooks Function({bool batchId, bool produkId})
    >;
typedef $$PurchaseOrdersTableCreateCompanionBuilder =
    PurchaseOrdersCompanion Function({
      required String id,
      required String outletId,
      required String noPo,
      required String supplierId,
      required DateTime tanggal,
      Value<String> status,
      Value<String?> catatan,
      Value<String?> disetujuiOleh,
      Value<DateTime?> disetujuiPada,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PurchaseOrdersTableUpdateCompanionBuilder =
    PurchaseOrdersCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> noPo,
      Value<String> supplierId,
      Value<DateTime> tanggal,
      Value<String> status,
      Value<String?> catatan,
      Value<String?> disetujuiOleh,
      Value<DateTime?> disetujuiPada,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PurchaseOrdersTableReferences
    extends
        BaseReferences<_$AppDatabase, $PurchaseOrdersTable, PurchaseOrderRow> {
  $$PurchaseOrdersTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliers.createAlias(
        $_aliasNameGenerator(db.purchaseOrders.supplierId, db.suppliers.id),
      );

  $$SuppliersTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PoItemsTable, List<PoItemRow>> _poItemsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.poItems,
    aliasName: $_aliasNameGenerator(db.purchaseOrders.id, db.poItems.poId),
  );

  $$PoItemsTableProcessedTableManager get poItemsRefs {
    final manager = $$PoItemsTableTableManager(
      $_db,
      $_db.poItems,
    ).filter((f) => f.poId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_poItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PenerimaansTable, List<PenerimaanRow>>
  _penerimaansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penerimaans,
    aliasName: $_aliasNameGenerator(db.purchaseOrders.id, db.penerimaans.poId),
  );

  $$PenerimaansTableProcessedTableManager get penerimaansRefs {
    final manager = $$PenerimaansTableTableManager(
      $_db,
      $_db.penerimaans,
    ).filter((f) => f.poId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_penerimaansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PurchaseOrdersTableFilterComposer
    extends Composer<_$AppDatabase, $PurchaseOrdersTable> {
  $$PurchaseOrdersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noPo => $composableBuilder(
    column: $table.noPo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disetujuiOleh => $composableBuilder(
    column: $table.disetujuiOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get disetujuiPada => $composableBuilder(
    column: $table.disetujuiPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> poItemsRefs(
    Expression<bool> Function($$PoItemsTableFilterComposer f) f,
  ) {
    final $$PoItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.poItems,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PoItemsTableFilterComposer(
            $db: $db,
            $table: $db.poItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> penerimaansRefs(
    Expression<bool> Function($$PenerimaansTableFilterComposer f) f,
  ) {
    final $$PenerimaansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableFilterComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchaseOrdersTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchaseOrdersTable> {
  $$PurchaseOrdersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noPo => $composableBuilder(
    column: $table.noPo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disetujuiOleh => $composableBuilder(
    column: $table.disetujuiOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get disetujuiPada => $composableBuilder(
    column: $table.disetujuiPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PurchaseOrdersTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchaseOrdersTable> {
  $$PurchaseOrdersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get noPo =>
      $composableBuilder(column: $table.noPo, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get disetujuiOleh => $composableBuilder(
    column: $table.disetujuiOleh,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get disetujuiPada => $composableBuilder(
    column: $table.disetujuiPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> poItemsRefs<T extends Object>(
    Expression<T> Function($$PoItemsTableAnnotationComposer a) f,
  ) {
    final $$PoItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.poItems,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PoItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.poItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> penerimaansRefs<T extends Object>(
    Expression<T> Function($$PenerimaansTableAnnotationComposer a) f,
  ) {
    final $$PenerimaansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.poId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchaseOrdersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchaseOrdersTable,
          PurchaseOrderRow,
          $$PurchaseOrdersTableFilterComposer,
          $$PurchaseOrdersTableOrderingComposer,
          $$PurchaseOrdersTableAnnotationComposer,
          $$PurchaseOrdersTableCreateCompanionBuilder,
          $$PurchaseOrdersTableUpdateCompanionBuilder,
          (PurchaseOrderRow, $$PurchaseOrdersTableReferences),
          PurchaseOrderRow,
          PrefetchHooks Function({
            bool supplierId,
            bool poItemsRefs,
            bool penerimaansRefs,
          })
        > {
  $$PurchaseOrdersTableTableManager(
    _$AppDatabase db,
    $PurchaseOrdersTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchaseOrdersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchaseOrdersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PurchaseOrdersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> noPo = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<DateTime> tanggal = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> disetujuiOleh = const Value.absent(),
                Value<DateTime?> disetujuiPada = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchaseOrdersCompanion(
                id: id,
                outletId: outletId,
                noPo: noPo,
                supplierId: supplierId,
                tanggal: tanggal,
                status: status,
                catatan: catatan,
                disetujuiOleh: disetujuiOleh,
                disetujuiPada: disetujuiPada,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String noPo,
                required String supplierId,
                required DateTime tanggal,
                Value<String> status = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> disetujuiOleh = const Value.absent(),
                Value<DateTime?> disetujuiPada = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PurchaseOrdersCompanion.insert(
                id: id,
                outletId: outletId,
                noPo: noPo,
                supplierId: supplierId,
                tanggal: tanggal,
                status: status,
                catatan: catatan,
                disetujuiOleh: disetujuiOleh,
                disetujuiPada: disetujuiPada,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PurchaseOrdersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                supplierId = false,
                poItemsRefs = false,
                penerimaansRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (poItemsRefs) db.poItems,
                    if (penerimaansRefs) db.penerimaans,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (supplierId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.supplierId,
                                    referencedTable:
                                        $$PurchaseOrdersTableReferences
                                            ._supplierIdTable(db),
                                    referencedColumn:
                                        $$PurchaseOrdersTableReferences
                                            ._supplierIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (poItemsRefs)
                        await $_getPrefetchedData<
                          PurchaseOrderRow,
                          $PurchaseOrdersTable,
                          PoItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$PurchaseOrdersTableReferences
                              ._poItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchaseOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).poItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.poId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (penerimaansRefs)
                        await $_getPrefetchedData<
                          PurchaseOrderRow,
                          $PurchaseOrdersTable,
                          PenerimaanRow
                        >(
                          currentTable: table,
                          referencedTable: $$PurchaseOrdersTableReferences
                              ._penerimaansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchaseOrdersTableReferences(
                                db,
                                table,
                                p0,
                              ).penerimaansRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.poId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PurchaseOrdersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchaseOrdersTable,
      PurchaseOrderRow,
      $$PurchaseOrdersTableFilterComposer,
      $$PurchaseOrdersTableOrderingComposer,
      $$PurchaseOrdersTableAnnotationComposer,
      $$PurchaseOrdersTableCreateCompanionBuilder,
      $$PurchaseOrdersTableUpdateCompanionBuilder,
      (PurchaseOrderRow, $$PurchaseOrdersTableReferences),
      PurchaseOrderRow,
      PrefetchHooks Function({
        bool supplierId,
        bool poItemsRefs,
        bool penerimaansRefs,
      })
    >;
typedef $$PoItemsTableCreateCompanionBuilder =
    PoItemsCompanion Function({
      required String id,
      required String outletId,
      required String poId,
      required String produkId,
      required int qtyBox,
      Value<int> isiPerBox,
      required int qtyStrip,
      Value<int> hargaPerkiraanSatuan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PoItemsTableUpdateCompanionBuilder =
    PoItemsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> poId,
      Value<String> produkId,
      Value<int> qtyBox,
      Value<int> isiPerBox,
      Value<int> qtyStrip,
      Value<int> hargaPerkiraanSatuan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PoItemsTableReferences
    extends BaseReferences<_$AppDatabase, $PoItemsTable, PoItemRow> {
  $$PoItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PurchaseOrdersTable _poIdTable(_$AppDatabase db) => db.purchaseOrders
      .createAlias($_aliasNameGenerator(db.poItems.poId, db.purchaseOrders.id));

  $$PurchaseOrdersTableProcessedTableManager get poId {
    final $_column = $_itemColumn<String>('po_id')!;

    final manager = $$PurchaseOrdersTableTableManager(
      $_db,
      $_db.purchaseOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_poIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProduksTable _produkIdTable(_$AppDatabase db) => db.produks
      .createAlias($_aliasNameGenerator(db.poItems.produkId, db.produks.id));

  $$ProduksTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<String>('produk_id')!;

    final manager = $$ProduksTableTableManager(
      $_db,
      $_db.produks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PoItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PoItemsTable> {
  $$PoItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qtyBox => $composableBuilder(
    column: $table.qtyBox,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get isiPerBox => $composableBuilder(
    column: $table.isiPerBox,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qtyStrip => $composableBuilder(
    column: $table.qtyStrip,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaPerkiraanSatuan => $composableBuilder(
    column: $table.hargaPerkiraanSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PurchaseOrdersTableFilterComposer get poId {
    final $$PurchaseOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableFilterComposer get produkId {
    final $$ProduksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableFilterComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PoItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PoItemsTable> {
  $$PoItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qtyBox => $composableBuilder(
    column: $table.qtyBox,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get isiPerBox => $composableBuilder(
    column: $table.isiPerBox,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qtyStrip => $composableBuilder(
    column: $table.qtyStrip,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaPerkiraanSatuan => $composableBuilder(
    column: $table.hargaPerkiraanSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PurchaseOrdersTableOrderingComposer get poId {
    final $$PurchaseOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableOrderingComposer get produkId {
    final $$ProduksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableOrderingComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PoItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PoItemsTable> {
  $$PoItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<int> get qtyBox =>
      $composableBuilder(column: $table.qtyBox, builder: (column) => column);

  GeneratedColumn<int> get isiPerBox =>
      $composableBuilder(column: $table.isiPerBox, builder: (column) => column);

  GeneratedColumn<int> get qtyStrip =>
      $composableBuilder(column: $table.qtyStrip, builder: (column) => column);

  GeneratedColumn<int> get hargaPerkiraanSatuan => $composableBuilder(
    column: $table.hargaPerkiraanSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$PurchaseOrdersTableAnnotationComposer get poId {
    final $$PurchaseOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableAnnotationComposer get produkId {
    final $$ProduksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableAnnotationComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PoItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PoItemsTable,
          PoItemRow,
          $$PoItemsTableFilterComposer,
          $$PoItemsTableOrderingComposer,
          $$PoItemsTableAnnotationComposer,
          $$PoItemsTableCreateCompanionBuilder,
          $$PoItemsTableUpdateCompanionBuilder,
          (PoItemRow, $$PoItemsTableReferences),
          PoItemRow,
          PrefetchHooks Function({bool poId, bool produkId})
        > {
  $$PoItemsTableTableManager(_$AppDatabase db, $PoItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PoItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PoItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PoItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> poId = const Value.absent(),
                Value<String> produkId = const Value.absent(),
                Value<int> qtyBox = const Value.absent(),
                Value<int> isiPerBox = const Value.absent(),
                Value<int> qtyStrip = const Value.absent(),
                Value<int> hargaPerkiraanSatuan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PoItemsCompanion(
                id: id,
                outletId: outletId,
                poId: poId,
                produkId: produkId,
                qtyBox: qtyBox,
                isiPerBox: isiPerBox,
                qtyStrip: qtyStrip,
                hargaPerkiraanSatuan: hargaPerkiraanSatuan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String poId,
                required String produkId,
                required int qtyBox,
                Value<int> isiPerBox = const Value.absent(),
                required int qtyStrip,
                Value<int> hargaPerkiraanSatuan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PoItemsCompanion.insert(
                id: id,
                outletId: outletId,
                poId: poId,
                produkId: produkId,
                qtyBox: qtyBox,
                isiPerBox: isiPerBox,
                qtyStrip: qtyStrip,
                hargaPerkiraanSatuan: hargaPerkiraanSatuan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PoItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({poId = false, produkId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (poId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.poId,
                                referencedTable: $$PoItemsTableReferences
                                    ._poIdTable(db),
                                referencedColumn: $$PoItemsTableReferences
                                    ._poIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (produkId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.produkId,
                                referencedTable: $$PoItemsTableReferences
                                    ._produkIdTable(db),
                                referencedColumn: $$PoItemsTableReferences
                                    ._produkIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PoItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PoItemsTable,
      PoItemRow,
      $$PoItemsTableFilterComposer,
      $$PoItemsTableOrderingComposer,
      $$PoItemsTableAnnotationComposer,
      $$PoItemsTableCreateCompanionBuilder,
      $$PoItemsTableUpdateCompanionBuilder,
      (PoItemRow, $$PoItemsTableReferences),
      PoItemRow,
      PrefetchHooks Function({bool poId, bool produkId})
    >;
typedef $$PenerimaansTableCreateCompanionBuilder =
    PenerimaansCompanion Function({
      required String id,
      required String outletId,
      required String supplierId,
      Value<String?> poId,
      required String noFaktur,
      required DateTime tglFaktur,
      required String jenisBayar,
      Value<DateTime?> jatuhTempo,
      Value<int> totalRupiah,
      Value<String?> fotoFakturUrl,
      Value<String?> catatan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PenerimaansTableUpdateCompanionBuilder =
    PenerimaansCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> supplierId,
      Value<String?> poId,
      Value<String> noFaktur,
      Value<DateTime> tglFaktur,
      Value<String> jenisBayar,
      Value<DateTime?> jatuhTempo,
      Value<int> totalRupiah,
      Value<String?> fotoFakturUrl,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PenerimaansTableReferences
    extends BaseReferences<_$AppDatabase, $PenerimaansTable, PenerimaanRow> {
  $$PenerimaansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliers.createAlias(
        $_aliasNameGenerator(db.penerimaans.supplierId, db.suppliers.id),
      );

  $$SuppliersTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PurchaseOrdersTable _poIdTable(_$AppDatabase db) =>
      db.purchaseOrders.createAlias(
        $_aliasNameGenerator(db.penerimaans.poId, db.purchaseOrders.id),
      );

  $$PurchaseOrdersTableProcessedTableManager? get poId {
    final $_column = $_itemColumn<String>('po_id');
    if ($_column == null) return null;
    final manager = $$PurchaseOrdersTableTableManager(
      $_db,
      $_db.purchaseOrders,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_poIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PenerimaanItemsTable, List<PenerimaanItemRow>>
  _penerimaanItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penerimaanItems,
    aliasName: $_aliasNameGenerator(
      db.penerimaans.id,
      db.penerimaanItems.penerimaanId,
    ),
  );

  $$PenerimaanItemsTableProcessedTableManager get penerimaanItemsRefs {
    final manager = $$PenerimaanItemsTableTableManager(
      $_db,
      $_db.penerimaanItems,
    ).filter((f) => f.penerimaanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _penerimaanItemsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HutangsTable, List<HutangRow>> _hutangsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.hutangs,
    aliasName: $_aliasNameGenerator(db.penerimaans.id, db.hutangs.penerimaanId),
  );

  $$HutangsTableProcessedTableManager get hutangsRefs {
    final manager = $$HutangsTableTableManager(
      $_db,
      $_db.hutangs,
    ).filter((f) => f.penerimaanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_hutangsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PenerimaansTableFilterComposer
    extends Composer<_$AppDatabase, $PenerimaansTable> {
  $$PenerimaansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noFaktur => $composableBuilder(
    column: $table.noFaktur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tglFaktur => $composableBuilder(
    column: $table.tglFaktur,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenisBayar => $composableBuilder(
    column: $table.jenisBayar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get totalRupiah => $composableBuilder(
    column: $table.totalRupiah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoFakturUrl => $composableBuilder(
    column: $table.fotoFakturUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseOrdersTableFilterComposer get poId {
    final $$PurchaseOrdersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableFilterComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> penerimaanItemsRefs(
    Expression<bool> Function($$PenerimaanItemsTableFilterComposer f) f,
  ) {
    final $$PenerimaanItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaanItems,
      getReferencedColumn: (t) => t.penerimaanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaanItemsTableFilterComposer(
            $db: $db,
            $table: $db.penerimaanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hutangsRefs(
    Expression<bool> Function($$HutangsTableFilterComposer f) f,
  ) {
    final $$HutangsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.penerimaanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableFilterComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PenerimaansTableOrderingComposer
    extends Composer<_$AppDatabase, $PenerimaansTable> {
  $$PenerimaansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noFaktur => $composableBuilder(
    column: $table.noFaktur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tglFaktur => $composableBuilder(
    column: $table.tglFaktur,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenisBayar => $composableBuilder(
    column: $table.jenisBayar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalRupiah => $composableBuilder(
    column: $table.totalRupiah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoFakturUrl => $composableBuilder(
    column: $table.fotoFakturUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseOrdersTableOrderingComposer get poId {
    final $$PurchaseOrdersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableOrderingComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenerimaansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PenerimaansTable> {
  $$PenerimaansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get noFaktur =>
      $composableBuilder(column: $table.noFaktur, builder: (column) => column);

  GeneratedColumn<DateTime> get tglFaktur =>
      $composableBuilder(column: $table.tglFaktur, builder: (column) => column);

  GeneratedColumn<String> get jenisBayar => $composableBuilder(
    column: $table.jenisBayar,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => column,
  );

  GeneratedColumn<int> get totalRupiah => $composableBuilder(
    column: $table.totalRupiah,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fotoFakturUrl => $composableBuilder(
    column: $table.fotoFakturUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchaseOrdersTableAnnotationComposer get poId {
    final $$PurchaseOrdersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.poId,
      referencedTable: $db.purchaseOrders,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchaseOrdersTableAnnotationComposer(
            $db: $db,
            $table: $db.purchaseOrders,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> penerimaanItemsRefs<T extends Object>(
    Expression<T> Function($$PenerimaanItemsTableAnnotationComposer a) f,
  ) {
    final $$PenerimaanItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penerimaanItems,
      getReferencedColumn: (t) => t.penerimaanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaanItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hutangsRefs<T extends Object>(
    Expression<T> Function($$HutangsTableAnnotationComposer a) f,
  ) {
    final $$HutangsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.penerimaanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableAnnotationComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PenerimaansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PenerimaansTable,
          PenerimaanRow,
          $$PenerimaansTableFilterComposer,
          $$PenerimaansTableOrderingComposer,
          $$PenerimaansTableAnnotationComposer,
          $$PenerimaansTableCreateCompanionBuilder,
          $$PenerimaansTableUpdateCompanionBuilder,
          (PenerimaanRow, $$PenerimaansTableReferences),
          PenerimaanRow,
          PrefetchHooks Function({
            bool supplierId,
            bool poId,
            bool penerimaanItemsRefs,
            bool hutangsRefs,
          })
        > {
  $$PenerimaansTableTableManager(_$AppDatabase db, $PenerimaansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PenerimaansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PenerimaansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PenerimaansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<String?> poId = const Value.absent(),
                Value<String> noFaktur = const Value.absent(),
                Value<DateTime> tglFaktur = const Value.absent(),
                Value<String> jenisBayar = const Value.absent(),
                Value<DateTime?> jatuhTempo = const Value.absent(),
                Value<int> totalRupiah = const Value.absent(),
                Value<String?> fotoFakturUrl = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenerimaansCompanion(
                id: id,
                outletId: outletId,
                supplierId: supplierId,
                poId: poId,
                noFaktur: noFaktur,
                tglFaktur: tglFaktur,
                jenisBayar: jenisBayar,
                jatuhTempo: jatuhTempo,
                totalRupiah: totalRupiah,
                fotoFakturUrl: fotoFakturUrl,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String supplierId,
                Value<String?> poId = const Value.absent(),
                required String noFaktur,
                required DateTime tglFaktur,
                required String jenisBayar,
                Value<DateTime?> jatuhTempo = const Value.absent(),
                Value<int> totalRupiah = const Value.absent(),
                Value<String?> fotoFakturUrl = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenerimaansCompanion.insert(
                id: id,
                outletId: outletId,
                supplierId: supplierId,
                poId: poId,
                noFaktur: noFaktur,
                tglFaktur: tglFaktur,
                jenisBayar: jenisBayar,
                jatuhTempo: jatuhTempo,
                totalRupiah: totalRupiah,
                fotoFakturUrl: fotoFakturUrl,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PenerimaansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                supplierId = false,
                poId = false,
                penerimaanItemsRefs = false,
                hutangsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (penerimaanItemsRefs) db.penerimaanItems,
                    if (hutangsRefs) db.hutangs,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (supplierId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.supplierId,
                                    referencedTable:
                                        $$PenerimaansTableReferences
                                            ._supplierIdTable(db),
                                    referencedColumn:
                                        $$PenerimaansTableReferences
                                            ._supplierIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (poId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.poId,
                                    referencedTable:
                                        $$PenerimaansTableReferences._poIdTable(
                                          db,
                                        ),
                                    referencedColumn:
                                        $$PenerimaansTableReferences
                                            ._poIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (penerimaanItemsRefs)
                        await $_getPrefetchedData<
                          PenerimaanRow,
                          $PenerimaansTable,
                          PenerimaanItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$PenerimaansTableReferences
                              ._penerimaanItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PenerimaansTableReferences(
                                db,
                                table,
                                p0,
                              ).penerimaanItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.penerimaanId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (hutangsRefs)
                        await $_getPrefetchedData<
                          PenerimaanRow,
                          $PenerimaansTable,
                          HutangRow
                        >(
                          currentTable: table,
                          referencedTable: $$PenerimaansTableReferences
                              ._hutangsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PenerimaansTableReferences(
                                db,
                                table,
                                p0,
                              ).hutangsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.penerimaanId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PenerimaansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PenerimaansTable,
      PenerimaanRow,
      $$PenerimaansTableFilterComposer,
      $$PenerimaansTableOrderingComposer,
      $$PenerimaansTableAnnotationComposer,
      $$PenerimaansTableCreateCompanionBuilder,
      $$PenerimaansTableUpdateCompanionBuilder,
      (PenerimaanRow, $$PenerimaansTableReferences),
      PenerimaanRow,
      PrefetchHooks Function({
        bool supplierId,
        bool poId,
        bool penerimaanItemsRefs,
        bool hutangsRefs,
      })
    >;
typedef $$PenerimaanItemsTableCreateCompanionBuilder =
    PenerimaanItemsCompanion Function({
      required String id,
      required String outletId,
      required String penerimaanId,
      required String produkId,
      Value<String?> batchId,
      required String noBatch,
      required DateTime tglEd,
      required int qty,
      required int hargaBeliPerSatuan,
      required int subtotal,
      Value<String?> selisihCatatan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PenerimaanItemsTableUpdateCompanionBuilder =
    PenerimaanItemsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> penerimaanId,
      Value<String> produkId,
      Value<String?> batchId,
      Value<String> noBatch,
      Value<DateTime> tglEd,
      Value<int> qty,
      Value<int> hargaBeliPerSatuan,
      Value<int> subtotal,
      Value<String?> selisihCatatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PenerimaanItemsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $PenerimaanItemsTable,
          PenerimaanItemRow
        > {
  $$PenerimaanItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PenerimaansTable _penerimaanIdTable(_$AppDatabase db) =>
      db.penerimaans.createAlias(
        $_aliasNameGenerator(
          db.penerimaanItems.penerimaanId,
          db.penerimaans.id,
        ),
      );

  $$PenerimaansTableProcessedTableManager get penerimaanId {
    final $_column = $_itemColumn<String>('penerimaan_id')!;

    final manager = $$PenerimaansTableTableManager(
      $_db,
      $_db.penerimaans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_penerimaanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProduksTable _produkIdTable(_$AppDatabase db) =>
      db.produks.createAlias(
        $_aliasNameGenerator(db.penerimaanItems.produkId, db.produks.id),
      );

  $$ProduksTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<String>('produk_id')!;

    final manager = $$ProduksTableTableManager(
      $_db,
      $_db.produks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BatchsTable _batchIdTable(_$AppDatabase db) => db.batchs.createAlias(
    $_aliasNameGenerator(db.penerimaanItems.batchId, db.batchs.id),
  );

  $$BatchsTableProcessedTableManager? get batchId {
    final $_column = $_itemColumn<String>('batch_id');
    if ($_column == null) return null;
    final manager = $$BatchsTableTableManager(
      $_db,
      $_db.batchs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PenerimaanItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PenerimaanItemsTable> {
  $$PenerimaanItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noBatch => $composableBuilder(
    column: $table.noBatch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tglEd => $composableBuilder(
    column: $table.tglEd,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaBeliPerSatuan => $composableBuilder(
    column: $table.hargaBeliPerSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get selisihCatatan => $composableBuilder(
    column: $table.selisihCatatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PenerimaansTableFilterComposer get penerimaanId {
    final $$PenerimaansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penerimaanId,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableFilterComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableFilterComposer get produkId {
    final $$ProduksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableFilterComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableFilterComposer get batchId {
    final $$BatchsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableFilterComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenerimaanItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PenerimaanItemsTable> {
  $$PenerimaanItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noBatch => $composableBuilder(
    column: $table.noBatch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tglEd => $composableBuilder(
    column: $table.tglEd,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaBeliPerSatuan => $composableBuilder(
    column: $table.hargaBeliPerSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get selisihCatatan => $composableBuilder(
    column: $table.selisihCatatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PenerimaansTableOrderingComposer get penerimaanId {
    final $$PenerimaansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penerimaanId,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableOrderingComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableOrderingComposer get produkId {
    final $$ProduksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableOrderingComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableOrderingComposer get batchId {
    final $$BatchsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableOrderingComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenerimaanItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PenerimaanItemsTable> {
  $$PenerimaanItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get noBatch =>
      $composableBuilder(column: $table.noBatch, builder: (column) => column);

  GeneratedColumn<DateTime> get tglEd =>
      $composableBuilder(column: $table.tglEd, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<int> get hargaBeliPerSatuan => $composableBuilder(
    column: $table.hargaBeliPerSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<String> get selisihCatatan => $composableBuilder(
    column: $table.selisihCatatan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$PenerimaansTableAnnotationComposer get penerimaanId {
    final $$PenerimaansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penerimaanId,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableAnnotationComposer get produkId {
    final $$ProduksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableAnnotationComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableAnnotationComposer get batchId {
    final $$BatchsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableAnnotationComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenerimaanItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PenerimaanItemsTable,
          PenerimaanItemRow,
          $$PenerimaanItemsTableFilterComposer,
          $$PenerimaanItemsTableOrderingComposer,
          $$PenerimaanItemsTableAnnotationComposer,
          $$PenerimaanItemsTableCreateCompanionBuilder,
          $$PenerimaanItemsTableUpdateCompanionBuilder,
          (PenerimaanItemRow, $$PenerimaanItemsTableReferences),
          PenerimaanItemRow,
          PrefetchHooks Function({
            bool penerimaanId,
            bool produkId,
            bool batchId,
          })
        > {
  $$PenerimaanItemsTableTableManager(
    _$AppDatabase db,
    $PenerimaanItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PenerimaanItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PenerimaanItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PenerimaanItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> penerimaanId = const Value.absent(),
                Value<String> produkId = const Value.absent(),
                Value<String?> batchId = const Value.absent(),
                Value<String> noBatch = const Value.absent(),
                Value<DateTime> tglEd = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<int> hargaBeliPerSatuan = const Value.absent(),
                Value<int> subtotal = const Value.absent(),
                Value<String?> selisihCatatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenerimaanItemsCompanion(
                id: id,
                outletId: outletId,
                penerimaanId: penerimaanId,
                produkId: produkId,
                batchId: batchId,
                noBatch: noBatch,
                tglEd: tglEd,
                qty: qty,
                hargaBeliPerSatuan: hargaBeliPerSatuan,
                subtotal: subtotal,
                selisihCatatan: selisihCatatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String penerimaanId,
                required String produkId,
                Value<String?> batchId = const Value.absent(),
                required String noBatch,
                required DateTime tglEd,
                required int qty,
                required int hargaBeliPerSatuan,
                required int subtotal,
                Value<String?> selisihCatatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenerimaanItemsCompanion.insert(
                id: id,
                outletId: outletId,
                penerimaanId: penerimaanId,
                produkId: produkId,
                batchId: batchId,
                noBatch: noBatch,
                tglEd: tglEd,
                qty: qty,
                hargaBeliPerSatuan: hargaBeliPerSatuan,
                subtotal: subtotal,
                selisihCatatan: selisihCatatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PenerimaanItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({penerimaanId = false, produkId = false, batchId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (penerimaanId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.penerimaanId,
                                    referencedTable:
                                        $$PenerimaanItemsTableReferences
                                            ._penerimaanIdTable(db),
                                    referencedColumn:
                                        $$PenerimaanItemsTableReferences
                                            ._penerimaanIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (produkId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.produkId,
                                    referencedTable:
                                        $$PenerimaanItemsTableReferences
                                            ._produkIdTable(db),
                                    referencedColumn:
                                        $$PenerimaanItemsTableReferences
                                            ._produkIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (batchId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.batchId,
                                    referencedTable:
                                        $$PenerimaanItemsTableReferences
                                            ._batchIdTable(db),
                                    referencedColumn:
                                        $$PenerimaanItemsTableReferences
                                            ._batchIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PenerimaanItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PenerimaanItemsTable,
      PenerimaanItemRow,
      $$PenerimaanItemsTableFilterComposer,
      $$PenerimaanItemsTableOrderingComposer,
      $$PenerimaanItemsTableAnnotationComposer,
      $$PenerimaanItemsTableCreateCompanionBuilder,
      $$PenerimaanItemsTableUpdateCompanionBuilder,
      (PenerimaanItemRow, $$PenerimaanItemsTableReferences),
      PenerimaanItemRow,
      PrefetchHooks Function({bool penerimaanId, bool produkId, bool batchId})
    >;
typedef $$HutangsTableCreateCompanionBuilder =
    HutangsCompanion Function({
      required String id,
      required String outletId,
      required String penerimaanId,
      required String supplierId,
      required int total,
      required DateTime jatuhTempo,
      Value<String> status,
      Value<DateTime?> tglLunas,
      Value<String?> buktiUrl,
      Value<String?> catatan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$HutangsTableUpdateCompanionBuilder =
    HutangsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> penerimaanId,
      Value<String> supplierId,
      Value<int> total,
      Value<DateTime> jatuhTempo,
      Value<String> status,
      Value<DateTime?> tglLunas,
      Value<String?> buktiUrl,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$HutangsTableReferences
    extends BaseReferences<_$AppDatabase, $HutangsTable, HutangRow> {
  $$HutangsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PenerimaansTable _penerimaanIdTable(_$AppDatabase db) =>
      db.penerimaans.createAlias(
        $_aliasNameGenerator(db.hutangs.penerimaanId, db.penerimaans.id),
      );

  $$PenerimaansTableProcessedTableManager get penerimaanId {
    final $_column = $_itemColumn<String>('penerimaan_id')!;

    final manager = $$PenerimaansTableTableManager(
      $_db,
      $_db.penerimaans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_penerimaanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $SuppliersTable _supplierIdTable(_$AppDatabase db) =>
      db.suppliers.createAlias(
        $_aliasNameGenerator(db.hutangs.supplierId, db.suppliers.id),
      );

  $$SuppliersTableProcessedTableManager get supplierId {
    final $_column = $_itemColumn<String>('supplier_id')!;

    final manager = $$SuppliersTableTableManager(
      $_db,
      $_db.suppliers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplierIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PengeluaransTable, List<PengeluaranRow>>
  _pengeluaransRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pengeluarans,
    aliasName: $_aliasNameGenerator(db.hutangs.id, db.pengeluarans.hutangId),
  );

  $$PengeluaransTableProcessedTableManager get pengeluaransRefs {
    final manager = $$PengeluaransTableTableManager(
      $_db,
      $_db.pengeluarans,
    ).filter((f) => f.hutangId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pengeluaransRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HutangsTableFilterComposer
    extends Composer<_$AppDatabase, $HutangsTable> {
  $$HutangsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tglLunas => $composableBuilder(
    column: $table.tglLunas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get buktiUrl => $composableBuilder(
    column: $table.buktiUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PenerimaansTableFilterComposer get penerimaanId {
    final $$PenerimaansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penerimaanId,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableFilterComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableFilterComposer get supplierId {
    final $$SuppliersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableFilterComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> pengeluaransRefs(
    Expression<bool> Function($$PengeluaransTableFilterComposer f) f,
  ) {
    final $$PengeluaransTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pengeluarans,
      getReferencedColumn: (t) => t.hutangId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PengeluaransTableFilterComposer(
            $db: $db,
            $table: $db.pengeluarans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HutangsTableOrderingComposer
    extends Composer<_$AppDatabase, $HutangsTable> {
  $$HutangsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tglLunas => $composableBuilder(
    column: $table.tglLunas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get buktiUrl => $composableBuilder(
    column: $table.buktiUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PenerimaansTableOrderingComposer get penerimaanId {
    final $$PenerimaansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penerimaanId,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableOrderingComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableOrderingComposer get supplierId {
    final $$SuppliersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableOrderingComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HutangsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HutangsTable> {
  $$HutangsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<DateTime> get jatuhTempo => $composableBuilder(
    column: $table.jatuhTempo,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get tglLunas =>
      $composableBuilder(column: $table.tglLunas, builder: (column) => column);

  GeneratedColumn<String> get buktiUrl =>
      $composableBuilder(column: $table.buktiUrl, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$PenerimaansTableAnnotationComposer get penerimaanId {
    final $$PenerimaansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penerimaanId,
      referencedTable: $db.penerimaans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenerimaansTableAnnotationComposer(
            $db: $db,
            $table: $db.penerimaans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$SuppliersTableAnnotationComposer get supplierId {
    final $$SuppliersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplierId,
      referencedTable: $db.suppliers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SuppliersTableAnnotationComposer(
            $db: $db,
            $table: $db.suppliers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> pengeluaransRefs<T extends Object>(
    Expression<T> Function($$PengeluaransTableAnnotationComposer a) f,
  ) {
    final $$PengeluaransTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pengeluarans,
      getReferencedColumn: (t) => t.hutangId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PengeluaransTableAnnotationComposer(
            $db: $db,
            $table: $db.pengeluarans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HutangsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HutangsTable,
          HutangRow,
          $$HutangsTableFilterComposer,
          $$HutangsTableOrderingComposer,
          $$HutangsTableAnnotationComposer,
          $$HutangsTableCreateCompanionBuilder,
          $$HutangsTableUpdateCompanionBuilder,
          (HutangRow, $$HutangsTableReferences),
          HutangRow,
          PrefetchHooks Function({
            bool penerimaanId,
            bool supplierId,
            bool pengeluaransRefs,
          })
        > {
  $$HutangsTableTableManager(_$AppDatabase db, $HutangsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HutangsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HutangsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HutangsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> penerimaanId = const Value.absent(),
                Value<String> supplierId = const Value.absent(),
                Value<int> total = const Value.absent(),
                Value<DateTime> jatuhTempo = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> tglLunas = const Value.absent(),
                Value<String?> buktiUrl = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HutangsCompanion(
                id: id,
                outletId: outletId,
                penerimaanId: penerimaanId,
                supplierId: supplierId,
                total: total,
                jatuhTempo: jatuhTempo,
                status: status,
                tglLunas: tglLunas,
                buktiUrl: buktiUrl,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String penerimaanId,
                required String supplierId,
                required int total,
                required DateTime jatuhTempo,
                Value<String> status = const Value.absent(),
                Value<DateTime?> tglLunas = const Value.absent(),
                Value<String?> buktiUrl = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HutangsCompanion.insert(
                id: id,
                outletId: outletId,
                penerimaanId: penerimaanId,
                supplierId: supplierId,
                total: total,
                jatuhTempo: jatuhTempo,
                status: status,
                tglLunas: tglLunas,
                buktiUrl: buktiUrl,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$HutangsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                penerimaanId = false,
                supplierId = false,
                pengeluaransRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (pengeluaransRefs) db.pengeluarans,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (penerimaanId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.penerimaanId,
                                    referencedTable: $$HutangsTableReferences
                                        ._penerimaanIdTable(db),
                                    referencedColumn: $$HutangsTableReferences
                                        ._penerimaanIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }
                        if (supplierId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.supplierId,
                                    referencedTable: $$HutangsTableReferences
                                        ._supplierIdTable(db),
                                    referencedColumn: $$HutangsTableReferences
                                        ._supplierIdTable(db)
                                        .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (pengeluaransRefs)
                        await $_getPrefetchedData<
                          HutangRow,
                          $HutangsTable,
                          PengeluaranRow
                        >(
                          currentTable: table,
                          referencedTable: $$HutangsTableReferences
                              ._pengeluaransRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HutangsTableReferences(
                                db,
                                table,
                                p0,
                              ).pengeluaransRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.hutangId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HutangsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HutangsTable,
      HutangRow,
      $$HutangsTableFilterComposer,
      $$HutangsTableOrderingComposer,
      $$HutangsTableAnnotationComposer,
      $$HutangsTableCreateCompanionBuilder,
      $$HutangsTableUpdateCompanionBuilder,
      (HutangRow, $$HutangsTableReferences),
      HutangRow,
      PrefetchHooks Function({
        bool penerimaanId,
        bool supplierId,
        bool pengeluaransRefs,
      })
    >;
typedef $$ShiftsTableCreateCompanionBuilder =
    ShiftsCompanion Function({
      required String id,
      required String outletId,
      required String penggunaBuka,
      required DateTime waktuBuka,
      required int modalAwal,
      Value<String?> penggunaTutup,
      Value<DateTime?> waktuTutup,
      Value<int?> kasFisik,
      Value<int?> kasSeharusnya,
      Value<int> setoran,
      Value<int?> selisih,
      Value<String?> diterimaOleh,
      Value<String?> keterangan,
      Value<String> status,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ShiftsTableUpdateCompanionBuilder =
    ShiftsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> penggunaBuka,
      Value<DateTime> waktuBuka,
      Value<int> modalAwal,
      Value<String?> penggunaTutup,
      Value<DateTime?> waktuTutup,
      Value<int?> kasFisik,
      Value<int?> kasSeharusnya,
      Value<int> setoran,
      Value<int?> selisih,
      Value<String?> diterimaOleh,
      Value<String?> keterangan,
      Value<String> status,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$ShiftsTableReferences
    extends BaseReferences<_$AppDatabase, $ShiftsTable, ShiftRow> {
  $$ShiftsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PenjualansTable, List<PenjualanRow>>
  _penjualansRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penjualans,
    aliasName: $_aliasNameGenerator(db.shifts.id, db.penjualans.shiftId),
  );

  $$PenjualansTableProcessedTableManager get penjualansRefs {
    final manager = $$PenjualansTableTableManager(
      $_db,
      $_db.penjualans,
    ).filter((f) => f.shiftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_penjualansRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$PengeluaransTable, List<PengeluaranRow>>
  _pengeluaransRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.pengeluarans,
    aliasName: $_aliasNameGenerator(db.shifts.id, db.pengeluarans.shiftId),
  );

  $$PengeluaransTableProcessedTableManager get pengeluaransRefs {
    final manager = $$PengeluaransTableTableManager(
      $_db,
      $_db.pengeluarans,
    ).filter((f) => f.shiftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pengeluaransRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ShiftsTableFilterComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penggunaBuka => $composableBuilder(
    column: $table.penggunaBuka,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waktuBuka => $composableBuilder(
    column: $table.waktuBuka,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get modalAwal => $composableBuilder(
    column: $table.modalAwal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penggunaTutup => $composableBuilder(
    column: $table.penggunaTutup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waktuTutup => $composableBuilder(
    column: $table.waktuTutup,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kasFisik => $composableBuilder(
    column: $table.kasFisik,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kasSeharusnya => $composableBuilder(
    column: $table.kasSeharusnya,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setoran => $composableBuilder(
    column: $table.setoran,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selisih => $composableBuilder(
    column: $table.selisih,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diterimaOleh => $composableBuilder(
    column: $table.diterimaOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> penjualansRefs(
    Expression<bool> Function($$PenjualansTableFilterComposer f) f,
  ) {
    final $$PenjualansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableFilterComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> pengeluaransRefs(
    Expression<bool> Function($$PengeluaransTableFilterComposer f) f,
  ) {
    final $$PengeluaransTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pengeluarans,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PengeluaransTableFilterComposer(
            $db: $db,
            $table: $db.pengeluarans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ShiftsTableOrderingComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penggunaBuka => $composableBuilder(
    column: $table.penggunaBuka,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waktuBuka => $composableBuilder(
    column: $table.waktuBuka,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get modalAwal => $composableBuilder(
    column: $table.modalAwal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penggunaTutup => $composableBuilder(
    column: $table.penggunaTutup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waktuTutup => $composableBuilder(
    column: $table.waktuTutup,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kasFisik => $composableBuilder(
    column: $table.kasFisik,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kasSeharusnya => $composableBuilder(
    column: $table.kasSeharusnya,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setoran => $composableBuilder(
    column: $table.setoran,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selisih => $composableBuilder(
    column: $table.selisih,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diterimaOleh => $composableBuilder(
    column: $table.diterimaOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ShiftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ShiftsTable> {
  $$ShiftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get penggunaBuka => $composableBuilder(
    column: $table.penggunaBuka,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get waktuBuka =>
      $composableBuilder(column: $table.waktuBuka, builder: (column) => column);

  GeneratedColumn<int> get modalAwal =>
      $composableBuilder(column: $table.modalAwal, builder: (column) => column);

  GeneratedColumn<String> get penggunaTutup => $composableBuilder(
    column: $table.penggunaTutup,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get waktuTutup => $composableBuilder(
    column: $table.waktuTutup,
    builder: (column) => column,
  );

  GeneratedColumn<int> get kasFisik =>
      $composableBuilder(column: $table.kasFisik, builder: (column) => column);

  GeneratedColumn<int> get kasSeharusnya => $composableBuilder(
    column: $table.kasSeharusnya,
    builder: (column) => column,
  );

  GeneratedColumn<int> get setoran =>
      $composableBuilder(column: $table.setoran, builder: (column) => column);

  GeneratedColumn<int> get selisih =>
      $composableBuilder(column: $table.selisih, builder: (column) => column);

  GeneratedColumn<String> get diterimaOleh => $composableBuilder(
    column: $table.diterimaOleh,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> penjualansRefs<T extends Object>(
    Expression<T> Function($$PenjualansTableAnnotationComposer a) f,
  ) {
    final $$PenjualansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableAnnotationComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> pengeluaransRefs<T extends Object>(
    Expression<T> Function($$PengeluaransTableAnnotationComposer a) f,
  ) {
    final $$PengeluaransTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pengeluarans,
      getReferencedColumn: (t) => t.shiftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PengeluaransTableAnnotationComposer(
            $db: $db,
            $table: $db.pengeluarans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ShiftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ShiftsTable,
          ShiftRow,
          $$ShiftsTableFilterComposer,
          $$ShiftsTableOrderingComposer,
          $$ShiftsTableAnnotationComposer,
          $$ShiftsTableCreateCompanionBuilder,
          $$ShiftsTableUpdateCompanionBuilder,
          (ShiftRow, $$ShiftsTableReferences),
          ShiftRow,
          PrefetchHooks Function({bool penjualansRefs, bool pengeluaransRefs})
        > {
  $$ShiftsTableTableManager(_$AppDatabase db, $ShiftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ShiftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ShiftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ShiftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> penggunaBuka = const Value.absent(),
                Value<DateTime> waktuBuka = const Value.absent(),
                Value<int> modalAwal = const Value.absent(),
                Value<String?> penggunaTutup = const Value.absent(),
                Value<DateTime?> waktuTutup = const Value.absent(),
                Value<int?> kasFisik = const Value.absent(),
                Value<int?> kasSeharusnya = const Value.absent(),
                Value<int> setoran = const Value.absent(),
                Value<int?> selisih = const Value.absent(),
                Value<String?> diterimaOleh = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion(
                id: id,
                outletId: outletId,
                penggunaBuka: penggunaBuka,
                waktuBuka: waktuBuka,
                modalAwal: modalAwal,
                penggunaTutup: penggunaTutup,
                waktuTutup: waktuTutup,
                kasFisik: kasFisik,
                kasSeharusnya: kasSeharusnya,
                setoran: setoran,
                selisih: selisih,
                diterimaOleh: diterimaOleh,
                keterangan: keterangan,
                status: status,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String penggunaBuka,
                required DateTime waktuBuka,
                required int modalAwal,
                Value<String?> penggunaTutup = const Value.absent(),
                Value<DateTime?> waktuTutup = const Value.absent(),
                Value<int?> kasFisik = const Value.absent(),
                Value<int?> kasSeharusnya = const Value.absent(),
                Value<int> setoran = const Value.absent(),
                Value<int?> selisih = const Value.absent(),
                Value<String?> diterimaOleh = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ShiftsCompanion.insert(
                id: id,
                outletId: outletId,
                penggunaBuka: penggunaBuka,
                waktuBuka: waktuBuka,
                modalAwal: modalAwal,
                penggunaTutup: penggunaTutup,
                waktuTutup: waktuTutup,
                kasFisik: kasFisik,
                kasSeharusnya: kasSeharusnya,
                setoran: setoran,
                selisih: selisih,
                diterimaOleh: diterimaOleh,
                keterangan: keterangan,
                status: status,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ShiftsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback:
              ({penjualansRefs = false, pengeluaransRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (penjualansRefs) db.penjualans,
                    if (pengeluaransRefs) db.pengeluarans,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (penjualansRefs)
                        await $_getPrefetchedData<
                          ShiftRow,
                          $ShiftsTable,
                          PenjualanRow
                        >(
                          currentTable: table,
                          referencedTable: $$ShiftsTableReferences
                              ._penjualansRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).penjualansRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.shiftId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (pengeluaransRefs)
                        await $_getPrefetchedData<
                          ShiftRow,
                          $ShiftsTable,
                          PengeluaranRow
                        >(
                          currentTable: table,
                          referencedTable: $$ShiftsTableReferences
                              ._pengeluaransRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ShiftsTableReferences(
                                db,
                                table,
                                p0,
                              ).pengeluaransRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.shiftId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ShiftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ShiftsTable,
      ShiftRow,
      $$ShiftsTableFilterComposer,
      $$ShiftsTableOrderingComposer,
      $$ShiftsTableAnnotationComposer,
      $$ShiftsTableCreateCompanionBuilder,
      $$ShiftsTableUpdateCompanionBuilder,
      (ShiftRow, $$ShiftsTableReferences),
      ShiftRow,
      PrefetchHooks Function({bool penjualansRefs, bool pengeluaransRefs})
    >;
typedef $$PenjualansTableCreateCompanionBuilder =
    PenjualansCompanion Function({
      required String id,
      required String outletId,
      required String shiftId,
      required String noStruk,
      required DateTime waktu,
      required int subtotal,
      Value<int> diskonPersen,
      Value<int> diskonRupiah,
      required int total,
      required String metode,
      required int dibayar,
      Value<int> kembali,
      Value<String> status,
      Value<String?> batalRefId,
      Value<String?> catatan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PenjualansTableUpdateCompanionBuilder =
    PenjualansCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> shiftId,
      Value<String> noStruk,
      Value<DateTime> waktu,
      Value<int> subtotal,
      Value<int> diskonPersen,
      Value<int> diskonRupiah,
      Value<int> total,
      Value<String> metode,
      Value<int> dibayar,
      Value<int> kembali,
      Value<String> status,
      Value<String?> batalRefId,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PenjualansTableReferences
    extends BaseReferences<_$AppDatabase, $PenjualansTable, PenjualanRow> {
  $$PenjualansTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ShiftsTable _shiftIdTable(_$AppDatabase db) => db.shifts.createAlias(
    $_aliasNameGenerator(db.penjualans.shiftId, db.shifts.id),
  );

  $$ShiftsTableProcessedTableManager get shiftId {
    final $_column = $_itemColumn<String>('shift_id')!;

    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$PenjualanItemsTable, List<PenjualanItemRow>>
  _penjualanItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.penjualanItems,
    aliasName: $_aliasNameGenerator(
      db.penjualans.id,
      db.penjualanItems.penjualanId,
    ),
  );

  $$PenjualanItemsTableProcessedTableManager get penjualanItemsRefs {
    final manager = $$PenjualanItemsTableTableManager(
      $_db,
      $_db.penjualanItems,
    ).filter((f) => f.penjualanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_penjualanItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ResepsTable, List<ResepRow>> _resepsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reseps,
    aliasName: $_aliasNameGenerator(db.penjualans.id, db.reseps.penjualanId),
  );

  $$ResepsTableProcessedTableManager get resepsRefs {
    final manager = $$ResepsTableTableManager(
      $_db,
      $_db.reseps,
    ).filter((f) => f.penjualanId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_resepsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PenjualansTableFilterComposer
    extends Composer<_$AppDatabase, $PenjualansTable> {
  $$PenjualansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get noStruk => $composableBuilder(
    column: $table.noStruk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diskonPersen => $composableBuilder(
    column: $table.diskonPersen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diskonRupiah => $composableBuilder(
    column: $table.diskonRupiah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metode => $composableBuilder(
    column: $table.metode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dibayar => $composableBuilder(
    column: $table.dibayar,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get kembali => $composableBuilder(
    column: $table.kembali,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get batalRefId => $composableBuilder(
    column: $table.batalRefId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ShiftsTableFilterComposer get shiftId {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> penjualanItemsRefs(
    Expression<bool> Function($$PenjualanItemsTableFilterComposer f) f,
  ) {
    final $$PenjualanItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualanItems,
      getReferencedColumn: (t) => t.penjualanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualanItemsTableFilterComposer(
            $db: $db,
            $table: $db.penjualanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> resepsRefs(
    Expression<bool> Function($$ResepsTableFilterComposer f) f,
  ) {
    final $$ResepsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reseps,
      getReferencedColumn: (t) => t.penjualanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResepsTableFilterComposer(
            $db: $db,
            $table: $db.reseps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PenjualansTableOrderingComposer
    extends Composer<_$AppDatabase, $PenjualansTable> {
  $$PenjualansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get noStruk => $composableBuilder(
    column: $table.noStruk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diskonPersen => $composableBuilder(
    column: $table.diskonPersen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diskonRupiah => $composableBuilder(
    column: $table.diskonRupiah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metode => $composableBuilder(
    column: $table.metode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dibayar => $composableBuilder(
    column: $table.dibayar,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get kembali => $composableBuilder(
    column: $table.kembali,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get batalRefId => $composableBuilder(
    column: $table.batalRefId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShiftsTableOrderingComposer get shiftId {
    final $$ShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenjualansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PenjualansTable> {
  $$PenjualansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get noStruk =>
      $composableBuilder(column: $table.noStruk, builder: (column) => column);

  GeneratedColumn<DateTime> get waktu =>
      $composableBuilder(column: $table.waktu, builder: (column) => column);

  GeneratedColumn<int> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<int> get diskonPersen => $composableBuilder(
    column: $table.diskonPersen,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diskonRupiah => $composableBuilder(
    column: $table.diskonRupiah,
    builder: (column) => column,
  );

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);

  GeneratedColumn<String> get metode =>
      $composableBuilder(column: $table.metode, builder: (column) => column);

  GeneratedColumn<int> get dibayar =>
      $composableBuilder(column: $table.dibayar, builder: (column) => column);

  GeneratedColumn<int> get kembali =>
      $composableBuilder(column: $table.kembali, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get batalRefId => $composableBuilder(
    column: $table.batalRefId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$ShiftsTableAnnotationComposer get shiftId {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> penjualanItemsRefs<T extends Object>(
    Expression<T> Function($$PenjualanItemsTableAnnotationComposer a) f,
  ) {
    final $$PenjualanItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.penjualanItems,
      getReferencedColumn: (t) => t.penjualanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualanItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.penjualanItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> resepsRefs<T extends Object>(
    Expression<T> Function($$ResepsTableAnnotationComposer a) f,
  ) {
    final $$ResepsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reseps,
      getReferencedColumn: (t) => t.penjualanId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ResepsTableAnnotationComposer(
            $db: $db,
            $table: $db.reseps,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PenjualansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PenjualansTable,
          PenjualanRow,
          $$PenjualansTableFilterComposer,
          $$PenjualansTableOrderingComposer,
          $$PenjualansTableAnnotationComposer,
          $$PenjualansTableCreateCompanionBuilder,
          $$PenjualansTableUpdateCompanionBuilder,
          (PenjualanRow, $$PenjualansTableReferences),
          PenjualanRow,
          PrefetchHooks Function({
            bool shiftId,
            bool penjualanItemsRefs,
            bool resepsRefs,
          })
        > {
  $$PenjualansTableTableManager(_$AppDatabase db, $PenjualansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PenjualansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PenjualansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PenjualansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> shiftId = const Value.absent(),
                Value<String> noStruk = const Value.absent(),
                Value<DateTime> waktu = const Value.absent(),
                Value<int> subtotal = const Value.absent(),
                Value<int> diskonPersen = const Value.absent(),
                Value<int> diskonRupiah = const Value.absent(),
                Value<int> total = const Value.absent(),
                Value<String> metode = const Value.absent(),
                Value<int> dibayar = const Value.absent(),
                Value<int> kembali = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> batalRefId = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenjualansCompanion(
                id: id,
                outletId: outletId,
                shiftId: shiftId,
                noStruk: noStruk,
                waktu: waktu,
                subtotal: subtotal,
                diskonPersen: diskonPersen,
                diskonRupiah: diskonRupiah,
                total: total,
                metode: metode,
                dibayar: dibayar,
                kembali: kembali,
                status: status,
                batalRefId: batalRefId,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String shiftId,
                required String noStruk,
                required DateTime waktu,
                required int subtotal,
                Value<int> diskonPersen = const Value.absent(),
                Value<int> diskonRupiah = const Value.absent(),
                required int total,
                required String metode,
                required int dibayar,
                Value<int> kembali = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> batalRefId = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenjualansCompanion.insert(
                id: id,
                outletId: outletId,
                shiftId: shiftId,
                noStruk: noStruk,
                waktu: waktu,
                subtotal: subtotal,
                diskonPersen: diskonPersen,
                diskonRupiah: diskonRupiah,
                total: total,
                metode: metode,
                dibayar: dibayar,
                kembali: kembali,
                status: status,
                batalRefId: batalRefId,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PenjualansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                shiftId = false,
                penjualanItemsRefs = false,
                resepsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (penjualanItemsRefs) db.penjualanItems,
                    if (resepsRefs) db.reseps,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (shiftId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.shiftId,
                                    referencedTable: $$PenjualansTableReferences
                                        ._shiftIdTable(db),
                                    referencedColumn:
                                        $$PenjualansTableReferences
                                            ._shiftIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (penjualanItemsRefs)
                        await $_getPrefetchedData<
                          PenjualanRow,
                          $PenjualansTable,
                          PenjualanItemRow
                        >(
                          currentTable: table,
                          referencedTable: $$PenjualansTableReferences
                              ._penjualanItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PenjualansTableReferences(
                                db,
                                table,
                                p0,
                              ).penjualanItemsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.penjualanId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (resepsRefs)
                        await $_getPrefetchedData<
                          PenjualanRow,
                          $PenjualansTable,
                          ResepRow
                        >(
                          currentTable: table,
                          referencedTable: $$PenjualansTableReferences
                              ._resepsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PenjualansTableReferences(
                                db,
                                table,
                                p0,
                              ).resepsRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.penjualanId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PenjualansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PenjualansTable,
      PenjualanRow,
      $$PenjualansTableFilterComposer,
      $$PenjualansTableOrderingComposer,
      $$PenjualansTableAnnotationComposer,
      $$PenjualansTableCreateCompanionBuilder,
      $$PenjualansTableUpdateCompanionBuilder,
      (PenjualanRow, $$PenjualansTableReferences),
      PenjualanRow,
      PrefetchHooks Function({
        bool shiftId,
        bool penjualanItemsRefs,
        bool resepsRefs,
      })
    >;
typedef $$PenjualanItemsTableCreateCompanionBuilder =
    PenjualanItemsCompanion Function({
      required String id,
      required String outletId,
      required String penjualanId,
      required String produkId,
      required String batchId,
      required int qty,
      required int harga,
      required int hpp,
      Value<int> diskonItem,
      required int subtotal,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PenjualanItemsTableUpdateCompanionBuilder =
    PenjualanItemsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> penjualanId,
      Value<String> produkId,
      Value<String> batchId,
      Value<int> qty,
      Value<int> harga,
      Value<int> hpp,
      Value<int> diskonItem,
      Value<int> subtotal,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PenjualanItemsTableReferences
    extends
        BaseReferences<_$AppDatabase, $PenjualanItemsTable, PenjualanItemRow> {
  $$PenjualanItemsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PenjualansTable _penjualanIdTable(_$AppDatabase db) =>
      db.penjualans.createAlias(
        $_aliasNameGenerator(db.penjualanItems.penjualanId, db.penjualans.id),
      );

  $$PenjualansTableProcessedTableManager get penjualanId {
    final $_column = $_itemColumn<String>('penjualan_id')!;

    final manager = $$PenjualansTableTableManager(
      $_db,
      $_db.penjualans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_penjualanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProduksTable _produkIdTable(_$AppDatabase db) =>
      db.produks.createAlias(
        $_aliasNameGenerator(db.penjualanItems.produkId, db.produks.id),
      );

  $$ProduksTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<String>('produk_id')!;

    final manager = $$ProduksTableTableManager(
      $_db,
      $_db.produks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BatchsTable _batchIdTable(_$AppDatabase db) => db.batchs.createAlias(
    $_aliasNameGenerator(db.penjualanItems.batchId, db.batchs.id),
  );

  $$BatchsTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<String>('batch_id')!;

    final manager = $$BatchsTableTableManager(
      $_db,
      $_db.batchs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PenjualanItemsTableFilterComposer
    extends Composer<_$AppDatabase, $PenjualanItemsTable> {
  $$PenjualanItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get harga => $composableBuilder(
    column: $table.harga,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hpp => $composableBuilder(
    column: $table.hpp,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diskonItem => $composableBuilder(
    column: $table.diskonItem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PenjualansTableFilterComposer get penjualanId {
    final $$PenjualansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penjualanId,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableFilterComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableFilterComposer get produkId {
    final $$ProduksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableFilterComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableFilterComposer get batchId {
    final $$BatchsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableFilterComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenjualanItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $PenjualanItemsTable> {
  $$PenjualanItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qty => $composableBuilder(
    column: $table.qty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get harga => $composableBuilder(
    column: $table.harga,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hpp => $composableBuilder(
    column: $table.hpp,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diskonItem => $composableBuilder(
    column: $table.diskonItem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get subtotal => $composableBuilder(
    column: $table.subtotal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PenjualansTableOrderingComposer get penjualanId {
    final $$PenjualansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penjualanId,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableOrderingComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableOrderingComposer get produkId {
    final $$ProduksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableOrderingComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableOrderingComposer get batchId {
    final $$BatchsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableOrderingComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenjualanItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PenjualanItemsTable> {
  $$PenjualanItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<int> get qty =>
      $composableBuilder(column: $table.qty, builder: (column) => column);

  GeneratedColumn<int> get harga =>
      $composableBuilder(column: $table.harga, builder: (column) => column);

  GeneratedColumn<int> get hpp =>
      $composableBuilder(column: $table.hpp, builder: (column) => column);

  GeneratedColumn<int> get diskonItem => $composableBuilder(
    column: $table.diskonItem,
    builder: (column) => column,
  );

  GeneratedColumn<int> get subtotal =>
      $composableBuilder(column: $table.subtotal, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$PenjualansTableAnnotationComposer get penjualanId {
    final $$PenjualansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penjualanId,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableAnnotationComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableAnnotationComposer get produkId {
    final $$ProduksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableAnnotationComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableAnnotationComposer get batchId {
    final $$BatchsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableAnnotationComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PenjualanItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PenjualanItemsTable,
          PenjualanItemRow,
          $$PenjualanItemsTableFilterComposer,
          $$PenjualanItemsTableOrderingComposer,
          $$PenjualanItemsTableAnnotationComposer,
          $$PenjualanItemsTableCreateCompanionBuilder,
          $$PenjualanItemsTableUpdateCompanionBuilder,
          (PenjualanItemRow, $$PenjualanItemsTableReferences),
          PenjualanItemRow,
          PrefetchHooks Function({
            bool penjualanId,
            bool produkId,
            bool batchId,
          })
        > {
  $$PenjualanItemsTableTableManager(
    _$AppDatabase db,
    $PenjualanItemsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PenjualanItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PenjualanItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PenjualanItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> penjualanId = const Value.absent(),
                Value<String> produkId = const Value.absent(),
                Value<String> batchId = const Value.absent(),
                Value<int> qty = const Value.absent(),
                Value<int> harga = const Value.absent(),
                Value<int> hpp = const Value.absent(),
                Value<int> diskonItem = const Value.absent(),
                Value<int> subtotal = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenjualanItemsCompanion(
                id: id,
                outletId: outletId,
                penjualanId: penjualanId,
                produkId: produkId,
                batchId: batchId,
                qty: qty,
                harga: harga,
                hpp: hpp,
                diskonItem: diskonItem,
                subtotal: subtotal,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String penjualanId,
                required String produkId,
                required String batchId,
                required int qty,
                required int harga,
                required int hpp,
                Value<int> diskonItem = const Value.absent(),
                required int subtotal,
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PenjualanItemsCompanion.insert(
                id: id,
                outletId: outletId,
                penjualanId: penjualanId,
                produkId: produkId,
                batchId: batchId,
                qty: qty,
                harga: harga,
                hpp: hpp,
                diskonItem: diskonItem,
                subtotal: subtotal,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PenjualanItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({penjualanId = false, produkId = false, batchId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (penjualanId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.penjualanId,
                                    referencedTable:
                                        $$PenjualanItemsTableReferences
                                            ._penjualanIdTable(db),
                                    referencedColumn:
                                        $$PenjualanItemsTableReferences
                                            ._penjualanIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (produkId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.produkId,
                                    referencedTable:
                                        $$PenjualanItemsTableReferences
                                            ._produkIdTable(db),
                                    referencedColumn:
                                        $$PenjualanItemsTableReferences
                                            ._produkIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (batchId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.batchId,
                                    referencedTable:
                                        $$PenjualanItemsTableReferences
                                            ._batchIdTable(db),
                                    referencedColumn:
                                        $$PenjualanItemsTableReferences
                                            ._batchIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$PenjualanItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PenjualanItemsTable,
      PenjualanItemRow,
      $$PenjualanItemsTableFilterComposer,
      $$PenjualanItemsTableOrderingComposer,
      $$PenjualanItemsTableAnnotationComposer,
      $$PenjualanItemsTableCreateCompanionBuilder,
      $$PenjualanItemsTableUpdateCompanionBuilder,
      (PenjualanItemRow, $$PenjualanItemsTableReferences),
      PenjualanItemRow,
      PrefetchHooks Function({bool penjualanId, bool produkId, bool batchId})
    >;
typedef $$ResepsTableCreateCompanionBuilder =
    ResepsCompanion Function({
      required String id,
      required String outletId,
      required String penjualanId,
      required String namaPasien,
      required String namaDokter,
      Value<String?> fotoUrl,
      Value<String?> catatan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$ResepsTableUpdateCompanionBuilder =
    ResepsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> penjualanId,
      Value<String> namaPasien,
      Value<String> namaDokter,
      Value<String?> fotoUrl,
      Value<String?> catatan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$ResepsTableReferences
    extends BaseReferences<_$AppDatabase, $ResepsTable, ResepRow> {
  $$ResepsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PenjualansTable _penjualanIdTable(_$AppDatabase db) =>
      db.penjualans.createAlias(
        $_aliasNameGenerator(db.reseps.penjualanId, db.penjualans.id),
      );

  $$PenjualansTableProcessedTableManager get penjualanId {
    final $_column = $_itemColumn<String>('penjualan_id')!;

    final manager = $$PenjualansTableTableManager(
      $_db,
      $_db.penjualans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_penjualanIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ResepsTableFilterComposer
    extends Composer<_$AppDatabase, $ResepsTable> {
  $$ResepsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaPasien => $composableBuilder(
    column: $table.namaPasien,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get namaDokter => $composableBuilder(
    column: $table.namaDokter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoUrl => $composableBuilder(
    column: $table.fotoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PenjualansTableFilterComposer get penjualanId {
    final $$PenjualansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penjualanId,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableFilterComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ResepsTableOrderingComposer
    extends Composer<_$AppDatabase, $ResepsTable> {
  $$ResepsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaPasien => $composableBuilder(
    column: $table.namaPasien,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get namaDokter => $composableBuilder(
    column: $table.namaDokter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoUrl => $composableBuilder(
    column: $table.fotoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PenjualansTableOrderingComposer get penjualanId {
    final $$PenjualansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penjualanId,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableOrderingComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ResepsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ResepsTable> {
  $$ResepsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get namaPasien => $composableBuilder(
    column: $table.namaPasien,
    builder: (column) => column,
  );

  GeneratedColumn<String> get namaDokter => $composableBuilder(
    column: $table.namaDokter,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fotoUrl =>
      $composableBuilder(column: $table.fotoUrl, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$PenjualansTableAnnotationComposer get penjualanId {
    final $$PenjualansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.penjualanId,
      referencedTable: $db.penjualans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PenjualansTableAnnotationComposer(
            $db: $db,
            $table: $db.penjualans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ResepsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ResepsTable,
          ResepRow,
          $$ResepsTableFilterComposer,
          $$ResepsTableOrderingComposer,
          $$ResepsTableAnnotationComposer,
          $$ResepsTableCreateCompanionBuilder,
          $$ResepsTableUpdateCompanionBuilder,
          (ResepRow, $$ResepsTableReferences),
          ResepRow,
          PrefetchHooks Function({bool penjualanId})
        > {
  $$ResepsTableTableManager(_$AppDatabase db, $ResepsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ResepsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ResepsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ResepsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> penjualanId = const Value.absent(),
                Value<String> namaPasien = const Value.absent(),
                Value<String> namaDokter = const Value.absent(),
                Value<String?> fotoUrl = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResepsCompanion(
                id: id,
                outletId: outletId,
                penjualanId: penjualanId,
                namaPasien: namaPasien,
                namaDokter: namaDokter,
                fotoUrl: fotoUrl,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String penjualanId,
                required String namaPasien,
                required String namaDokter,
                Value<String?> fotoUrl = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ResepsCompanion.insert(
                id: id,
                outletId: outletId,
                penjualanId: penjualanId,
                namaPasien: namaPasien,
                namaDokter: namaDokter,
                fotoUrl: fotoUrl,
                catatan: catatan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) =>
                    (e.readTable(table), $$ResepsTableReferences(db, table, e)),
              )
              .toList(),
          prefetchHooksCallback: ({penjualanId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (penjualanId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.penjualanId,
                                referencedTable: $$ResepsTableReferences
                                    ._penjualanIdTable(db),
                                referencedColumn: $$ResepsTableReferences
                                    ._penjualanIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ResepsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ResepsTable,
      ResepRow,
      $$ResepsTableFilterComposer,
      $$ResepsTableOrderingComposer,
      $$ResepsTableAnnotationComposer,
      $$ResepsTableCreateCompanionBuilder,
      $$ResepsTableUpdateCompanionBuilder,
      (ResepRow, $$ResepsTableReferences),
      ResepRow,
      PrefetchHooks Function({bool penjualanId})
    >;
typedef $$PengeluaransTableCreateCompanionBuilder =
    PengeluaransCompanion Function({
      required String id,
      required String outletId,
      Value<String?> shiftId,
      required String kategori,
      required int jumlah,
      required String sumber,
      required DateTime waktu,
      Value<String?> keterangan,
      Value<String?> fotoNotaUrl,
      Value<String?> hutangId,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PengeluaransTableUpdateCompanionBuilder =
    PengeluaransCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String?> shiftId,
      Value<String> kategori,
      Value<int> jumlah,
      Value<String> sumber,
      Value<DateTime> waktu,
      Value<String?> keterangan,
      Value<String?> fotoNotaUrl,
      Value<String?> hutangId,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$PengeluaransTableReferences
    extends BaseReferences<_$AppDatabase, $PengeluaransTable, PengeluaranRow> {
  $$PengeluaransTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ShiftsTable _shiftIdTable(_$AppDatabase db) => db.shifts.createAlias(
    $_aliasNameGenerator(db.pengeluarans.shiftId, db.shifts.id),
  );

  $$ShiftsTableProcessedTableManager? get shiftId {
    final $_column = $_itemColumn<String>('shift_id');
    if ($_column == null) return null;
    final manager = $$ShiftsTableTableManager(
      $_db,
      $_db.shifts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_shiftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $HutangsTable _hutangIdTable(_$AppDatabase db) =>
      db.hutangs.createAlias(
        $_aliasNameGenerator(db.pengeluarans.hutangId, db.hutangs.id),
      );

  $$HutangsTableProcessedTableManager? get hutangId {
    final $_column = $_itemColumn<String>('hutang_id');
    if ($_column == null) return null;
    final manager = $$HutangsTableTableManager(
      $_db,
      $_db.hutangs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_hutangIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PengeluaransTableFilterComposer
    extends Composer<_$AppDatabase, $PengeluaransTable> {
  $$PengeluaransTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get jumlah => $composableBuilder(
    column: $table.jumlah,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sumber => $composableBuilder(
    column: $table.sumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fotoNotaUrl => $composableBuilder(
    column: $table.fotoNotaUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ShiftsTableFilterComposer get shiftId {
    final $$ShiftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableFilterComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HutangsTableFilterComposer get hutangId {
    final $$HutangsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hutangId,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableFilterComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PengeluaransTableOrderingComposer
    extends Composer<_$AppDatabase, $PengeluaransTable> {
  $$PengeluaransTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get kategori => $composableBuilder(
    column: $table.kategori,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get jumlah => $composableBuilder(
    column: $table.jumlah,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sumber => $composableBuilder(
    column: $table.sumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get waktu => $composableBuilder(
    column: $table.waktu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fotoNotaUrl => $composableBuilder(
    column: $table.fotoNotaUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ShiftsTableOrderingComposer get shiftId {
    final $$ShiftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableOrderingComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HutangsTableOrderingComposer get hutangId {
    final $$HutangsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hutangId,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableOrderingComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PengeluaransTableAnnotationComposer
    extends Composer<_$AppDatabase, $PengeluaransTable> {
  $$PengeluaransTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get kategori =>
      $composableBuilder(column: $table.kategori, builder: (column) => column);

  GeneratedColumn<int> get jumlah =>
      $composableBuilder(column: $table.jumlah, builder: (column) => column);

  GeneratedColumn<String> get sumber =>
      $composableBuilder(column: $table.sumber, builder: (column) => column);

  GeneratedColumn<DateTime> get waktu =>
      $composableBuilder(column: $table.waktu, builder: (column) => column);

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fotoNotaUrl => $composableBuilder(
    column: $table.fotoNotaUrl,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$ShiftsTableAnnotationComposer get shiftId {
    final $$ShiftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.shiftId,
      referencedTable: $db.shifts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ShiftsTableAnnotationComposer(
            $db: $db,
            $table: $db.shifts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$HutangsTableAnnotationComposer get hutangId {
    final $$HutangsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.hutangId,
      referencedTable: $db.hutangs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HutangsTableAnnotationComposer(
            $db: $db,
            $table: $db.hutangs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PengeluaransTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PengeluaransTable,
          PengeluaranRow,
          $$PengeluaransTableFilterComposer,
          $$PengeluaransTableOrderingComposer,
          $$PengeluaransTableAnnotationComposer,
          $$PengeluaransTableCreateCompanionBuilder,
          $$PengeluaransTableUpdateCompanionBuilder,
          (PengeluaranRow, $$PengeluaransTableReferences),
          PengeluaranRow,
          PrefetchHooks Function({bool shiftId, bool hutangId})
        > {
  $$PengeluaransTableTableManager(_$AppDatabase db, $PengeluaransTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PengeluaransTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PengeluaransTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PengeluaransTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String?> shiftId = const Value.absent(),
                Value<String> kategori = const Value.absent(),
                Value<int> jumlah = const Value.absent(),
                Value<String> sumber = const Value.absent(),
                Value<DateTime> waktu = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> fotoNotaUrl = const Value.absent(),
                Value<String?> hutangId = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengeluaransCompanion(
                id: id,
                outletId: outletId,
                shiftId: shiftId,
                kategori: kategori,
                jumlah: jumlah,
                sumber: sumber,
                waktu: waktu,
                keterangan: keterangan,
                fotoNotaUrl: fotoNotaUrl,
                hutangId: hutangId,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                Value<String?> shiftId = const Value.absent(),
                required String kategori,
                required int jumlah,
                required String sumber,
                required DateTime waktu,
                Value<String?> keterangan = const Value.absent(),
                Value<String?> fotoNotaUrl = const Value.absent(),
                Value<String?> hutangId = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PengeluaransCompanion.insert(
                id: id,
                outletId: outletId,
                shiftId: shiftId,
                kategori: kategori,
                jumlah: jumlah,
                sumber: sumber,
                waktu: waktu,
                keterangan: keterangan,
                fotoNotaUrl: fotoNotaUrl,
                hutangId: hutangId,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$PengeluaransTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({shiftId = false, hutangId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (shiftId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.shiftId,
                                referencedTable: $$PengeluaransTableReferences
                                    ._shiftIdTable(db),
                                referencedColumn: $$PengeluaransTableReferences
                                    ._shiftIdTable(db)
                                    .id,
                              )
                              as T;
                    }
                    if (hutangId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.hutangId,
                                referencedTable: $$PengeluaransTableReferences
                                    ._hutangIdTable(db),
                                referencedColumn: $$PengeluaransTableReferences
                                    ._hutangIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PengeluaransTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PengeluaransTable,
      PengeluaranRow,
      $$PengeluaransTableFilterComposer,
      $$PengeluaransTableOrderingComposer,
      $$PengeluaransTableAnnotationComposer,
      $$PengeluaransTableCreateCompanionBuilder,
      $$PengeluaransTableUpdateCompanionBuilder,
      (PengeluaranRow, $$PengeluaransTableReferences),
      PengeluaranRow,
      PrefetchHooks Function({bool shiftId, bool hutangId})
    >;
typedef $$StokOpnamesTableCreateCompanionBuilder =
    StokOpnamesCompanion Function({
      required String id,
      required String outletId,
      required DateTime tanggal,
      Value<String?> rakFilter,
      Value<String> status,
      Value<String?> catatan,
      Value<String?> disetujuiOleh,
      Value<DateTime?> disetujuiPada,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$StokOpnamesTableUpdateCompanionBuilder =
    StokOpnamesCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<DateTime> tanggal,
      Value<String?> rakFilter,
      Value<String> status,
      Value<String?> catatan,
      Value<String?> disetujuiOleh,
      Value<DateTime?> disetujuiPada,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$StokOpnamesTableReferences
    extends BaseReferences<_$AppDatabase, $StokOpnamesTable, StokOpnameRow> {
  $$StokOpnamesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$OpnameItemsTable, List<OpnameItemRow>>
  _opnameItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.opnameItems,
    aliasName: $_aliasNameGenerator(db.stokOpnames.id, db.opnameItems.opnameId),
  );

  $$OpnameItemsTableProcessedTableManager get opnameItemsRefs {
    final manager = $$OpnameItemsTableTableManager(
      $_db,
      $_db.opnameItems,
    ).filter((f) => f.opnameId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_opnameItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$StokOpnamesTableFilterComposer
    extends Composer<_$AppDatabase, $StokOpnamesTable> {
  $$StokOpnamesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rakFilter => $composableBuilder(
    column: $table.rakFilter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get disetujuiOleh => $composableBuilder(
    column: $table.disetujuiOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get disetujuiPada => $composableBuilder(
    column: $table.disetujuiPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> opnameItemsRefs(
    Expression<bool> Function($$OpnameItemsTableFilterComposer f) f,
  ) {
    final $$OpnameItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.opnameItems,
      getReferencedColumn: (t) => t.opnameId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OpnameItemsTableFilterComposer(
            $db: $db,
            $table: $db.opnameItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StokOpnamesTableOrderingComposer
    extends Composer<_$AppDatabase, $StokOpnamesTable> {
  $$StokOpnamesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get tanggal => $composableBuilder(
    column: $table.tanggal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rakFilter => $composableBuilder(
    column: $table.rakFilter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get catatan => $composableBuilder(
    column: $table.catatan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get disetujuiOleh => $composableBuilder(
    column: $table.disetujuiOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get disetujuiPada => $composableBuilder(
    column: $table.disetujuiPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StokOpnamesTableAnnotationComposer
    extends Composer<_$AppDatabase, $StokOpnamesTable> {
  $$StokOpnamesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<DateTime> get tanggal =>
      $composableBuilder(column: $table.tanggal, builder: (column) => column);

  GeneratedColumn<String> get rakFilter =>
      $composableBuilder(column: $table.rakFilter, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get catatan =>
      $composableBuilder(column: $table.catatan, builder: (column) => column);

  GeneratedColumn<String> get disetujuiOleh => $composableBuilder(
    column: $table.disetujuiOleh,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get disetujuiPada => $composableBuilder(
    column: $table.disetujuiPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  Expression<T> opnameItemsRefs<T extends Object>(
    Expression<T> Function($$OpnameItemsTableAnnotationComposer a) f,
  ) {
    final $$OpnameItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.opnameItems,
      getReferencedColumn: (t) => t.opnameId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$OpnameItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.opnameItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$StokOpnamesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StokOpnamesTable,
          StokOpnameRow,
          $$StokOpnamesTableFilterComposer,
          $$StokOpnamesTableOrderingComposer,
          $$StokOpnamesTableAnnotationComposer,
          $$StokOpnamesTableCreateCompanionBuilder,
          $$StokOpnamesTableUpdateCompanionBuilder,
          (StokOpnameRow, $$StokOpnamesTableReferences),
          StokOpnameRow,
          PrefetchHooks Function({bool opnameItemsRefs})
        > {
  $$StokOpnamesTableTableManager(_$AppDatabase db, $StokOpnamesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StokOpnamesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StokOpnamesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StokOpnamesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<DateTime> tanggal = const Value.absent(),
                Value<String?> rakFilter = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> disetujuiOleh = const Value.absent(),
                Value<DateTime?> disetujuiPada = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StokOpnamesCompanion(
                id: id,
                outletId: outletId,
                tanggal: tanggal,
                rakFilter: rakFilter,
                status: status,
                catatan: catatan,
                disetujuiOleh: disetujuiOleh,
                disetujuiPada: disetujuiPada,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required DateTime tanggal,
                Value<String?> rakFilter = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> catatan = const Value.absent(),
                Value<String?> disetujuiOleh = const Value.absent(),
                Value<DateTime?> disetujuiPada = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StokOpnamesCompanion.insert(
                id: id,
                outletId: outletId,
                tanggal: tanggal,
                rakFilter: rakFilter,
                status: status,
                catatan: catatan,
                disetujuiOleh: disetujuiOleh,
                disetujuiPada: disetujuiPada,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$StokOpnamesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({opnameItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (opnameItemsRefs) db.opnameItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (opnameItemsRefs)
                    await $_getPrefetchedData<
                      StokOpnameRow,
                      $StokOpnamesTable,
                      OpnameItemRow
                    >(
                      currentTable: table,
                      referencedTable: $$StokOpnamesTableReferences
                          ._opnameItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$StokOpnamesTableReferences(
                            db,
                            table,
                            p0,
                          ).opnameItemsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.opnameId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$StokOpnamesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StokOpnamesTable,
      StokOpnameRow,
      $$StokOpnamesTableFilterComposer,
      $$StokOpnamesTableOrderingComposer,
      $$StokOpnamesTableAnnotationComposer,
      $$StokOpnamesTableCreateCompanionBuilder,
      $$StokOpnamesTableUpdateCompanionBuilder,
      (StokOpnameRow, $$StokOpnamesTableReferences),
      StokOpnameRow,
      PrefetchHooks Function({bool opnameItemsRefs})
    >;
typedef $$OpnameItemsTableCreateCompanionBuilder =
    OpnameItemsCompanion Function({
      required String id,
      required String outletId,
      required String opnameId,
      required String produkId,
      required String batchId,
      required int qtySistem,
      required int qtyFisik,
      required int selisihQty,
      Value<int> hargaBeliSatuan,
      Value<String?> keterangan,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$OpnameItemsTableUpdateCompanionBuilder =
    OpnameItemsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> opnameId,
      Value<String> produkId,
      Value<String> batchId,
      Value<int> qtySistem,
      Value<int> qtyFisik,
      Value<int> selisihQty,
      Value<int> hargaBeliSatuan,
      Value<String?> keterangan,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

final class $$OpnameItemsTableReferences
    extends BaseReferences<_$AppDatabase, $OpnameItemsTable, OpnameItemRow> {
  $$OpnameItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $StokOpnamesTable _opnameIdTable(_$AppDatabase db) =>
      db.stokOpnames.createAlias(
        $_aliasNameGenerator(db.opnameItems.opnameId, db.stokOpnames.id),
      );

  $$StokOpnamesTableProcessedTableManager get opnameId {
    final $_column = $_itemColumn<String>('opname_id')!;

    final manager = $$StokOpnamesTableTableManager(
      $_db,
      $_db.stokOpnames,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_opnameIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProduksTable _produkIdTable(_$AppDatabase db) =>
      db.produks.createAlias(
        $_aliasNameGenerator(db.opnameItems.produkId, db.produks.id),
      );

  $$ProduksTableProcessedTableManager get produkId {
    final $_column = $_itemColumn<String>('produk_id')!;

    final manager = $$ProduksTableTableManager(
      $_db,
      $_db.produks,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_produkIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BatchsTable _batchIdTable(_$AppDatabase db) => db.batchs.createAlias(
    $_aliasNameGenerator(db.opnameItems.batchId, db.batchs.id),
  );

  $$BatchsTableProcessedTableManager get batchId {
    final $_column = $_itemColumn<String>('batch_id')!;

    final manager = $$BatchsTableTableManager(
      $_db,
      $_db.batchs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_batchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$OpnameItemsTableFilterComposer
    extends Composer<_$AppDatabase, $OpnameItemsTable> {
  $$OpnameItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qtySistem => $composableBuilder(
    column: $table.qtySistem,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get qtyFisik => $composableBuilder(
    column: $table.qtyFisik,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get selisihQty => $composableBuilder(
    column: $table.selisihQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get hargaBeliSatuan => $composableBuilder(
    column: $table.hargaBeliSatuan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$StokOpnamesTableFilterComposer get opnameId {
    final $$StokOpnamesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opnameId,
      referencedTable: $db.stokOpnames,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StokOpnamesTableFilterComposer(
            $db: $db,
            $table: $db.stokOpnames,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableFilterComposer get produkId {
    final $$ProduksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableFilterComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableFilterComposer get batchId {
    final $$BatchsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableFilterComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OpnameItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $OpnameItemsTable> {
  $$OpnameItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qtySistem => $composableBuilder(
    column: $table.qtySistem,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get qtyFisik => $composableBuilder(
    column: $table.qtyFisik,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get selisihQty => $composableBuilder(
    column: $table.selisihQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get hargaBeliSatuan => $composableBuilder(
    column: $table.hargaBeliSatuan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$StokOpnamesTableOrderingComposer get opnameId {
    final $$StokOpnamesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opnameId,
      referencedTable: $db.stokOpnames,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StokOpnamesTableOrderingComposer(
            $db: $db,
            $table: $db.stokOpnames,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableOrderingComposer get produkId {
    final $$ProduksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableOrderingComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableOrderingComposer get batchId {
    final $$BatchsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableOrderingComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OpnameItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OpnameItemsTable> {
  $$OpnameItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<int> get qtySistem =>
      $composableBuilder(column: $table.qtySistem, builder: (column) => column);

  GeneratedColumn<int> get qtyFisik =>
      $composableBuilder(column: $table.qtyFisik, builder: (column) => column);

  GeneratedColumn<int> get selisihQty => $composableBuilder(
    column: $table.selisihQty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get hargaBeliSatuan => $composableBuilder(
    column: $table.hargaBeliSatuan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get keterangan => $composableBuilder(
    column: $table.keterangan,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  $$StokOpnamesTableAnnotationComposer get opnameId {
    final $$StokOpnamesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.opnameId,
      referencedTable: $db.stokOpnames,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StokOpnamesTableAnnotationComposer(
            $db: $db,
            $table: $db.stokOpnames,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProduksTableAnnotationComposer get produkId {
    final $$ProduksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.produkId,
      referencedTable: $db.produks,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProduksTableAnnotationComposer(
            $db: $db,
            $table: $db.produks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BatchsTableAnnotationComposer get batchId {
    final $$BatchsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.batchId,
      referencedTable: $db.batchs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BatchsTableAnnotationComposer(
            $db: $db,
            $table: $db.batchs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$OpnameItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OpnameItemsTable,
          OpnameItemRow,
          $$OpnameItemsTableFilterComposer,
          $$OpnameItemsTableOrderingComposer,
          $$OpnameItemsTableAnnotationComposer,
          $$OpnameItemsTableCreateCompanionBuilder,
          $$OpnameItemsTableUpdateCompanionBuilder,
          (OpnameItemRow, $$OpnameItemsTableReferences),
          OpnameItemRow,
          PrefetchHooks Function({bool opnameId, bool produkId, bool batchId})
        > {
  $$OpnameItemsTableTableManager(_$AppDatabase db, $OpnameItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OpnameItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OpnameItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OpnameItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> opnameId = const Value.absent(),
                Value<String> produkId = const Value.absent(),
                Value<String> batchId = const Value.absent(),
                Value<int> qtySistem = const Value.absent(),
                Value<int> qtyFisik = const Value.absent(),
                Value<int> selisihQty = const Value.absent(),
                Value<int> hargaBeliSatuan = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OpnameItemsCompanion(
                id: id,
                outletId: outletId,
                opnameId: opnameId,
                produkId: produkId,
                batchId: batchId,
                qtySistem: qtySistem,
                qtyFisik: qtyFisik,
                selisihQty: selisihQty,
                hargaBeliSatuan: hargaBeliSatuan,
                keterangan: keterangan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String opnameId,
                required String produkId,
                required String batchId,
                required int qtySistem,
                required int qtyFisik,
                required int selisihQty,
                Value<int> hargaBeliSatuan = const Value.absent(),
                Value<String?> keterangan = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OpnameItemsCompanion.insert(
                id: id,
                outletId: outletId,
                opnameId: opnameId,
                produkId: produkId,
                batchId: batchId,
                qtySistem: qtySistem,
                qtyFisik: qtyFisik,
                selisihQty: selisihQty,
                hargaBeliSatuan: hargaBeliSatuan,
                keterangan: keterangan,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$OpnameItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({opnameId = false, produkId = false, batchId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (opnameId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.opnameId,
                                    referencedTable:
                                        $$OpnameItemsTableReferences
                                            ._opnameIdTable(db),
                                    referencedColumn:
                                        $$OpnameItemsTableReferences
                                            ._opnameIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (produkId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.produkId,
                                    referencedTable:
                                        $$OpnameItemsTableReferences
                                            ._produkIdTable(db),
                                    referencedColumn:
                                        $$OpnameItemsTableReferences
                                            ._produkIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (batchId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.batchId,
                                    referencedTable:
                                        $$OpnameItemsTableReferences
                                            ._batchIdTable(db),
                                    referencedColumn:
                                        $$OpnameItemsTableReferences
                                            ._batchIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$OpnameItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OpnameItemsTable,
      OpnameItemRow,
      $$OpnameItemsTableFilterComposer,
      $$OpnameItemsTableOrderingComposer,
      $$OpnameItemsTableAnnotationComposer,
      $$OpnameItemsTableCreateCompanionBuilder,
      $$OpnameItemsTableUpdateCompanionBuilder,
      (OpnameItemRow, $$OpnameItemsTableReferences),
      OpnameItemRow,
      PrefetchHooks Function({bool opnameId, bool produkId, bool batchId})
    >;
typedef $$PersetujuansTableCreateCompanionBuilder =
    PersetujuansCompanion Function({
      required String id,
      required String outletId,
      required String jenis,
      Value<String?> tabelTarget,
      required String refId,
      required String dataJson,
      Value<String?> alasan,
      required String dimintaOleh,
      required String status,
      Value<String?> diputusOleh,
      Value<DateTime?> diputusPada,
      Value<String?> metode,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$PersetujuansTableUpdateCompanionBuilder =
    PersetujuansCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> jenis,
      Value<String?> tabelTarget,
      Value<String> refId,
      Value<String> dataJson,
      Value<String?> alasan,
      Value<String> dimintaOleh,
      Value<String> status,
      Value<String?> diputusOleh,
      Value<DateTime?> diputusPada,
      Value<String?> metode,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$PersetujuansTableFilterComposer
    extends Composer<_$AppDatabase, $PersetujuansTable> {
  $$PersetujuansTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tabelTarget => $composableBuilder(
    column: $table.tabelTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get alasan => $composableBuilder(
    column: $table.alasan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dimintaOleh => $composableBuilder(
    column: $table.dimintaOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get diputusOleh => $composableBuilder(
    column: $table.diputusOleh,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get diputusPada => $composableBuilder(
    column: $table.diputusPada,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get metode => $composableBuilder(
    column: $table.metode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PersetujuansTableOrderingComposer
    extends Composer<_$AppDatabase, $PersetujuansTable> {
  $$PersetujuansTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get jenis => $composableBuilder(
    column: $table.jenis,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tabelTarget => $composableBuilder(
    column: $table.tabelTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataJson => $composableBuilder(
    column: $table.dataJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get alasan => $composableBuilder(
    column: $table.alasan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dimintaOleh => $composableBuilder(
    column: $table.dimintaOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get diputusOleh => $composableBuilder(
    column: $table.diputusOleh,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get diputusPada => $composableBuilder(
    column: $table.diputusPada,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get metode => $composableBuilder(
    column: $table.metode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PersetujuansTableAnnotationComposer
    extends Composer<_$AppDatabase, $PersetujuansTable> {
  $$PersetujuansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get jenis =>
      $composableBuilder(column: $table.jenis, builder: (column) => column);

  GeneratedColumn<String> get tabelTarget => $composableBuilder(
    column: $table.tabelTarget,
    builder: (column) => column,
  );

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<String> get dataJson =>
      $composableBuilder(column: $table.dataJson, builder: (column) => column);

  GeneratedColumn<String> get alasan =>
      $composableBuilder(column: $table.alasan, builder: (column) => column);

  GeneratedColumn<String> get dimintaOleh => $composableBuilder(
    column: $table.dimintaOleh,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get diputusOleh => $composableBuilder(
    column: $table.diputusOleh,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get diputusPada => $composableBuilder(
    column: $table.diputusPada,
    builder: (column) => column,
  );

  GeneratedColumn<String> get metode =>
      $composableBuilder(column: $table.metode, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$PersetujuansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PersetujuansTable,
          PersetujuanRow,
          $$PersetujuansTableFilterComposer,
          $$PersetujuansTableOrderingComposer,
          $$PersetujuansTableAnnotationComposer,
          $$PersetujuansTableCreateCompanionBuilder,
          $$PersetujuansTableUpdateCompanionBuilder,
          (
            PersetujuanRow,
            BaseReferences<_$AppDatabase, $PersetujuansTable, PersetujuanRow>,
          ),
          PersetujuanRow,
          PrefetchHooks Function()
        > {
  $$PersetujuansTableTableManager(_$AppDatabase db, $PersetujuansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PersetujuansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PersetujuansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PersetujuansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> jenis = const Value.absent(),
                Value<String?> tabelTarget = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<String> dataJson = const Value.absent(),
                Value<String?> alasan = const Value.absent(),
                Value<String> dimintaOleh = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> diputusOleh = const Value.absent(),
                Value<DateTime?> diputusPada = const Value.absent(),
                Value<String?> metode = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersetujuansCompanion(
                id: id,
                outletId: outletId,
                jenis: jenis,
                tabelTarget: tabelTarget,
                refId: refId,
                dataJson: dataJson,
                alasan: alasan,
                dimintaOleh: dimintaOleh,
                status: status,
                diputusOleh: diputusOleh,
                diputusPada: diputusPada,
                metode: metode,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String jenis,
                Value<String?> tabelTarget = const Value.absent(),
                required String refId,
                required String dataJson,
                Value<String?> alasan = const Value.absent(),
                required String dimintaOleh,
                required String status,
                Value<String?> diputusOleh = const Value.absent(),
                Value<DateTime?> diputusPada = const Value.absent(),
                Value<String?> metode = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PersetujuansCompanion.insert(
                id: id,
                outletId: outletId,
                jenis: jenis,
                tabelTarget: tabelTarget,
                refId: refId,
                dataJson: dataJson,
                alasan: alasan,
                dimintaOleh: dimintaOleh,
                status: status,
                diputusOleh: diputusOleh,
                diputusPada: diputusPada,
                metode: metode,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PersetujuansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PersetujuansTable,
      PersetujuanRow,
      $$PersetujuansTableFilterComposer,
      $$PersetujuansTableOrderingComposer,
      $$PersetujuansTableAnnotationComposer,
      $$PersetujuansTableCreateCompanionBuilder,
      $$PersetujuansTableUpdateCompanionBuilder,
      (
        PersetujuanRow,
        BaseReferences<_$AppDatabase, $PersetujuansTable, PersetujuanRow>,
      ),
      PersetujuanRow,
      PrefetchHooks Function()
    >;
typedef $$LogAktivitassTableCreateCompanionBuilder =
    LogAktivitassCompanion Function({
      required String id,
      required String outletId,
      required String penggunaId,
      required String aksi,
      required String tabel,
      required String refId,
      Value<String?> sebelumJson,
      Value<String?> sesudahJson,
      Value<String?> createdBy,
      required DateTime createdAt,
      required DateTime updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });
typedef $$LogAktivitassTableUpdateCompanionBuilder =
    LogAktivitassCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> penggunaId,
      Value<String> aksi,
      Value<String> tabel,
      Value<String> refId,
      Value<String?> sebelumJson,
      Value<String?> sesudahJson,
      Value<String?> createdBy,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> rowid,
    });

class $$LogAktivitassTableFilterComposer
    extends Composer<_$AppDatabase, $LogAktivitassTable> {
  $$LogAktivitassTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get penggunaId => $composableBuilder(
    column: $table.penggunaId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get aksi => $composableBuilder(
    column: $table.aksi,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tabel => $composableBuilder(
    column: $table.tabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sebelumJson => $composableBuilder(
    column: $table.sebelumJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sesudahJson => $composableBuilder(
    column: $table.sesudahJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LogAktivitassTableOrderingComposer
    extends Composer<_$AppDatabase, $LogAktivitassTable> {
  $$LogAktivitassTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get penggunaId => $composableBuilder(
    column: $table.penggunaId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get aksi => $composableBuilder(
    column: $table.aksi,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tabel => $composableBuilder(
    column: $table.tabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sebelumJson => $composableBuilder(
    column: $table.sebelumJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sesudahJson => $composableBuilder(
    column: $table.sesudahJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LogAktivitassTableAnnotationComposer
    extends Composer<_$AppDatabase, $LogAktivitassTable> {
  $$LogAktivitassTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get penggunaId => $composableBuilder(
    column: $table.penggunaId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get aksi =>
      $composableBuilder(column: $table.aksi, builder: (column) => column);

  GeneratedColumn<String> get tabel =>
      $composableBuilder(column: $table.tabel, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<String> get sebelumJson => $composableBuilder(
    column: $table.sebelumJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sesudahJson => $composableBuilder(
    column: $table.sesudahJson,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);
}

class $$LogAktivitassTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LogAktivitassTable,
          LogAktivitasRow,
          $$LogAktivitassTableFilterComposer,
          $$LogAktivitassTableOrderingComposer,
          $$LogAktivitassTableAnnotationComposer,
          $$LogAktivitassTableCreateCompanionBuilder,
          $$LogAktivitassTableUpdateCompanionBuilder,
          (
            LogAktivitasRow,
            BaseReferences<_$AppDatabase, $LogAktivitassTable, LogAktivitasRow>,
          ),
          LogAktivitasRow,
          PrefetchHooks Function()
        > {
  $$LogAktivitassTableTableManager(_$AppDatabase db, $LogAktivitassTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LogAktivitassTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LogAktivitassTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LogAktivitassTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> penggunaId = const Value.absent(),
                Value<String> aksi = const Value.absent(),
                Value<String> tabel = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<String?> sebelumJson = const Value.absent(),
                Value<String?> sesudahJson = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LogAktivitassCompanion(
                id: id,
                outletId: outletId,
                penggunaId: penggunaId,
                aksi: aksi,
                tabel: tabel,
                refId: refId,
                sebelumJson: sebelumJson,
                sesudahJson: sesudahJson,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String penggunaId,
                required String aksi,
                required String tabel,
                required String refId,
                Value<String?> sebelumJson = const Value.absent(),
                Value<String?> sesudahJson = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                required DateTime createdAt,
                required DateTime updatedAt,
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LogAktivitassCompanion.insert(
                id: id,
                outletId: outletId,
                penggunaId: penggunaId,
                aksi: aksi,
                tabel: tabel,
                refId: refId,
                sebelumJson: sebelumJson,
                sesudahJson: sesudahJson,
                createdBy: createdBy,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LogAktivitassTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LogAktivitassTable,
      LogAktivitasRow,
      $$LogAktivitassTableFilterComposer,
      $$LogAktivitassTableOrderingComposer,
      $$LogAktivitassTableAnnotationComposer,
      $$LogAktivitassTableCreateCompanionBuilder,
      $$LogAktivitassTableUpdateCompanionBuilder,
      (
        LogAktivitasRow,
        BaseReferences<_$AppDatabase, $LogAktivitassTable, LogAktivitasRow>,
      ),
      LogAktivitasRow,
      PrefetchHooks Function()
    >;
typedef $$OutboxsTableCreateCompanionBuilder =
    OutboxsCompanion Function({
      required String id,
      required String outletId,
      required String tabel,
      required String recordId,
      required String op,
      required String payloadJson,
      Value<int> percobaan,
      Value<String> status,
      Value<String?> lastError,
      required DateTime createdAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });
typedef $$OutboxsTableUpdateCompanionBuilder =
    OutboxsCompanion Function({
      Value<String> id,
      Value<String> outletId,
      Value<String> tabel,
      Value<String> recordId,
      Value<String> op,
      Value<String> payloadJson,
      Value<int> percobaan,
      Value<String> status,
      Value<String?> lastError,
      Value<DateTime> createdAt,
      Value<DateTime?> syncedAt,
      Value<int> rowid,
    });

class $$OutboxsTableFilterComposer
    extends Composer<_$AppDatabase, $OutboxsTable> {
  $$OutboxsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tabel => $composableBuilder(
    column: $table.tabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get op => $composableBuilder(
    column: $table.op,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get percobaan => $composableBuilder(
    column: $table.percobaan,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$OutboxsTableOrderingComposer
    extends Composer<_$AppDatabase, $OutboxsTable> {
  $$OutboxsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get outletId => $composableBuilder(
    column: $table.outletId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tabel => $composableBuilder(
    column: $table.tabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recordId => $composableBuilder(
    column: $table.recordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get op => $composableBuilder(
    column: $table.op,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get percobaan => $composableBuilder(
    column: $table.percobaan,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$OutboxsTableAnnotationComposer
    extends Composer<_$AppDatabase, $OutboxsTable> {
  $$OutboxsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get outletId =>
      $composableBuilder(column: $table.outletId, builder: (column) => column);

  GeneratedColumn<String> get tabel =>
      $composableBuilder(column: $table.tabel, builder: (column) => column);

  GeneratedColumn<String> get recordId =>
      $composableBuilder(column: $table.recordId, builder: (column) => column);

  GeneratedColumn<String> get op =>
      $composableBuilder(column: $table.op, builder: (column) => column);

  GeneratedColumn<String> get payloadJson => $composableBuilder(
    column: $table.payloadJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get percobaan =>
      $composableBuilder(column: $table.percobaan, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$OutboxsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $OutboxsTable,
          OutboxRow,
          $$OutboxsTableFilterComposer,
          $$OutboxsTableOrderingComposer,
          $$OutboxsTableAnnotationComposer,
          $$OutboxsTableCreateCompanionBuilder,
          $$OutboxsTableUpdateCompanionBuilder,
          (OutboxRow, BaseReferences<_$AppDatabase, $OutboxsTable, OutboxRow>),
          OutboxRow,
          PrefetchHooks Function()
        > {
  $$OutboxsTableTableManager(_$AppDatabase db, $OutboxsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$OutboxsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$OutboxsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$OutboxsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> outletId = const Value.absent(),
                Value<String> tabel = const Value.absent(),
                Value<String> recordId = const Value.absent(),
                Value<String> op = const Value.absent(),
                Value<String> payloadJson = const Value.absent(),
                Value<int> percobaan = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxsCompanion(
                id: id,
                outletId: outletId,
                tabel: tabel,
                recordId: recordId,
                op: op,
                payloadJson: payloadJson,
                percobaan: percobaan,
                status: status,
                lastError: lastError,
                createdAt: createdAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String outletId,
                required String tabel,
                required String recordId,
                required String op,
                required String payloadJson,
                Value<int> percobaan = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxsCompanion.insert(
                id: id,
                outletId: outletId,
                tabel: tabel,
                recordId: recordId,
                op: op,
                payloadJson: payloadJson,
                percobaan: percobaan,
                status: status,
                lastError: lastError,
                createdAt: createdAt,
                syncedAt: syncedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$OutboxsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $OutboxsTable,
      OutboxRow,
      $$OutboxsTableFilterComposer,
      $$OutboxsTableOrderingComposer,
      $$OutboxsTableAnnotationComposer,
      $$OutboxsTableCreateCompanionBuilder,
      $$OutboxsTableUpdateCompanionBuilder,
      (OutboxRow, BaseReferences<_$AppDatabase, $OutboxsTable, OutboxRow>),
      OutboxRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$OutletsTableTableManager get outlets =>
      $$OutletsTableTableManager(_db, _db.outlets);
  $$PenggunasTableTableManager get penggunas =>
      $$PenggunasTableTableManager(_db, _db.penggunas);
  $$PengaturansTableTableManager get pengaturans =>
      $$PengaturansTableTableManager(_db, _db.pengaturans);
  $$SuppliersTableTableManager get suppliers =>
      $$SuppliersTableTableManager(_db, _db.suppliers);
  $$ProduksTableTableManager get produks =>
      $$ProduksTableTableManager(_db, _db.produks);
  $$BatchsTableTableManager get batchs =>
      $$BatchsTableTableManager(_db, _db.batchs);
  $$MutasiStoksTableTableManager get mutasiStoks =>
      $$MutasiStoksTableTableManager(_db, _db.mutasiStoks);
  $$PurchaseOrdersTableTableManager get purchaseOrders =>
      $$PurchaseOrdersTableTableManager(_db, _db.purchaseOrders);
  $$PoItemsTableTableManager get poItems =>
      $$PoItemsTableTableManager(_db, _db.poItems);
  $$PenerimaansTableTableManager get penerimaans =>
      $$PenerimaansTableTableManager(_db, _db.penerimaans);
  $$PenerimaanItemsTableTableManager get penerimaanItems =>
      $$PenerimaanItemsTableTableManager(_db, _db.penerimaanItems);
  $$HutangsTableTableManager get hutangs =>
      $$HutangsTableTableManager(_db, _db.hutangs);
  $$ShiftsTableTableManager get shifts =>
      $$ShiftsTableTableManager(_db, _db.shifts);
  $$PenjualansTableTableManager get penjualans =>
      $$PenjualansTableTableManager(_db, _db.penjualans);
  $$PenjualanItemsTableTableManager get penjualanItems =>
      $$PenjualanItemsTableTableManager(_db, _db.penjualanItems);
  $$ResepsTableTableManager get reseps =>
      $$ResepsTableTableManager(_db, _db.reseps);
  $$PengeluaransTableTableManager get pengeluarans =>
      $$PengeluaransTableTableManager(_db, _db.pengeluarans);
  $$StokOpnamesTableTableManager get stokOpnames =>
      $$StokOpnamesTableTableManager(_db, _db.stokOpnames);
  $$OpnameItemsTableTableManager get opnameItems =>
      $$OpnameItemsTableTableManager(_db, _db.opnameItems);
  $$PersetujuansTableTableManager get persetujuans =>
      $$PersetujuansTableTableManager(_db, _db.persetujuans);
  $$LogAktivitassTableTableManager get logAktivitass =>
      $$LogAktivitassTableTableManager(_db, _db.logAktivitass);
  $$OutboxsTableTableManager get outboxs =>
      $$OutboxsTableTableManager(_db, _db.outboxs);
}
