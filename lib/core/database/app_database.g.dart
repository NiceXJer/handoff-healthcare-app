// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $PatientsTable extends Patients with TableInfo<$PatientsTable, Patient> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mrnMeta = const VerificationMeta('mrn');
  @override
  late final GeneratedColumn<String> mrn = GeneratedColumn<String>(
    'mrn',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  @override
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, name, mrn, birthDate];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patients';
  @override
  VerificationContext validateIntegrity(
    Insertable<Patient> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('mrn')) {
      context.handle(
        _mrnMeta,
        mrn.isAcceptableOrUnknown(data['mrn']!, _mrnMeta),
      );
    } else if (isInserting) {
      context.missing(_mrnMeta);
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    } else if (isInserting) {
      context.missing(_birthDateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Patient map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Patient(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      mrn: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mrn'],
      )!,
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      )!,
    );
  }

  @override
  $PatientsTable createAlias(String alias) {
    return $PatientsTable(attachedDatabase, alias);
  }
}

class Patient extends DataClass implements Insertable<Patient> {
  final String id;
  final String name;
  final String mrn;
  final DateTime birthDate;
  const Patient({
    required this.id,
    required this.name,
    required this.mrn,
    required this.birthDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['mrn'] = Variable<String>(mrn);
    map['birth_date'] = Variable<DateTime>(birthDate);
    return map;
  }

  PatientsCompanion toCompanion(bool nullToAbsent) {
    return PatientsCompanion(
      id: Value(id),
      name: Value(name),
      mrn: Value(mrn),
      birthDate: Value(birthDate),
    );
  }

  factory Patient.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Patient(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      mrn: serializer.fromJson<String>(json['mrn']),
      birthDate: serializer.fromJson<DateTime>(json['birthDate']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'mrn': serializer.toJson<String>(mrn),
      'birthDate': serializer.toJson<DateTime>(birthDate),
    };
  }

  Patient copyWith({
    String? id,
    String? name,
    String? mrn,
    DateTime? birthDate,
  }) => Patient(
    id: id ?? this.id,
    name: name ?? this.name,
    mrn: mrn ?? this.mrn,
    birthDate: birthDate ?? this.birthDate,
  );
  Patient copyWithCompanion(PatientsCompanion data) {
    return Patient(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      mrn: data.mrn.present ? data.mrn.value : this.mrn,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Patient(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('mrn: $mrn, ')
          ..write('birthDate: $birthDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, mrn, birthDate);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Patient &&
          other.id == this.id &&
          other.name == this.name &&
          other.mrn == this.mrn &&
          other.birthDate == this.birthDate);
}

class PatientsCompanion extends UpdateCompanion<Patient> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> mrn;
  final Value<DateTime> birthDate;
  final Value<int> rowid;
  const PatientsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.mrn = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientsCompanion.insert({
    required String id,
    required String name,
    required String mrn,
    required DateTime birthDate,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       mrn = Value(mrn),
       birthDate = Value(birthDate);
  static Insertable<Patient> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? mrn,
    Expression<DateTime>? birthDate,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (mrn != null) 'mrn': mrn,
      if (birthDate != null) 'birth_date': birthDate,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? mrn,
    Value<DateTime>? birthDate,
    Value<int>? rowid,
  }) {
    return PatientsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      mrn: mrn ?? this.mrn,
      birthDate: birthDate ?? this.birthDate,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (mrn.present) {
      map['mrn'] = Variable<String>(mrn.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('mrn: $mrn, ')
          ..write('birthDate: $birthDate, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $EncountersTable extends Encounters
    with TableInfo<$EncountersTable, Encounter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $EncountersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _wardMeta = const VerificationMeta('ward');
  @override
  late final GeneratedColumn<String> ward = GeneratedColumn<String>(
    'ward',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bedMeta = const VerificationMeta('bed');
  @override
  late final GeneratedColumn<String> bed = GeneratedColumn<String>(
    'bed',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMeta = const VerificationMeta('start');
  @override
  late final GeneratedColumn<DateTime> start = GeneratedColumn<DateTime>(
    'start',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, patientId, ward, bed, start];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'encounters';
  @override
  VerificationContext validateIntegrity(
    Insertable<Encounter> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('ward')) {
      context.handle(
        _wardMeta,
        ward.isAcceptableOrUnknown(data['ward']!, _wardMeta),
      );
    } else if (isInserting) {
      context.missing(_wardMeta);
    }
    if (data.containsKey('bed')) {
      context.handle(
        _bedMeta,
        bed.isAcceptableOrUnknown(data['bed']!, _bedMeta),
      );
    } else if (isInserting) {
      context.missing(_bedMeta);
    }
    if (data.containsKey('start')) {
      context.handle(
        _startMeta,
        start.isAcceptableOrUnknown(data['start']!, _startMeta),
      );
    } else if (isInserting) {
      context.missing(_startMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Encounter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Encounter(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      ward: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ward'],
      )!,
      bed: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bed'],
      )!,
      start: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start'],
      )!,
    );
  }

  @override
  $EncountersTable createAlias(String alias) {
    return $EncountersTable(attachedDatabase, alias);
  }
}

class Encounter extends DataClass implements Insertable<Encounter> {
  final String id;
  final String patientId;
  final String ward;
  final String bed;
  final DateTime start;
  const Encounter({
    required this.id,
    required this.patientId,
    required this.ward,
    required this.bed,
    required this.start,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['ward'] = Variable<String>(ward);
    map['bed'] = Variable<String>(bed);
    map['start'] = Variable<DateTime>(start);
    return map;
  }

  EncountersCompanion toCompanion(bool nullToAbsent) {
    return EncountersCompanion(
      id: Value(id),
      patientId: Value(patientId),
      ward: Value(ward),
      bed: Value(bed),
      start: Value(start),
    );
  }

  factory Encounter.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Encounter(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      ward: serializer.fromJson<String>(json['ward']),
      bed: serializer.fromJson<String>(json['bed']),
      start: serializer.fromJson<DateTime>(json['start']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'ward': serializer.toJson<String>(ward),
      'bed': serializer.toJson<String>(bed),
      'start': serializer.toJson<DateTime>(start),
    };
  }

  Encounter copyWith({
    String? id,
    String? patientId,
    String? ward,
    String? bed,
    DateTime? start,
  }) => Encounter(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    ward: ward ?? this.ward,
    bed: bed ?? this.bed,
    start: start ?? this.start,
  );
  Encounter copyWithCompanion(EncountersCompanion data) {
    return Encounter(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      ward: data.ward.present ? data.ward.value : this.ward,
      bed: data.bed.present ? data.bed.value : this.bed,
      start: data.start.present ? data.start.value : this.start,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Encounter(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('ward: $ward, ')
          ..write('bed: $bed, ')
          ..write('start: $start')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, ward, bed, start);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Encounter &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.ward == this.ward &&
          other.bed == this.bed &&
          other.start == this.start);
}

class EncountersCompanion extends UpdateCompanion<Encounter> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> ward;
  final Value<String> bed;
  final Value<DateTime> start;
  final Value<int> rowid;
  const EncountersCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.ward = const Value.absent(),
    this.bed = const Value.absent(),
    this.start = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  EncountersCompanion.insert({
    required String id,
    required String patientId,
    required String ward,
    required String bed,
    required DateTime start,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       ward = Value(ward),
       bed = Value(bed),
       start = Value(start);
  static Insertable<Encounter> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? ward,
    Expression<String>? bed,
    Expression<DateTime>? start,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (ward != null) 'ward': ward,
      if (bed != null) 'bed': bed,
      if (start != null) 'start': start,
      if (rowid != null) 'rowid': rowid,
    });
  }

  EncountersCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? ward,
    Value<String>? bed,
    Value<DateTime>? start,
    Value<int>? rowid,
  }) {
    return EncountersCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      ward: ward ?? this.ward,
      bed: bed ?? this.bed,
      start: start ?? this.start,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (ward.present) {
      map['ward'] = Variable<String>(ward.value);
    }
    if (bed.present) {
      map['bed'] = Variable<String>(bed.value);
    }
    if (start.present) {
      map['start'] = Variable<DateTime>(start.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('EncountersCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('ward: $ward, ')
          ..write('bed: $bed, ')
          ..write('start: $start, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AllergyIntolerancesTable extends AllergyIntolerances
    with TableInfo<$AllergyIntolerancesTable, AllergyIntolerance> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AllergyIntolerancesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _substanceMeta = const VerificationMeta(
    'substance',
  );
  @override
  late final GeneratedColumn<String> substance = GeneratedColumn<String>(
    'substance',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _noKnownAllergyMeta = const VerificationMeta(
    'noKnownAllergy',
  );
  @override
  late final GeneratedColumn<bool> noKnownAllergy = GeneratedColumn<bool>(
    'no_known_allergy',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("no_known_allergy" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    substance,
    noKnownAllergy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'allergy_intolerances';
  @override
  VerificationContext validateIntegrity(
    Insertable<AllergyIntolerance> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('substance')) {
      context.handle(
        _substanceMeta,
        substance.isAcceptableOrUnknown(data['substance']!, _substanceMeta),
      );
    }
    if (data.containsKey('no_known_allergy')) {
      context.handle(
        _noKnownAllergyMeta,
        noKnownAllergy.isAcceptableOrUnknown(
          data['no_known_allergy']!,
          _noKnownAllergyMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AllergyIntolerance map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AllergyIntolerance(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      substance: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}substance'],
      ),
      noKnownAllergy: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}no_known_allergy'],
      )!,
    );
  }

  @override
  $AllergyIntolerancesTable createAlias(String alias) {
    return $AllergyIntolerancesTable(attachedDatabase, alias);
  }
}

class AllergyIntolerance extends DataClass
    implements Insertable<AllergyIntolerance> {
  final String id;
  final String patientId;
  final String? substance;
  final bool noKnownAllergy;
  const AllergyIntolerance({
    required this.id,
    required this.patientId,
    this.substance,
    required this.noKnownAllergy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    if (!nullToAbsent || substance != null) {
      map['substance'] = Variable<String>(substance);
    }
    map['no_known_allergy'] = Variable<bool>(noKnownAllergy);
    return map;
  }

  AllergyIntolerancesCompanion toCompanion(bool nullToAbsent) {
    return AllergyIntolerancesCompanion(
      id: Value(id),
      patientId: Value(patientId),
      substance: substance == null && nullToAbsent
          ? const Value.absent()
          : Value(substance),
      noKnownAllergy: Value(noKnownAllergy),
    );
  }

  factory AllergyIntolerance.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AllergyIntolerance(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      substance: serializer.fromJson<String?>(json['substance']),
      noKnownAllergy: serializer.fromJson<bool>(json['noKnownAllergy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'substance': serializer.toJson<String?>(substance),
      'noKnownAllergy': serializer.toJson<bool>(noKnownAllergy),
    };
  }

  AllergyIntolerance copyWith({
    String? id,
    String? patientId,
    Value<String?> substance = const Value.absent(),
    bool? noKnownAllergy,
  }) => AllergyIntolerance(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    substance: substance.present ? substance.value : this.substance,
    noKnownAllergy: noKnownAllergy ?? this.noKnownAllergy,
  );
  AllergyIntolerance copyWithCompanion(AllergyIntolerancesCompanion data) {
    return AllergyIntolerance(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      substance: data.substance.present ? data.substance.value : this.substance,
      noKnownAllergy: data.noKnownAllergy.present
          ? data.noKnownAllergy.value
          : this.noKnownAllergy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AllergyIntolerance(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('substance: $substance, ')
          ..write('noKnownAllergy: $noKnownAllergy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, substance, noKnownAllergy);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AllergyIntolerance &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.substance == this.substance &&
          other.noKnownAllergy == this.noKnownAllergy);
}

class AllergyIntolerancesCompanion extends UpdateCompanion<AllergyIntolerance> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String?> substance;
  final Value<bool> noKnownAllergy;
  final Value<int> rowid;
  const AllergyIntolerancesCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.substance = const Value.absent(),
    this.noKnownAllergy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AllergyIntolerancesCompanion.insert({
    required String id,
    required String patientId,
    this.substance = const Value.absent(),
    this.noKnownAllergy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId);
  static Insertable<AllergyIntolerance> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? substance,
    Expression<bool>? noKnownAllergy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (substance != null) 'substance': substance,
      if (noKnownAllergy != null) 'no_known_allergy': noKnownAllergy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AllergyIntolerancesCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String?>? substance,
    Value<bool>? noKnownAllergy,
    Value<int>? rowid,
  }) {
    return AllergyIntolerancesCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      substance: substance ?? this.substance,
      noKnownAllergy: noKnownAllergy ?? this.noKnownAllergy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (substance.present) {
      map['substance'] = Variable<String>(substance.value);
    }
    if (noKnownAllergy.present) {
      map['no_known_allergy'] = Variable<bool>(noKnownAllergy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AllergyIntolerancesCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('substance: $substance, ')
          ..write('noKnownAllergy: $noKnownAllergy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationRequestsTable extends MedicationRequests
    with TableInfo<$MedicationRequestsTable, MedicationRequest> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationRequestsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _medicationMeta = const VerificationMeta(
    'medication',
  );
  @override
  late final GeneratedColumn<String> medication = GeneratedColumn<String>(
    'medication',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dosageMeta = const VerificationMeta('dosage');
  @override
  late final GeneratedColumn<String> dosage = GeneratedColumn<String>(
    'dosage',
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    medication,
    dosage,
    status,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_requests';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationRequest> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('medication')) {
      context.handle(
        _medicationMeta,
        medication.isAcceptableOrUnknown(data['medication']!, _medicationMeta),
      );
    } else if (isInserting) {
      context.missing(_medicationMeta);
    }
    if (data.containsKey('dosage')) {
      context.handle(
        _dosageMeta,
        dosage.isAcceptableOrUnknown(data['dosage']!, _dosageMeta),
      );
    } else if (isInserting) {
      context.missing(_dosageMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationRequest map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationRequest(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      medication: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}medication'],
      )!,
      dosage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dosage'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $MedicationRequestsTable createAlias(String alias) {
    return $MedicationRequestsTable(attachedDatabase, alias);
  }
}

class MedicationRequest extends DataClass
    implements Insertable<MedicationRequest> {
  final String id;
  final String patientId;
  final String medication;
  final String dosage;
  final String status;
  const MedicationRequest({
    required this.id,
    required this.patientId,
    required this.medication,
    required this.dosage,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['medication'] = Variable<String>(medication);
    map['dosage'] = Variable<String>(dosage);
    map['status'] = Variable<String>(status);
    return map;
  }

  MedicationRequestsCompanion toCompanion(bool nullToAbsent) {
    return MedicationRequestsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      medication: Value(medication),
      dosage: Value(dosage),
      status: Value(status),
    );
  }

  factory MedicationRequest.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationRequest(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      medication: serializer.fromJson<String>(json['medication']),
      dosage: serializer.fromJson<String>(json['dosage']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'medication': serializer.toJson<String>(medication),
      'dosage': serializer.toJson<String>(dosage),
      'status': serializer.toJson<String>(status),
    };
  }

  MedicationRequest copyWith({
    String? id,
    String? patientId,
    String? medication,
    String? dosage,
    String? status,
  }) => MedicationRequest(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    medication: medication ?? this.medication,
    dosage: dosage ?? this.dosage,
    status: status ?? this.status,
  );
  MedicationRequest copyWithCompanion(MedicationRequestsCompanion data) {
    return MedicationRequest(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      medication: data.medication.present
          ? data.medication.value
          : this.medication,
      dosage: data.dosage.present ? data.dosage.value : this.dosage,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRequest(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('medication: $medication, ')
          ..write('dosage: $dosage, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, medication, dosage, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationRequest &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.medication == this.medication &&
          other.dosage == this.dosage &&
          other.status == this.status);
}

class MedicationRequestsCompanion extends UpdateCompanion<MedicationRequest> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> medication;
  final Value<String> dosage;
  final Value<String> status;
  final Value<int> rowid;
  const MedicationRequestsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.medication = const Value.absent(),
    this.dosage = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationRequestsCompanion.insert({
    required String id,
    required String patientId,
    required String medication,
    required String dosage,
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       medication = Value(medication),
       dosage = Value(dosage),
       status = Value(status);
  static Insertable<MedicationRequest> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? medication,
    Expression<String>? dosage,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (medication != null) 'medication': medication,
      if (dosage != null) 'dosage': dosage,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationRequestsCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? medication,
    Value<String>? dosage,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return MedicationRequestsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      medication: medication ?? this.medication,
      dosage: dosage ?? this.dosage,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (medication.present) {
      map['medication'] = Variable<String>(medication.value);
    }
    if (dosage.present) {
      map['dosage'] = Variable<String>(dosage.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationRequestsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('medication: $medication, ')
          ..write('dosage: $dosage, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MedicationAdministrationsTable extends MedicationAdministrations
    with TableInfo<$MedicationAdministrationsTable, MedicationAdministration> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicationAdministrationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  @override
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
    'request_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES medication_requests (id)',
    ),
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
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _effectiveMeta = const VerificationMeta(
    'effective',
  );
  @override
  late final GeneratedColumn<DateTime> effective = GeneratedColumn<DateTime>(
    'effective',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    requestId,
    status,
    reason,
    effective,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medication_administrations';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicationAdministration> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('effective')) {
      context.handle(
        _effectiveMeta,
        effective.isAcceptableOrUnknown(data['effective']!, _effectiveMeta),
      );
    } else if (isInserting) {
      context.missing(_effectiveMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicationAdministration map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicationAdministration(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      effective: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective'],
      )!,
    );
  }

  @override
  $MedicationAdministrationsTable createAlias(String alias) {
    return $MedicationAdministrationsTable(attachedDatabase, alias);
  }
}

class MedicationAdministration extends DataClass
    implements Insertable<MedicationAdministration> {
  final String id;
  final String patientId;
  final String requestId;
  final String status;
  final String? reason;
  final DateTime effective;
  const MedicationAdministration({
    required this.id,
    required this.patientId,
    required this.requestId,
    required this.status,
    this.reason,
    required this.effective,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['request_id'] = Variable<String>(requestId);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['effective'] = Variable<DateTime>(effective);
    return map;
  }

  MedicationAdministrationsCompanion toCompanion(bool nullToAbsent) {
    return MedicationAdministrationsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      requestId: Value(requestId),
      status: Value(status),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      effective: Value(effective),
    );
  }

  factory MedicationAdministration.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicationAdministration(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      requestId: serializer.fromJson<String>(json['requestId']),
      status: serializer.fromJson<String>(json['status']),
      reason: serializer.fromJson<String?>(json['reason']),
      effective: serializer.fromJson<DateTime>(json['effective']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'requestId': serializer.toJson<String>(requestId),
      'status': serializer.toJson<String>(status),
      'reason': serializer.toJson<String?>(reason),
      'effective': serializer.toJson<DateTime>(effective),
    };
  }

  MedicationAdministration copyWith({
    String? id,
    String? patientId,
    String? requestId,
    String? status,
    Value<String?> reason = const Value.absent(),
    DateTime? effective,
  }) => MedicationAdministration(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    requestId: requestId ?? this.requestId,
    status: status ?? this.status,
    reason: reason.present ? reason.value : this.reason,
    effective: effective ?? this.effective,
  );
  MedicationAdministration copyWithCompanion(
    MedicationAdministrationsCompanion data,
  ) {
    return MedicationAdministration(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      status: data.status.present ? data.status.value : this.status,
      reason: data.reason.present ? data.reason.value : this.reason,
      effective: data.effective.present ? data.effective.value : this.effective,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicationAdministration(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('requestId: $requestId, ')
          ..write('status: $status, ')
          ..write('reason: $reason, ')
          ..write('effective: $effective')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, patientId, requestId, status, reason, effective);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicationAdministration &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.requestId == this.requestId &&
          other.status == this.status &&
          other.reason == this.reason &&
          other.effective == this.effective);
}

class MedicationAdministrationsCompanion
    extends UpdateCompanion<MedicationAdministration> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> requestId;
  final Value<String> status;
  final Value<String?> reason;
  final Value<DateTime> effective;
  final Value<int> rowid;
  const MedicationAdministrationsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.requestId = const Value.absent(),
    this.status = const Value.absent(),
    this.reason = const Value.absent(),
    this.effective = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MedicationAdministrationsCompanion.insert({
    required String id,
    required String patientId,
    required String requestId,
    required String status,
    this.reason = const Value.absent(),
    required DateTime effective,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       requestId = Value(requestId),
       status = Value(status),
       effective = Value(effective);
  static Insertable<MedicationAdministration> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? requestId,
    Expression<String>? status,
    Expression<String>? reason,
    Expression<DateTime>? effective,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (requestId != null) 'request_id': requestId,
      if (status != null) 'status': status,
      if (reason != null) 'reason': reason,
      if (effective != null) 'effective': effective,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MedicationAdministrationsCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? requestId,
    Value<String>? status,
    Value<String?>? reason,
    Value<DateTime>? effective,
    Value<int>? rowid,
  }) {
    return MedicationAdministrationsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      requestId: requestId ?? this.requestId,
      status: status ?? this.status,
      reason: reason ?? this.reason,
      effective: effective ?? this.effective,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (effective.present) {
      map['effective'] = Variable<DateTime>(effective.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicationAdministrationsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('requestId: $requestId, ')
          ..write('status: $status, ')
          ..write('reason: $reason, ')
          ..write('effective: $effective, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ObservationsTable extends Observations
    with TableInfo<$ObservationsTable, Observation> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ObservationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _codeMeta = const VerificationMeta('code');
  @override
  late final GeneratedColumn<String> code = GeneratedColumn<String>(
    'code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _effectiveMeta = const VerificationMeta(
    'effective',
  );
  @override
  late final GeneratedColumn<DateTime> effective = GeneratedColumn<DateTime>(
    'effective',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, patientId, code, value, effective];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'observations';
  @override
  VerificationContext validateIntegrity(
    Insertable<Observation> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('code')) {
      context.handle(
        _codeMeta,
        code.isAcceptableOrUnknown(data['code']!, _codeMeta),
      );
    } else if (isInserting) {
      context.missing(_codeMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('effective')) {
      context.handle(
        _effectiveMeta,
        effective.isAcceptableOrUnknown(data['effective']!, _effectiveMeta),
      );
    } else if (isInserting) {
      context.missing(_effectiveMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Observation map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Observation(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      code: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}code'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      effective: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}effective'],
      )!,
    );
  }

  @override
  $ObservationsTable createAlias(String alias) {
    return $ObservationsTable(attachedDatabase, alias);
  }
}

class Observation extends DataClass implements Insertable<Observation> {
  final String id;
  final String patientId;
  final String code;
  final String value;
  final DateTime effective;
  const Observation({
    required this.id,
    required this.patientId,
    required this.code,
    required this.value,
    required this.effective,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['code'] = Variable<String>(code);
    map['value'] = Variable<String>(value);
    map['effective'] = Variable<DateTime>(effective);
    return map;
  }

  ObservationsCompanion toCompanion(bool nullToAbsent) {
    return ObservationsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      code: Value(code),
      value: Value(value),
      effective: Value(effective),
    );
  }

  factory Observation.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Observation(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      code: serializer.fromJson<String>(json['code']),
      value: serializer.fromJson<String>(json['value']),
      effective: serializer.fromJson<DateTime>(json['effective']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'code': serializer.toJson<String>(code),
      'value': serializer.toJson<String>(value),
      'effective': serializer.toJson<DateTime>(effective),
    };
  }

  Observation copyWith({
    String? id,
    String? patientId,
    String? code,
    String? value,
    DateTime? effective,
  }) => Observation(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    code: code ?? this.code,
    value: value ?? this.value,
    effective: effective ?? this.effective,
  );
  Observation copyWithCompanion(ObservationsCompanion data) {
    return Observation(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      code: data.code.present ? data.code.value : this.code,
      value: data.value.present ? data.value.value : this.value,
      effective: data.effective.present ? data.effective.value : this.effective,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Observation(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('code: $code, ')
          ..write('value: $value, ')
          ..write('effective: $effective')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, code, value, effective);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Observation &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.code == this.code &&
          other.value == this.value &&
          other.effective == this.effective);
}

class ObservationsCompanion extends UpdateCompanion<Observation> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> code;
  final Value<String> value;
  final Value<DateTime> effective;
  final Value<int> rowid;
  const ObservationsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.code = const Value.absent(),
    this.value = const Value.absent(),
    this.effective = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ObservationsCompanion.insert({
    required String id,
    required String patientId,
    required String code,
    required String value,
    required DateTime effective,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       code = Value(code),
       value = Value(value),
       effective = Value(effective);
  static Insertable<Observation> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? code,
    Expression<String>? value,
    Expression<DateTime>? effective,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (code != null) 'code': code,
      if (value != null) 'value': value,
      if (effective != null) 'effective': effective,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ObservationsCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? code,
    Value<String>? value,
    Value<DateTime>? effective,
    Value<int>? rowid,
  }) {
    return ObservationsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      code: code ?? this.code,
      value: value ?? this.value,
      effective: effective ?? this.effective,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (code.present) {
      map['code'] = Variable<String>(code.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (effective.present) {
      map['effective'] = Variable<DateTime>(effective.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ObservationsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('code: $code, ')
          ..write('value: $value, ')
          ..write('effective: $effective, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CareTasksTable extends CareTasks
    with TableInfo<$CareTasksTable, CareTask> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CareTasksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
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
  @override
  List<GeneratedColumn> get $columns => [id, patientId, description, status];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'care_tasks';
  @override
  VerificationContext validateIntegrity(
    Insertable<CareTask> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CareTask map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CareTask(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
    );
  }

  @override
  $CareTasksTable createAlias(String alias) {
    return $CareTasksTable(attachedDatabase, alias);
  }
}

class CareTask extends DataClass implements Insertable<CareTask> {
  final String id;
  final String patientId;
  final String description;
  final String status;
  const CareTask({
    required this.id,
    required this.patientId,
    required this.description,
    required this.status,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['description'] = Variable<String>(description);
    map['status'] = Variable<String>(status);
    return map;
  }

  CareTasksCompanion toCompanion(bool nullToAbsent) {
    return CareTasksCompanion(
      id: Value(id),
      patientId: Value(patientId),
      description: Value(description),
      status: Value(status),
    );
  }

  factory CareTask.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CareTask(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      description: serializer.fromJson<String>(json['description']),
      status: serializer.fromJson<String>(json['status']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'description': serializer.toJson<String>(description),
      'status': serializer.toJson<String>(status),
    };
  }

  CareTask copyWith({
    String? id,
    String? patientId,
    String? description,
    String? status,
  }) => CareTask(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    description: description ?? this.description,
    status: status ?? this.status,
  );
  CareTask copyWithCompanion(CareTasksCompanion data) {
    return CareTask(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      description: data.description.present
          ? data.description.value
          : this.description,
      status: data.status.present ? data.status.value : this.status,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CareTask(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('description: $description, ')
          ..write('status: $status')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, patientId, description, status);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CareTask &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.description == this.description &&
          other.status == this.status);
}

class CareTasksCompanion extends UpdateCompanion<CareTask> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> description;
  final Value<String> status;
  final Value<int> rowid;
  const CareTasksCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.description = const Value.absent(),
    this.status = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CareTasksCompanion.insert({
    required String id,
    required String patientId,
    required String description,
    required String status,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       description = Value(description),
       status = Value(status);
  static Insertable<CareTask> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? description,
    Expression<String>? status,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (description != null) 'description': description,
      if (status != null) 'status': status,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CareTasksCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? description,
    Value<String>? status,
    Value<int>? rowid,
  }) {
    return CareTasksCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      description: description ?? this.description,
      status: status ?? this.status,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CareTasksCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('description: $description, ')
          ..write('status: $status, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HandoffDraftsTable extends HandoffDrafts
    with TableInfo<$HandoffDraftsTable, DraftRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HandoffDraftsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _patientIdMeta = const VerificationMeta(
    'patientId',
  );
  @override
  late final GeneratedColumn<String> patientId = GeneratedColumn<String>(
    'patient_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES patients (id)',
    ),
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteRevisionMeta = const VerificationMeta(
    'noteRevision',
  );
  @override
  late final GeneratedColumn<int> noteRevision = GeneratedColumn<int>(
    'note_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _aiCheckedRevisionMeta = const VerificationMeta(
    'aiCheckedRevision',
  );
  @override
  late final GeneratedColumn<int> aiCheckedRevision = GeneratedColumn<int>(
    'ai_checked_revision',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<SyncStatus, String> syncStatus =
      GeneratedColumn<String>(
        'sync_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(SyncStatus.pending.name),
      ).withConverter<SyncStatus>($HandoffDraftsTable.$convertersyncStatus);
  static const VerificationMeta _signedOffAtMeta = const VerificationMeta(
    'signedOffAt',
  );
  @override
  late final GeneratedColumn<DateTime> signedOffAt = GeneratedColumn<DateTime>(
    'signed_off_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _signedOffByMeta = const VerificationMeta(
    'signedOffBy',
  );
  @override
  late final GeneratedColumn<String> signedOffBy = GeneratedColumn<String>(
    'signed_off_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    patientId,
    note,
    noteRevision,
    aiCheckedRevision,
    syncStatus,
    signedOffAt,
    signedOffBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'handoff_drafts';
  @override
  VerificationContext validateIntegrity(
    Insertable<DraftRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('patient_id')) {
      context.handle(
        _patientIdMeta,
        patientId.isAcceptableOrUnknown(data['patient_id']!, _patientIdMeta),
      );
    } else if (isInserting) {
      context.missing(_patientIdMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    } else if (isInserting) {
      context.missing(_noteMeta);
    }
    if (data.containsKey('note_revision')) {
      context.handle(
        _noteRevisionMeta,
        noteRevision.isAcceptableOrUnknown(
          data['note_revision']!,
          _noteRevisionMeta,
        ),
      );
    }
    if (data.containsKey('ai_checked_revision')) {
      context.handle(
        _aiCheckedRevisionMeta,
        aiCheckedRevision.isAcceptableOrUnknown(
          data['ai_checked_revision']!,
          _aiCheckedRevisionMeta,
        ),
      );
    }
    if (data.containsKey('signed_off_at')) {
      context.handle(
        _signedOffAtMeta,
        signedOffAt.isAcceptableOrUnknown(
          data['signed_off_at']!,
          _signedOffAtMeta,
        ),
      );
    }
    if (data.containsKey('signed_off_by')) {
      context.handle(
        _signedOffByMeta,
        signedOffBy.isAcceptableOrUnknown(
          data['signed_off_by']!,
          _signedOffByMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DraftRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DraftRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      patientId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}patient_id'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      )!,
      noteRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}note_revision'],
      )!,
      aiCheckedRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ai_checked_revision'],
      ),
      syncStatus: $HandoffDraftsTable.$convertersyncStatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sync_status'],
        )!,
      ),
      signedOffAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}signed_off_at'],
      ),
      signedOffBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}signed_off_by'],
      ),
    );
  }

  @override
  $HandoffDraftsTable createAlias(String alias) {
    return $HandoffDraftsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<SyncStatus, String, String> $convertersyncStatus =
      const EnumNameConverter<SyncStatus>(SyncStatus.values);
}

class DraftRow extends DataClass implements Insertable<DraftRow> {
  final String id;
  final String patientId;
  final String note;

  /// Increase on every note edit, so old AI results can be discarded.
  final int noteRevision;

  /// Null = this handoff has not been AI-checked.
  final int? aiCheckedRevision;
  final SyncStatus syncStatus;
  final DateTime? signedOffAt;
  final String? signedOffBy;
  const DraftRow({
    required this.id,
    required this.patientId,
    required this.note,
    required this.noteRevision,
    this.aiCheckedRevision,
    required this.syncStatus,
    this.signedOffAt,
    this.signedOffBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['patient_id'] = Variable<String>(patientId);
    map['note'] = Variable<String>(note);
    map['note_revision'] = Variable<int>(noteRevision);
    if (!nullToAbsent || aiCheckedRevision != null) {
      map['ai_checked_revision'] = Variable<int>(aiCheckedRevision);
    }
    {
      map['sync_status'] = Variable<String>(
        $HandoffDraftsTable.$convertersyncStatus.toSql(syncStatus),
      );
    }
    if (!nullToAbsent || signedOffAt != null) {
      map['signed_off_at'] = Variable<DateTime>(signedOffAt);
    }
    if (!nullToAbsent || signedOffBy != null) {
      map['signed_off_by'] = Variable<String>(signedOffBy);
    }
    return map;
  }

  HandoffDraftsCompanion toCompanion(bool nullToAbsent) {
    return HandoffDraftsCompanion(
      id: Value(id),
      patientId: Value(patientId),
      note: Value(note),
      noteRevision: Value(noteRevision),
      aiCheckedRevision: aiCheckedRevision == null && nullToAbsent
          ? const Value.absent()
          : Value(aiCheckedRevision),
      syncStatus: Value(syncStatus),
      signedOffAt: signedOffAt == null && nullToAbsent
          ? const Value.absent()
          : Value(signedOffAt),
      signedOffBy: signedOffBy == null && nullToAbsent
          ? const Value.absent()
          : Value(signedOffBy),
    );
  }

  factory DraftRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DraftRow(
      id: serializer.fromJson<String>(json['id']),
      patientId: serializer.fromJson<String>(json['patientId']),
      note: serializer.fromJson<String>(json['note']),
      noteRevision: serializer.fromJson<int>(json['noteRevision']),
      aiCheckedRevision: serializer.fromJson<int?>(json['aiCheckedRevision']),
      syncStatus: $HandoffDraftsTable.$convertersyncStatus.fromJson(
        serializer.fromJson<String>(json['syncStatus']),
      ),
      signedOffAt: serializer.fromJson<DateTime?>(json['signedOffAt']),
      signedOffBy: serializer.fromJson<String?>(json['signedOffBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'patientId': serializer.toJson<String>(patientId),
      'note': serializer.toJson<String>(note),
      'noteRevision': serializer.toJson<int>(noteRevision),
      'aiCheckedRevision': serializer.toJson<int?>(aiCheckedRevision),
      'syncStatus': serializer.toJson<String>(
        $HandoffDraftsTable.$convertersyncStatus.toJson(syncStatus),
      ),
      'signedOffAt': serializer.toJson<DateTime?>(signedOffAt),
      'signedOffBy': serializer.toJson<String?>(signedOffBy),
    };
  }

  DraftRow copyWith({
    String? id,
    String? patientId,
    String? note,
    int? noteRevision,
    Value<int?> aiCheckedRevision = const Value.absent(),
    SyncStatus? syncStatus,
    Value<DateTime?> signedOffAt = const Value.absent(),
    Value<String?> signedOffBy = const Value.absent(),
  }) => DraftRow(
    id: id ?? this.id,
    patientId: patientId ?? this.patientId,
    note: note ?? this.note,
    noteRevision: noteRevision ?? this.noteRevision,
    aiCheckedRevision: aiCheckedRevision.present
        ? aiCheckedRevision.value
        : this.aiCheckedRevision,
    syncStatus: syncStatus ?? this.syncStatus,
    signedOffAt: signedOffAt.present ? signedOffAt.value : this.signedOffAt,
    signedOffBy: signedOffBy.present ? signedOffBy.value : this.signedOffBy,
  );
  DraftRow copyWithCompanion(HandoffDraftsCompanion data) {
    return DraftRow(
      id: data.id.present ? data.id.value : this.id,
      patientId: data.patientId.present ? data.patientId.value : this.patientId,
      note: data.note.present ? data.note.value : this.note,
      noteRevision: data.noteRevision.present
          ? data.noteRevision.value
          : this.noteRevision,
      aiCheckedRevision: data.aiCheckedRevision.present
          ? data.aiCheckedRevision.value
          : this.aiCheckedRevision,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      signedOffAt: data.signedOffAt.present
          ? data.signedOffAt.value
          : this.signedOffAt,
      signedOffBy: data.signedOffBy.present
          ? data.signedOffBy.value
          : this.signedOffBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DraftRow(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('note: $note, ')
          ..write('noteRevision: $noteRevision, ')
          ..write('aiCheckedRevision: $aiCheckedRevision, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('signedOffAt: $signedOffAt, ')
          ..write('signedOffBy: $signedOffBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    patientId,
    note,
    noteRevision,
    aiCheckedRevision,
    syncStatus,
    signedOffAt,
    signedOffBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DraftRow &&
          other.id == this.id &&
          other.patientId == this.patientId &&
          other.note == this.note &&
          other.noteRevision == this.noteRevision &&
          other.aiCheckedRevision == this.aiCheckedRevision &&
          other.syncStatus == this.syncStatus &&
          other.signedOffAt == this.signedOffAt &&
          other.signedOffBy == this.signedOffBy);
}

class HandoffDraftsCompanion extends UpdateCompanion<DraftRow> {
  final Value<String> id;
  final Value<String> patientId;
  final Value<String> note;
  final Value<int> noteRevision;
  final Value<int?> aiCheckedRevision;
  final Value<SyncStatus> syncStatus;
  final Value<DateTime?> signedOffAt;
  final Value<String?> signedOffBy;
  final Value<int> rowid;
  const HandoffDraftsCompanion({
    this.id = const Value.absent(),
    this.patientId = const Value.absent(),
    this.note = const Value.absent(),
    this.noteRevision = const Value.absent(),
    this.aiCheckedRevision = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.signedOffAt = const Value.absent(),
    this.signedOffBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HandoffDraftsCompanion.insert({
    required String id,
    required String patientId,
    required String note,
    this.noteRevision = const Value.absent(),
    this.aiCheckedRevision = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.signedOffAt = const Value.absent(),
    this.signedOffBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       patientId = Value(patientId),
       note = Value(note);
  static Insertable<DraftRow> custom({
    Expression<String>? id,
    Expression<String>? patientId,
    Expression<String>? note,
    Expression<int>? noteRevision,
    Expression<int>? aiCheckedRevision,
    Expression<String>? syncStatus,
    Expression<DateTime>? signedOffAt,
    Expression<String>? signedOffBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (patientId != null) 'patient_id': patientId,
      if (note != null) 'note': note,
      if (noteRevision != null) 'note_revision': noteRevision,
      if (aiCheckedRevision != null) 'ai_checked_revision': aiCheckedRevision,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (signedOffAt != null) 'signed_off_at': signedOffAt,
      if (signedOffBy != null) 'signed_off_by': signedOffBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HandoffDraftsCompanion copyWith({
    Value<String>? id,
    Value<String>? patientId,
    Value<String>? note,
    Value<int>? noteRevision,
    Value<int?>? aiCheckedRevision,
    Value<SyncStatus>? syncStatus,
    Value<DateTime?>? signedOffAt,
    Value<String?>? signedOffBy,
    Value<int>? rowid,
  }) {
    return HandoffDraftsCompanion(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      note: note ?? this.note,
      noteRevision: noteRevision ?? this.noteRevision,
      aiCheckedRevision: aiCheckedRevision ?? this.aiCheckedRevision,
      syncStatus: syncStatus ?? this.syncStatus,
      signedOffAt: signedOffAt ?? this.signedOffAt,
      signedOffBy: signedOffBy ?? this.signedOffBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (patientId.present) {
      map['patient_id'] = Variable<String>(patientId.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (noteRevision.present) {
      map['note_revision'] = Variable<int>(noteRevision.value);
    }
    if (aiCheckedRevision.present) {
      map['ai_checked_revision'] = Variable<int>(aiCheckedRevision.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(
        $HandoffDraftsTable.$convertersyncStatus.toSql(syncStatus.value),
      );
    }
    if (signedOffAt.present) {
      map['signed_off_at'] = Variable<DateTime>(signedOffAt.value);
    }
    if (signedOffBy.present) {
      map['signed_off_by'] = Variable<String>(signedOffBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HandoffDraftsCompanion(')
          ..write('id: $id, ')
          ..write('patientId: $patientId, ')
          ..write('note: $note, ')
          ..write('noteRevision: $noteRevision, ')
          ..write('aiCheckedRevision: $aiCheckedRevision, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('signedOffAt: $signedOffAt, ')
          ..write('signedOffBy: $signedOffBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DiscrepancyFlagsTable extends DiscrepancyFlags
    with TableInfo<$DiscrepancyFlagsTable, FlagRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DiscrepancyFlagsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _draftIdMeta = const VerificationMeta(
    'draftId',
  );
  @override
  late final GeneratedColumn<String> draftId = GeneratedColumn<String>(
    'draft_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES handoff_drafts (id)',
    ),
  );
  static const VerificationMeta _noteRevisionMeta = const VerificationMeta(
    'noteRevision',
  );
  @override
  late final GeneratedColumn<int> noteRevision = GeneratedColumn<int>(
    'note_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FlagSource, String> source =
      GeneratedColumn<String>(
        'source',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<FlagSource>($DiscrepancyFlagsTable.$convertersource);
  static const VerificationMeta _messageMeta = const VerificationMeta(
    'message',
  );
  @override
  late final GeneratedColumn<String> message = GeneratedColumn<String>(
    'message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<FlagStatus, String> status =
      GeneratedColumn<String>(
        'status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: Constant(FlagStatus.pending.name),
      ).withConverter<FlagStatus>($DiscrepancyFlagsTable.$converterstatus);
  static const VerificationMeta _clinicianEditMeta = const VerificationMeta(
    'clinicianEdit',
  );
  @override
  late final GeneratedColumn<String> clinicianEdit = GeneratedColumn<String>(
    'clinician_edit',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    draftId,
    noteRevision,
    source,
    message,
    status,
    clinicianEdit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'discrepancy_flags';
  @override
  VerificationContext validateIntegrity(
    Insertable<FlagRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('draft_id')) {
      context.handle(
        _draftIdMeta,
        draftId.isAcceptableOrUnknown(data['draft_id']!, _draftIdMeta),
      );
    } else if (isInserting) {
      context.missing(_draftIdMeta);
    }
    if (data.containsKey('note_revision')) {
      context.handle(
        _noteRevisionMeta,
        noteRevision.isAcceptableOrUnknown(
          data['note_revision']!,
          _noteRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_noteRevisionMeta);
    }
    if (data.containsKey('message')) {
      context.handle(
        _messageMeta,
        message.isAcceptableOrUnknown(data['message']!, _messageMeta),
      );
    } else if (isInserting) {
      context.missing(_messageMeta);
    }
    if (data.containsKey('clinician_edit')) {
      context.handle(
        _clinicianEditMeta,
        clinicianEdit.isAcceptableOrUnknown(
          data['clinician_edit']!,
          _clinicianEditMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FlagRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FlagRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      draftId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}draft_id'],
      )!,
      noteRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}note_revision'],
      )!,
      source: $DiscrepancyFlagsTable.$convertersource.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}source'],
        )!,
      ),
      message: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message'],
      )!,
      status: $DiscrepancyFlagsTable.$converterstatus.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}status'],
        )!,
      ),
      clinicianEdit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clinician_edit'],
      ),
    );
  }

  @override
  $DiscrepancyFlagsTable createAlias(String alias) {
    return $DiscrepancyFlagsTable(attachedDatabase, alias);
  }

  static JsonTypeConverter2<FlagSource, String, String> $convertersource =
      const EnumNameConverter<FlagSource>(FlagSource.values);
  static JsonTypeConverter2<FlagStatus, String, String> $converterstatus =
      const EnumNameConverter<FlagStatus>(FlagStatus.values);
}

class FlagRow extends DataClass implements Insertable<FlagRow> {
  final String id;
  final String draftId;
  final int noteRevision;
  final FlagSource source;
  final String message;
  final FlagStatus status;
  final String? clinicianEdit;
  const FlagRow({
    required this.id,
    required this.draftId,
    required this.noteRevision,
    required this.source,
    required this.message,
    required this.status,
    this.clinicianEdit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['draft_id'] = Variable<String>(draftId);
    map['note_revision'] = Variable<int>(noteRevision);
    {
      map['source'] = Variable<String>(
        $DiscrepancyFlagsTable.$convertersource.toSql(source),
      );
    }
    map['message'] = Variable<String>(message);
    {
      map['status'] = Variable<String>(
        $DiscrepancyFlagsTable.$converterstatus.toSql(status),
      );
    }
    if (!nullToAbsent || clinicianEdit != null) {
      map['clinician_edit'] = Variable<String>(clinicianEdit);
    }
    return map;
  }

  DiscrepancyFlagsCompanion toCompanion(bool nullToAbsent) {
    return DiscrepancyFlagsCompanion(
      id: Value(id),
      draftId: Value(draftId),
      noteRevision: Value(noteRevision),
      source: Value(source),
      message: Value(message),
      status: Value(status),
      clinicianEdit: clinicianEdit == null && nullToAbsent
          ? const Value.absent()
          : Value(clinicianEdit),
    );
  }

  factory FlagRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FlagRow(
      id: serializer.fromJson<String>(json['id']),
      draftId: serializer.fromJson<String>(json['draftId']),
      noteRevision: serializer.fromJson<int>(json['noteRevision']),
      source: $DiscrepancyFlagsTable.$convertersource.fromJson(
        serializer.fromJson<String>(json['source']),
      ),
      message: serializer.fromJson<String>(json['message']),
      status: $DiscrepancyFlagsTable.$converterstatus.fromJson(
        serializer.fromJson<String>(json['status']),
      ),
      clinicianEdit: serializer.fromJson<String?>(json['clinicianEdit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'draftId': serializer.toJson<String>(draftId),
      'noteRevision': serializer.toJson<int>(noteRevision),
      'source': serializer.toJson<String>(
        $DiscrepancyFlagsTable.$convertersource.toJson(source),
      ),
      'message': serializer.toJson<String>(message),
      'status': serializer.toJson<String>(
        $DiscrepancyFlagsTable.$converterstatus.toJson(status),
      ),
      'clinicianEdit': serializer.toJson<String?>(clinicianEdit),
    };
  }

  FlagRow copyWith({
    String? id,
    String? draftId,
    int? noteRevision,
    FlagSource? source,
    String? message,
    FlagStatus? status,
    Value<String?> clinicianEdit = const Value.absent(),
  }) => FlagRow(
    id: id ?? this.id,
    draftId: draftId ?? this.draftId,
    noteRevision: noteRevision ?? this.noteRevision,
    source: source ?? this.source,
    message: message ?? this.message,
    status: status ?? this.status,
    clinicianEdit: clinicianEdit.present
        ? clinicianEdit.value
        : this.clinicianEdit,
  );
  FlagRow copyWithCompanion(DiscrepancyFlagsCompanion data) {
    return FlagRow(
      id: data.id.present ? data.id.value : this.id,
      draftId: data.draftId.present ? data.draftId.value : this.draftId,
      noteRevision: data.noteRevision.present
          ? data.noteRevision.value
          : this.noteRevision,
      source: data.source.present ? data.source.value : this.source,
      message: data.message.present ? data.message.value : this.message,
      status: data.status.present ? data.status.value : this.status,
      clinicianEdit: data.clinicianEdit.present
          ? data.clinicianEdit.value
          : this.clinicianEdit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FlagRow(')
          ..write('id: $id, ')
          ..write('draftId: $draftId, ')
          ..write('noteRevision: $noteRevision, ')
          ..write('source: $source, ')
          ..write('message: $message, ')
          ..write('status: $status, ')
          ..write('clinicianEdit: $clinicianEdit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    draftId,
    noteRevision,
    source,
    message,
    status,
    clinicianEdit,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FlagRow &&
          other.id == this.id &&
          other.draftId == this.draftId &&
          other.noteRevision == this.noteRevision &&
          other.source == this.source &&
          other.message == this.message &&
          other.status == this.status &&
          other.clinicianEdit == this.clinicianEdit);
}

class DiscrepancyFlagsCompanion extends UpdateCompanion<FlagRow> {
  final Value<String> id;
  final Value<String> draftId;
  final Value<int> noteRevision;
  final Value<FlagSource> source;
  final Value<String> message;
  final Value<FlagStatus> status;
  final Value<String?> clinicianEdit;
  final Value<int> rowid;
  const DiscrepancyFlagsCompanion({
    this.id = const Value.absent(),
    this.draftId = const Value.absent(),
    this.noteRevision = const Value.absent(),
    this.source = const Value.absent(),
    this.message = const Value.absent(),
    this.status = const Value.absent(),
    this.clinicianEdit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DiscrepancyFlagsCompanion.insert({
    required String id,
    required String draftId,
    required int noteRevision,
    required FlagSource source,
    required String message,
    this.status = const Value.absent(),
    this.clinicianEdit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       draftId = Value(draftId),
       noteRevision = Value(noteRevision),
       source = Value(source),
       message = Value(message);
  static Insertable<FlagRow> custom({
    Expression<String>? id,
    Expression<String>? draftId,
    Expression<int>? noteRevision,
    Expression<String>? source,
    Expression<String>? message,
    Expression<String>? status,
    Expression<String>? clinicianEdit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (draftId != null) 'draft_id': draftId,
      if (noteRevision != null) 'note_revision': noteRevision,
      if (source != null) 'source': source,
      if (message != null) 'message': message,
      if (status != null) 'status': status,
      if (clinicianEdit != null) 'clinician_edit': clinicianEdit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DiscrepancyFlagsCompanion copyWith({
    Value<String>? id,
    Value<String>? draftId,
    Value<int>? noteRevision,
    Value<FlagSource>? source,
    Value<String>? message,
    Value<FlagStatus>? status,
    Value<String?>? clinicianEdit,
    Value<int>? rowid,
  }) {
    return DiscrepancyFlagsCompanion(
      id: id ?? this.id,
      draftId: draftId ?? this.draftId,
      noteRevision: noteRevision ?? this.noteRevision,
      source: source ?? this.source,
      message: message ?? this.message,
      status: status ?? this.status,
      clinicianEdit: clinicianEdit ?? this.clinicianEdit,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (draftId.present) {
      map['draft_id'] = Variable<String>(draftId.value);
    }
    if (noteRevision.present) {
      map['note_revision'] = Variable<int>(noteRevision.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(
        $DiscrepancyFlagsTable.$convertersource.toSql(source.value),
      );
    }
    if (message.present) {
      map['message'] = Variable<String>(message.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(
        $DiscrepancyFlagsTable.$converterstatus.toSql(status.value),
      );
    }
    if (clinicianEdit.present) {
      map['clinician_edit'] = Variable<String>(clinicianEdit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DiscrepancyFlagsCompanion(')
          ..write('id: $id, ')
          ..write('draftId: $draftId, ')
          ..write('noteRevision: $noteRevision, ')
          ..write('source: $source, ')
          ..write('message: $message, ')
          ..write('status: $status, ')
          ..write('clinicianEdit: $clinicianEdit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $PatientsTable patients = $PatientsTable(this);
  late final $EncountersTable encounters = $EncountersTable(this);
  late final $AllergyIntolerancesTable allergyIntolerances =
      $AllergyIntolerancesTable(this);
  late final $MedicationRequestsTable medicationRequests =
      $MedicationRequestsTable(this);
  late final $MedicationAdministrationsTable medicationAdministrations =
      $MedicationAdministrationsTable(this);
  late final $ObservationsTable observations = $ObservationsTable(this);
  late final $CareTasksTable careTasks = $CareTasksTable(this);
  late final $HandoffDraftsTable handoffDrafts = $HandoffDraftsTable(this);
  late final $DiscrepancyFlagsTable discrepancyFlags = $DiscrepancyFlagsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    patients,
    encounters,
    allergyIntolerances,
    medicationRequests,
    medicationAdministrations,
    observations,
    careTasks,
    handoffDrafts,
    discrepancyFlags,
  ];
}

typedef $$PatientsTableCreateCompanionBuilder = PatientsCompanion Function({
  required String id,
  required String name,
  required String mrn,
  required DateTime birthDate,
  Value<int> rowid,
});
typedef $$PatientsTableUpdateCompanionBuilder = PatientsCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> mrn,
  Value<DateTime> birthDate,
  Value<int> rowid,
});

final class $$PatientsTableReferences
    extends BaseReferences<_$AppDatabase, $PatientsTable, Patient> {
  $$PatientsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$EncountersTable, List<Encounter>>
  _encountersRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.encounters,
    aliasName: 'patients__id__encounters__patient_id',
  );

  $$EncountersTableProcessedTableManager get encountersRefs {
    final manager = $$EncountersTableTableManager(
      $_db,
      $_db.encounters,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_encountersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $AllergyIntolerancesTable,
    List<AllergyIntolerance>
  >
  _allergyIntolerancesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.allergyIntolerances,
        aliasName: 'patients__id__allergy_intolerances__patient_id',
      );

  $$AllergyIntolerancesTableProcessedTableManager get allergyIntolerancesRefs {
    final manager = $$AllergyIntolerancesTableTableManager(
      $_db,
      $_db.allergyIntolerances,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _allergyIntolerancesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MedicationRequestsTable, List<MedicationRequest>>
  _medicationRequestsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationRequests,
        aliasName: 'patients__id__medication_requests__patient_id',
      );

  $$MedicationRequestsTableProcessedTableManager get medicationRequestsRefs {
    final manager = $$MedicationRequestsTableTableManager(
      $_db,
      $_db.medicationRequests,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationRequestsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $MedicationAdministrationsTable,
    List<MedicationAdministration>
  >
  _medicationAdministrationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationAdministrations,
        aliasName: 'patients__id__medication_administrations__patient_id',
      );

  $$MedicationAdministrationsTableProcessedTableManager
  get medicationAdministrationsRefs {
    final manager = $$MedicationAdministrationsTableTableManager(
      $_db,
      $_db.medicationAdministrations,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationAdministrationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ObservationsTable, List<Observation>>
  _observationsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.observations,
    aliasName: 'patients__id__observations__patient_id',
  );

  $$ObservationsTableProcessedTableManager get observationsRefs {
    final manager = $$ObservationsTableTableManager(
      $_db,
      $_db.observations,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_observationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$CareTasksTable, List<CareTask>>
  _careTasksRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.careTasks,
    aliasName: 'patients__id__care_tasks__patient_id',
  );

  $$CareTasksTableProcessedTableManager get careTasksRefs {
    final manager = $$CareTasksTableTableManager(
      $_db,
      $_db.careTasks,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_careTasksRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HandoffDraftsTable, List<DraftRow>>
  _handoffDraftsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.handoffDrafts,
    aliasName: 'patients__id__handoff_drafts__patient_id',
  );

  $$HandoffDraftsTableProcessedTableManager get handoffDraftsRefs {
    final manager = $$HandoffDraftsTableTableManager(
      $_db,
      $_db.handoffDrafts,
    ).filter((f) => f.patientId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_handoffDraftsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PatientsTableFilterComposer
    extends Composer<_$AppDatabase, $PatientsTable> {
  $$PatientsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mrn => $composableBuilder(
    column: $table.mrn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> encountersRefs(
    Expression<bool> Function($$EncountersTableFilterComposer f) f,
  ) {
    final $$EncountersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.encounters,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EncountersTableFilterComposer(
            $db: $db,
            $table: $db.encounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> allergyIntolerancesRefs(
    Expression<bool> Function($$AllergyIntolerancesTableFilterComposer f) f,
  ) {
    final $$AllergyIntolerancesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.allergyIntolerances,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$AllergyIntolerancesTableFilterComposer(
            $db: $db,
            $table: $db.allergyIntolerances,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicationRequestsRefs(
    Expression<bool> Function($$MedicationRequestsTableFilterComposer f) f,
  ) {
    final $$MedicationRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.medicationRequests,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationRequestsTableFilterComposer(
            $db: $db,
            $table: $db.medicationRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> medicationAdministrationsRefs(
    Expression<bool> Function($$MedicationAdministrationsTableFilterComposer f)
    f,
  ) {
    final $$MedicationAdministrationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationAdministrations,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationAdministrationsTableFilterComposer(
                $db: $db,
                $table: $db.medicationAdministrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> observationsRefs(
    Expression<bool> Function($$ObservationsTableFilterComposer f) f,
  ) {
    final $$ObservationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableFilterComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> careTasksRefs(
    Expression<bool> Function($$CareTasksTableFilterComposer f) f,
  ) {
    final $$CareTasksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careTasks,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareTasksTableFilterComposer(
            $db: $db,
            $table: $db.careTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> handoffDraftsRefs(
    Expression<bool> Function($$HandoffDraftsTableFilterComposer f) f,
  ) {
    final $$HandoffDraftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.handoffDrafts,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HandoffDraftsTableFilterComposer(
            $db: $db,
            $table: $db.handoffDrafts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PatientsTableOrderingComposer
    extends Composer<_$AppDatabase, $PatientsTable> {
  $$PatientsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mrn => $composableBuilder(
    column: $table.mrn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PatientsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PatientsTable> {
  $$PatientsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get mrn =>
      $composableBuilder(column: $table.mrn, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  Expression<T> encountersRefs<T extends Object>(
    Expression<T> Function($$EncountersTableAnnotationComposer a) f,
  ) {
    final $$EncountersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.encounters,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$EncountersTableAnnotationComposer(
            $db: $db,
            $table: $db.encounters,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> allergyIntolerancesRefs<T extends Object>(
    Expression<T> Function($$AllergyIntolerancesTableAnnotationComposer a) f,
  ) {
    final $$AllergyIntolerancesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.allergyIntolerances,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AllergyIntolerancesTableAnnotationComposer(
                $db: $db,
                $table: $db.allergyIntolerances,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> medicationRequestsRefs<T extends Object>(
    Expression<T> Function($$MedicationRequestsTableAnnotationComposer a) f,
  ) {
    final $$MedicationRequestsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationRequests,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationRequestsTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationRequests,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> medicationAdministrationsRefs<T extends Object>(
    Expression<T> Function($$MedicationAdministrationsTableAnnotationComposer a)
    f,
  ) {
    final $$MedicationAdministrationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationAdministrations,
          getReferencedColumn: (t) => t.patientId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationAdministrationsTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationAdministrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> observationsRefs<T extends Object>(
    Expression<T> Function($$ObservationsTableAnnotationComposer a) f,
  ) {
    final $$ObservationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.observations,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ObservationsTableAnnotationComposer(
            $db: $db,
            $table: $db.observations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> careTasksRefs<T extends Object>(
    Expression<T> Function($$CareTasksTableAnnotationComposer a) f,
  ) {
    final $$CareTasksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.careTasks,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CareTasksTableAnnotationComposer(
            $db: $db,
            $table: $db.careTasks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> handoffDraftsRefs<T extends Object>(
    Expression<T> Function($$HandoffDraftsTableAnnotationComposer a) f,
  ) {
    final $$HandoffDraftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.handoffDrafts,
      getReferencedColumn: (t) => t.patientId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HandoffDraftsTableAnnotationComposer(
            $db: $db,
            $table: $db.handoffDrafts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PatientsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PatientsTable,
          Patient,
          $$PatientsTableFilterComposer,
          $$PatientsTableOrderingComposer,
          $$PatientsTableAnnotationComposer,
          $$PatientsTableCreateCompanionBuilder,
          $$PatientsTableUpdateCompanionBuilder,
          (Patient, $$PatientsTableReferences),
          Patient,
          PrefetchHooks Function({
            bool encountersRefs,
            bool allergyIntolerancesRefs,
            bool medicationRequestsRefs,
            bool medicationAdministrationsRefs,
            bool observationsRefs,
            bool careTasksRefs,
            bool handoffDraftsRefs,
          })
        > {
  $$PatientsTableTableManager(_$AppDatabase db, $PatientsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> mrn = const Value.absent(),
                Value<DateTime> birthDate = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientsCompanion(
                id: id,
                name: name,
                mrn: mrn,
                birthDate: birthDate,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String mrn,
                required DateTime birthDate,
                Value<int> rowid = const Value.absent(),
              }) => PatientsCompanion.insert(
                id: id,
                name: name,
                mrn: mrn,
                birthDate: birthDate,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PatientsTable, Patient>(table),
                  $$PatientsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                encountersRefs = false,
                allergyIntolerancesRefs = false,
                medicationRequestsRefs = false,
                medicationAdministrationsRefs = false,
                observationsRefs = false,
                careTasksRefs = false,
                handoffDraftsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (encountersRefs) db.encounters,
                    if (allergyIntolerancesRefs) db.allergyIntolerances,
                    if (medicationRequestsRefs) db.medicationRequests,
                    if (medicationAdministrationsRefs)
                      db.medicationAdministrations,
                    if (observationsRefs) db.observations,
                    if (careTasksRefs) db.careTasks,
                    if (handoffDraftsRefs) db.handoffDrafts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (encountersRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          Encounter,
                          $EncountersTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._encountersRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).encountersRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                      if (allergyIntolerancesRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          AllergyIntolerance,
                          $AllergyIntolerancesTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._allergyIntolerancesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).allergyIntolerancesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                      if (medicationRequestsRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          MedicationRequest,
                          $MedicationRequestsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._medicationRequestsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).medicationRequestsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                      if (medicationAdministrationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          MedicationAdministration,
                          $MedicationAdministrationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._medicationAdministrationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).medicationAdministrationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                      if (observationsRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          Observation,
                          $ObservationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._observationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).observationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                      if (careTasksRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          CareTask,
                          $CareTasksTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._careTasksRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).careTasksRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                      if (handoffDraftsRefs)
                        await $_getPrefetchedDataByColumns<
                          Patient,
                          $PatientsTable,
                          DraftRow,
                          $HandoffDraftsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PatientsTableReferences
                              ._handoffDraftsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PatientsTableReferences(
                                db,
                                table,
                                p0,
                              ).handoffDraftsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'patient_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PatientsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PatientsTable,
      Patient,
      $$PatientsTableFilterComposer,
      $$PatientsTableOrderingComposer,
      $$PatientsTableAnnotationComposer,
      $$PatientsTableCreateCompanionBuilder,
      $$PatientsTableUpdateCompanionBuilder,
      (Patient, $$PatientsTableReferences),
      Patient,
      PrefetchHooks Function({
        bool encountersRefs,
        bool allergyIntolerancesRefs,
        bool medicationRequestsRefs,
        bool medicationAdministrationsRefs,
        bool observationsRefs,
        bool careTasksRefs,
        bool handoffDraftsRefs,
      })
    >;
typedef $$EncountersTableCreateCompanionBuilder = EncountersCompanion Function({
  required String id,
  required String patientId,
  required String ward,
  required String bed,
  required DateTime start,
  Value<int> rowid,
});
typedef $$EncountersTableUpdateCompanionBuilder = EncountersCompanion Function({
  Value<String> id,
  Value<String> patientId,
  Value<String> ward,
  Value<String> bed,
  Value<DateTime> start,
  Value<int> rowid,
});

final class $$EncountersTableReferences
    extends BaseReferences<_$AppDatabase, $EncountersTable, Encounter> {
  $$EncountersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias('encounters__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$EncountersTableFilterComposer
    extends Composer<_$AppDatabase, $EncountersTable> {
  $$EncountersTableFilterComposer({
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

  ColumnFilters<String> get ward => $composableBuilder(
    column: $table.ward,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bed => $composableBuilder(
    column: $table.bed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EncountersTableOrderingComposer
    extends Composer<_$AppDatabase, $EncountersTable> {
  $$EncountersTableOrderingComposer({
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

  ColumnOrderings<String> get ward => $composableBuilder(
    column: $table.ward,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bed => $composableBuilder(
    column: $table.bed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get start => $composableBuilder(
    column: $table.start,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EncountersTableAnnotationComposer
    extends Composer<_$AppDatabase, $EncountersTable> {
  $$EncountersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get ward =>
      $composableBuilder(column: $table.ward, builder: (column) => column);

  GeneratedColumn<String> get bed =>
      $composableBuilder(column: $table.bed, builder: (column) => column);

  GeneratedColumn<DateTime> get start =>
      $composableBuilder(column: $table.start, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$EncountersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $EncountersTable,
          Encounter,
          $$EncountersTableFilterComposer,
          $$EncountersTableOrderingComposer,
          $$EncountersTableAnnotationComposer,
          $$EncountersTableCreateCompanionBuilder,
          $$EncountersTableUpdateCompanionBuilder,
          (Encounter, $$EncountersTableReferences),
          Encounter,
          PrefetchHooks Function({bool patientId})
        > {
  $$EncountersTableTableManager(_$AppDatabase db, $EncountersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$EncountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$EncountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$EncountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> ward = const Value.absent(),
                Value<String> bed = const Value.absent(),
                Value<DateTime> start = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => EncountersCompanion(
                id: id,
                patientId: patientId,
                ward: ward,
                bed: bed,
                start: start,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String ward,
                required String bed,
                required DateTime start,
                Value<int> rowid = const Value.absent(),
              }) => EncountersCompanion.insert(
                id: id,
                patientId: patientId,
                ward: ward,
                bed: bed,
                start: start,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$EncountersTable, Encounter>(table),
                  $$EncountersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false}) {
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
                    if (patientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.patientId,
                        referencedTable: $$EncountersTableReferences
                            ._patientIdTable(db),
                        referencedColumn: $$EncountersTableReferences
                            ._patientIdTable(db)
                            .id,
                      ) as T;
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

typedef $$EncountersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $EncountersTable,
      Encounter,
      $$EncountersTableFilterComposer,
      $$EncountersTableOrderingComposer,
      $$EncountersTableAnnotationComposer,
      $$EncountersTableCreateCompanionBuilder,
      $$EncountersTableUpdateCompanionBuilder,
      (Encounter, $$EncountersTableReferences),
      Encounter,
      PrefetchHooks Function({bool patientId})
    >;
typedef $$AllergyIntolerancesTableCreateCompanionBuilder =
    AllergyIntolerancesCompanion Function({
      required String id,
      required String patientId,
      Value<String?> substance,
      Value<bool> noKnownAllergy,
      Value<int> rowid,
    });
typedef $$AllergyIntolerancesTableUpdateCompanionBuilder =
    AllergyIntolerancesCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String?> substance,
      Value<bool> noKnownAllergy,
      Value<int> rowid,
    });

final class $$AllergyIntolerancesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AllergyIntolerancesTable,
          AllergyIntolerance
        > {
  $$AllergyIntolerancesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias('allergy_intolerances__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$AllergyIntolerancesTableFilterComposer
    extends Composer<_$AppDatabase, $AllergyIntolerancesTable> {
  $$AllergyIntolerancesTableFilterComposer({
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

  ColumnFilters<String> get substance => $composableBuilder(
    column: $table.substance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get noKnownAllergy => $composableBuilder(
    column: $table.noKnownAllergy,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AllergyIntolerancesTableOrderingComposer
    extends Composer<_$AppDatabase, $AllergyIntolerancesTable> {
  $$AllergyIntolerancesTableOrderingComposer({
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

  ColumnOrderings<String> get substance => $composableBuilder(
    column: $table.substance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get noKnownAllergy => $composableBuilder(
    column: $table.noKnownAllergy,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AllergyIntolerancesTableAnnotationComposer
    extends Composer<_$AppDatabase, $AllergyIntolerancesTable> {
  $$AllergyIntolerancesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get substance =>
      $composableBuilder(column: $table.substance, builder: (column) => column);

  GeneratedColumn<bool> get noKnownAllergy => $composableBuilder(
    column: $table.noKnownAllergy,
    builder: (column) => column,
  );

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$AllergyIntolerancesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AllergyIntolerancesTable,
          AllergyIntolerance,
          $$AllergyIntolerancesTableFilterComposer,
          $$AllergyIntolerancesTableOrderingComposer,
          $$AllergyIntolerancesTableAnnotationComposer,
          $$AllergyIntolerancesTableCreateCompanionBuilder,
          $$AllergyIntolerancesTableUpdateCompanionBuilder,
          (AllergyIntolerance, $$AllergyIntolerancesTableReferences),
          AllergyIntolerance,
          PrefetchHooks Function({bool patientId})
        > {
  $$AllergyIntolerancesTableTableManager(
    _$AppDatabase db,
    $AllergyIntolerancesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AllergyIntolerancesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AllergyIntolerancesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AllergyIntolerancesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String?> substance = const Value.absent(),
                Value<bool> noKnownAllergy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AllergyIntolerancesCompanion(
                id: id,
                patientId: patientId,
                substance: substance,
                noKnownAllergy: noKnownAllergy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                Value<String?> substance = const Value.absent(),
                Value<bool> noKnownAllergy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AllergyIntolerancesCompanion.insert(
                id: id,
                patientId: patientId,
                substance: substance,
                noKnownAllergy: noKnownAllergy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$AllergyIntolerancesTable, AllergyIntolerance>(
                    table,
                  ),
                  $$AllergyIntolerancesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false}) {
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
                    if (patientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.patientId,
                        referencedTable: $$AllergyIntolerancesTableReferences
                            ._patientIdTable(db),
                        referencedColumn: $$AllergyIntolerancesTableReferences
                            ._patientIdTable(db)
                            .id,
                      ) as T;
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

typedef $$AllergyIntolerancesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AllergyIntolerancesTable,
      AllergyIntolerance,
      $$AllergyIntolerancesTableFilterComposer,
      $$AllergyIntolerancesTableOrderingComposer,
      $$AllergyIntolerancesTableAnnotationComposer,
      $$AllergyIntolerancesTableCreateCompanionBuilder,
      $$AllergyIntolerancesTableUpdateCompanionBuilder,
      (AllergyIntolerance, $$AllergyIntolerancesTableReferences),
      AllergyIntolerance,
      PrefetchHooks Function({bool patientId})
    >;
typedef $$MedicationRequestsTableCreateCompanionBuilder =
    MedicationRequestsCompanion Function({
      required String id,
      required String patientId,
      required String medication,
      required String dosage,
      required String status,
      Value<int> rowid,
    });
typedef $$MedicationRequestsTableUpdateCompanionBuilder =
    MedicationRequestsCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String> medication,
      Value<String> dosage,
      Value<String> status,
      Value<int> rowid,
    });

final class $$MedicationRequestsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MedicationRequestsTable,
          MedicationRequest
        > {
  $$MedicationRequestsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias('medication_requests__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<
    $MedicationAdministrationsTable,
    List<MedicationAdministration>
  >
  _medicationAdministrationsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.medicationAdministrations,
        aliasName:
            'medication_requests__id__medication_administrations__request_id',
      );

  $$MedicationAdministrationsTableProcessedTableManager
  get medicationAdministrationsRefs {
    final manager = $$MedicationAdministrationsTableTableManager(
      $_db,
      $_db.medicationAdministrations,
    ).filter((f) => f.requestId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _medicationAdministrationsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MedicationRequestsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationRequestsTable> {
  $$MedicationRequestsTableFilterComposer({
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

  ColumnFilters<String> get medication => $composableBuilder(
    column: $table.medication,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> medicationAdministrationsRefs(
    Expression<bool> Function($$MedicationAdministrationsTableFilterComposer f)
    f,
  ) {
    final $$MedicationAdministrationsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationAdministrations,
          getReferencedColumn: (t) => t.requestId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationAdministrationsTableFilterComposer(
                $db: $db,
                $table: $db.medicationAdministrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MedicationRequestsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationRequestsTable> {
  $$MedicationRequestsTableOrderingComposer({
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

  ColumnOrderings<String> get medication => $composableBuilder(
    column: $table.medication,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dosage => $composableBuilder(
    column: $table.dosage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationRequestsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationRequestsTable> {
  $$MedicationRequestsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get medication => $composableBuilder(
    column: $table.medication,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dosage =>
      $composableBuilder(column: $table.dosage, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> medicationAdministrationsRefs<T extends Object>(
    Expression<T> Function($$MedicationAdministrationsTableAnnotationComposer a)
    f,
  ) {
    final $$MedicationAdministrationsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.medicationAdministrations,
          getReferencedColumn: (t) => t.requestId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationAdministrationsTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationAdministrations,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$MedicationRequestsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationRequestsTable,
          MedicationRequest,
          $$MedicationRequestsTableFilterComposer,
          $$MedicationRequestsTableOrderingComposer,
          $$MedicationRequestsTableAnnotationComposer,
          $$MedicationRequestsTableCreateCompanionBuilder,
          $$MedicationRequestsTableUpdateCompanionBuilder,
          (MedicationRequest, $$MedicationRequestsTableReferences),
          MedicationRequest,
          PrefetchHooks Function({
            bool patientId,
            bool medicationAdministrationsRefs,
          })
        > {
  $$MedicationRequestsTableTableManager(
    _$AppDatabase db,
    $MedicationRequestsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationRequestsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicationRequestsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicationRequestsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> medication = const Value.absent(),
                Value<String> dosage = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationRequestsCompanion(
                id: id,
                patientId: patientId,
                medication: medication,
                dosage: dosage,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String medication,
                required String dosage,
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => MedicationRequestsCompanion.insert(
                id: id,
                patientId: patientId,
                medication: medication,
                dosage: dosage,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MedicationRequestsTable, MedicationRequest>(
                    table,
                  ),
                  $$MedicationRequestsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, medicationAdministrationsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (medicationAdministrationsRefs)
                      db.medicationAdministrations,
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
                        if (patientId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.patientId,
                            referencedTable: $$MedicationRequestsTableReferences
                                ._patientIdTable(db),
                            referencedColumn:
                                $$MedicationRequestsTableReferences
                                    ._patientIdTable(db)
                                    .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (medicationAdministrationsRefs)
                        await $_getPrefetchedDataByColumns<
                          MedicationRequest,
                          $MedicationRequestsTable,
                          MedicationAdministration,
                          $MedicationAdministrationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MedicationRequestsTableReferences
                              ._medicationAdministrationsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MedicationRequestsTableReferences(
                                db,
                                table,
                                p0,
                              ).medicationAdministrationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'request_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MedicationRequestsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationRequestsTable,
      MedicationRequest,
      $$MedicationRequestsTableFilterComposer,
      $$MedicationRequestsTableOrderingComposer,
      $$MedicationRequestsTableAnnotationComposer,
      $$MedicationRequestsTableCreateCompanionBuilder,
      $$MedicationRequestsTableUpdateCompanionBuilder,
      (MedicationRequest, $$MedicationRequestsTableReferences),
      MedicationRequest,
      PrefetchHooks Function({
        bool patientId,
        bool medicationAdministrationsRefs,
      })
    >;
typedef $$MedicationAdministrationsTableCreateCompanionBuilder =
    MedicationAdministrationsCompanion Function({
      required String id,
      required String patientId,
      required String requestId,
      required String status,
      Value<String?> reason,
      required DateTime effective,
      Value<int> rowid,
    });
typedef $$MedicationAdministrationsTableUpdateCompanionBuilder =
    MedicationAdministrationsCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String> requestId,
      Value<String> status,
      Value<String?> reason,
      Value<DateTime> effective,
      Value<int> rowid,
    });

final class $$MedicationAdministrationsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $MedicationAdministrationsTable,
          MedicationAdministration
        > {
  $$MedicationAdministrationsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTable _patientIdTable(_$AppDatabase db) => db.patients
      .createAlias('medication_administrations__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MedicationRequestsTable _requestIdTable(_$AppDatabase db) =>
      db.medicationRequests.createAlias(
        'medication_administrations__request_id__medication_requests__id',
      );

  $$MedicationRequestsTableProcessedTableManager get requestId {
    final $_column = $_itemColumn<String>('request_id')!;

    final manager = $$MedicationRequestsTableTableManager(
      $_db,
      $_db.medicationRequests,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_requestIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MedicationAdministrationsTableFilterComposer
    extends Composer<_$AppDatabase, $MedicationAdministrationsTable> {
  $$MedicationAdministrationsTableFilterComposer({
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

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effective => $composableBuilder(
    column: $table.effective,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationRequestsTableFilterComposer get requestId {
    final $$MedicationRequestsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.medicationRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationRequestsTableFilterComposer(
            $db: $db,
            $table: $db.medicationRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationAdministrationsTableOrderingComposer
    extends Composer<_$AppDatabase, $MedicationAdministrationsTable> {
  $$MedicationAdministrationsTableOrderingComposer({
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

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effective => $composableBuilder(
    column: $table.effective,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationRequestsTableOrderingComposer get requestId {
    final $$MedicationRequestsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.requestId,
      referencedTable: $db.medicationRequests,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MedicationRequestsTableOrderingComposer(
            $db: $db,
            $table: $db.medicationRequests,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MedicationAdministrationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MedicationAdministrationsTable> {
  $$MedicationAdministrationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<DateTime> get effective =>
      $composableBuilder(column: $table.effective, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MedicationRequestsTableAnnotationComposer get requestId {
    final $$MedicationRequestsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.requestId,
          referencedTable: $db.medicationRequests,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$MedicationRequestsTableAnnotationComposer(
                $db: $db,
                $table: $db.medicationRequests,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$MedicationAdministrationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MedicationAdministrationsTable,
          MedicationAdministration,
          $$MedicationAdministrationsTableFilterComposer,
          $$MedicationAdministrationsTableOrderingComposer,
          $$MedicationAdministrationsTableAnnotationComposer,
          $$MedicationAdministrationsTableCreateCompanionBuilder,
          $$MedicationAdministrationsTableUpdateCompanionBuilder,
          (
            MedicationAdministration,
            $$MedicationAdministrationsTableReferences,
          ),
          MedicationAdministration,
          PrefetchHooks Function({bool patientId, bool requestId})
        > {
  $$MedicationAdministrationsTableTableManager(
    _$AppDatabase db,
    $MedicationAdministrationsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicationAdministrationsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$MedicationAdministrationsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$MedicationAdministrationsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> requestId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<DateTime> effective = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MedicationAdministrationsCompanion(
                id: id,
                patientId: patientId,
                requestId: requestId,
                status: status,
                reason: reason,
                effective: effective,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String requestId,
                required String status,
                Value<String?> reason = const Value.absent(),
                required DateTime effective,
                Value<int> rowid = const Value.absent(),
              }) => MedicationAdministrationsCompanion.insert(
                id: id,
                patientId: patientId,
                requestId: requestId,
                status: status,
                reason: reason,
                effective: effective,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $MedicationAdministrationsTable,
                    MedicationAdministration
                  >(table),
                  $$MedicationAdministrationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false, requestId = false}) {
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
                    if (patientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.patientId,
                        referencedTable:
                            $$MedicationAdministrationsTableReferences
                                ._patientIdTable(db),
                        referencedColumn:
                            $$MedicationAdministrationsTableReferences
                                ._patientIdTable(db)
                                .id,
                      ) as T;
                    }
                    if (requestId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.requestId,
                        referencedTable:
                            $$MedicationAdministrationsTableReferences
                                ._requestIdTable(db),
                        referencedColumn:
                            $$MedicationAdministrationsTableReferences
                                ._requestIdTable(db)
                                .id,
                      ) as T;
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

typedef $$MedicationAdministrationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MedicationAdministrationsTable,
      MedicationAdministration,
      $$MedicationAdministrationsTableFilterComposer,
      $$MedicationAdministrationsTableOrderingComposer,
      $$MedicationAdministrationsTableAnnotationComposer,
      $$MedicationAdministrationsTableCreateCompanionBuilder,
      $$MedicationAdministrationsTableUpdateCompanionBuilder,
      (MedicationAdministration, $$MedicationAdministrationsTableReferences),
      MedicationAdministration,
      PrefetchHooks Function({bool patientId, bool requestId})
    >;
typedef $$ObservationsTableCreateCompanionBuilder =
    ObservationsCompanion Function({
      required String id,
      required String patientId,
      required String code,
      required String value,
      required DateTime effective,
      Value<int> rowid,
    });
typedef $$ObservationsTableUpdateCompanionBuilder =
    ObservationsCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String> code,
      Value<String> value,
      Value<DateTime> effective,
      Value<int> rowid,
    });

final class $$ObservationsTableReferences
    extends BaseReferences<_$AppDatabase, $ObservationsTable, Observation> {
  $$ObservationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias('observations__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ObservationsTableFilterComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableFilterComposer({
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

  ColumnFilters<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get effective => $composableBuilder(
    column: $table.effective,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObservationsTableOrderingComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableOrderingComposer({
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

  ColumnOrderings<String> get code => $composableBuilder(
    column: $table.code,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get effective => $composableBuilder(
    column: $table.effective,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObservationsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ObservationsTable> {
  $$ObservationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get code =>
      $composableBuilder(column: $table.code, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get effective =>
      $composableBuilder(column: $table.effective, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ObservationsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ObservationsTable,
          Observation,
          $$ObservationsTableFilterComposer,
          $$ObservationsTableOrderingComposer,
          $$ObservationsTableAnnotationComposer,
          $$ObservationsTableCreateCompanionBuilder,
          $$ObservationsTableUpdateCompanionBuilder,
          (Observation, $$ObservationsTableReferences),
          Observation,
          PrefetchHooks Function({bool patientId})
        > {
  $$ObservationsTableTableManager(_$AppDatabase db, $ObservationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ObservationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ObservationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ObservationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> code = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> effective = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ObservationsCompanion(
                id: id,
                patientId: patientId,
                code: code,
                value: value,
                effective: effective,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String code,
                required String value,
                required DateTime effective,
                Value<int> rowid = const Value.absent(),
              }) => ObservationsCompanion.insert(
                id: id,
                patientId: patientId,
                code: code,
                value: value,
                effective: effective,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ObservationsTable, Observation>(table),
                  $$ObservationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false}) {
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
                    if (patientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.patientId,
                        referencedTable: $$ObservationsTableReferences
                            ._patientIdTable(db),
                        referencedColumn: $$ObservationsTableReferences
                            ._patientIdTable(db)
                            .id,
                      ) as T;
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

typedef $$ObservationsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ObservationsTable,
      Observation,
      $$ObservationsTableFilterComposer,
      $$ObservationsTableOrderingComposer,
      $$ObservationsTableAnnotationComposer,
      $$ObservationsTableCreateCompanionBuilder,
      $$ObservationsTableUpdateCompanionBuilder,
      (Observation, $$ObservationsTableReferences),
      Observation,
      PrefetchHooks Function({bool patientId})
    >;
typedef $$CareTasksTableCreateCompanionBuilder = CareTasksCompanion Function({
  required String id,
  required String patientId,
  required String description,
  required String status,
  Value<int> rowid,
});
typedef $$CareTasksTableUpdateCompanionBuilder = CareTasksCompanion Function({
  Value<String> id,
  Value<String> patientId,
  Value<String> description,
  Value<String> status,
  Value<int> rowid,
});

final class $$CareTasksTableReferences
    extends BaseReferences<_$AppDatabase, $CareTasksTable, CareTask> {
  $$CareTasksTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias('care_tasks__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$CareTasksTableFilterComposer
    extends Composer<_$AppDatabase, $CareTasksTable> {
  $$CareTasksTableFilterComposer({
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

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareTasksTableOrderingComposer
    extends Composer<_$AppDatabase, $CareTasksTable> {
  $$CareTasksTableOrderingComposer({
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

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareTasksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CareTasksTable> {
  $$CareTasksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$CareTasksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CareTasksTable,
          CareTask,
          $$CareTasksTableFilterComposer,
          $$CareTasksTableOrderingComposer,
          $$CareTasksTableAnnotationComposer,
          $$CareTasksTableCreateCompanionBuilder,
          $$CareTasksTableUpdateCompanionBuilder,
          (CareTask, $$CareTasksTableReferences),
          CareTask,
          PrefetchHooks Function({bool patientId})
        > {
  $$CareTasksTableTableManager(_$AppDatabase db, $CareTasksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CareTasksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CareTasksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CareTasksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CareTasksCompanion(
                id: id,
                patientId: patientId,
                description: description,
                status: status,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String description,
                required String status,
                Value<int> rowid = const Value.absent(),
              }) => CareTasksCompanion.insert(
                id: id,
                patientId: patientId,
                description: description,
                status: status,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CareTasksTable, CareTask>(table),
                  $$CareTasksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({patientId = false}) {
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
                    if (patientId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.patientId,
                        referencedTable: $$CareTasksTableReferences
                            ._patientIdTable(db),
                        referencedColumn: $$CareTasksTableReferences
                            ._patientIdTable(db)
                            .id,
                      ) as T;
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

typedef $$CareTasksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CareTasksTable,
      CareTask,
      $$CareTasksTableFilterComposer,
      $$CareTasksTableOrderingComposer,
      $$CareTasksTableAnnotationComposer,
      $$CareTasksTableCreateCompanionBuilder,
      $$CareTasksTableUpdateCompanionBuilder,
      (CareTask, $$CareTasksTableReferences),
      CareTask,
      PrefetchHooks Function({bool patientId})
    >;
typedef $$HandoffDraftsTableCreateCompanionBuilder =
    HandoffDraftsCompanion Function({
      required String id,
      required String patientId,
      required String note,
      Value<int> noteRevision,
      Value<int?> aiCheckedRevision,
      Value<SyncStatus> syncStatus,
      Value<DateTime?> signedOffAt,
      Value<String?> signedOffBy,
      Value<int> rowid,
    });
typedef $$HandoffDraftsTableUpdateCompanionBuilder =
    HandoffDraftsCompanion Function({
      Value<String> id,
      Value<String> patientId,
      Value<String> note,
      Value<int> noteRevision,
      Value<int?> aiCheckedRevision,
      Value<SyncStatus> syncStatus,
      Value<DateTime?> signedOffAt,
      Value<String?> signedOffBy,
      Value<int> rowid,
    });

final class $$HandoffDraftsTableReferences
    extends BaseReferences<_$AppDatabase, $HandoffDraftsTable, DraftRow> {
  $$HandoffDraftsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PatientsTable _patientIdTable(_$AppDatabase db) =>
      db.patients.createAlias('handoff_drafts__patient_id__patients__id');

  $$PatientsTableProcessedTableManager get patientId {
    final $_column = $_itemColumn<String>('patient_id')!;

    final manager = $$PatientsTableTableManager(
      $_db,
      $_db.patients,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_patientIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DiscrepancyFlagsTable, List<FlagRow>>
  _discrepancyFlagsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.discrepancyFlags,
    aliasName: 'handoff_drafts__id__discrepancy_flags__draft_id',
  );

  $$DiscrepancyFlagsTableProcessedTableManager get discrepancyFlagsRefs {
    final manager = $$DiscrepancyFlagsTableTableManager(
      $_db,
      $_db.discrepancyFlags,
    ).filter((f) => f.draftId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _discrepancyFlagsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$HandoffDraftsTableFilterComposer
    extends Composer<_$AppDatabase, $HandoffDraftsTable> {
  $$HandoffDraftsTableFilterComposer({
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

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get noteRevision => $composableBuilder(
    column: $table.noteRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get aiCheckedRevision => $composableBuilder(
    column: $table.aiCheckedRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<SyncStatus, SyncStatus, String>
  get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<DateTime> get signedOffAt => $composableBuilder(
    column: $table.signedOffAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get signedOffBy => $composableBuilder(
    column: $table.signedOffBy,
    builder: (column) => ColumnFilters(column),
  );

  $$PatientsTableFilterComposer get patientId {
    final $$PatientsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableFilterComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> discrepancyFlagsRefs(
    Expression<bool> Function($$DiscrepancyFlagsTableFilterComposer f) f,
  ) {
    final $$DiscrepancyFlagsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.discrepancyFlags,
      getReferencedColumn: (t) => t.draftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiscrepancyFlagsTableFilterComposer(
            $db: $db,
            $table: $db.discrepancyFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HandoffDraftsTableOrderingComposer
    extends Composer<_$AppDatabase, $HandoffDraftsTable> {
  $$HandoffDraftsTableOrderingComposer({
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

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get noteRevision => $composableBuilder(
    column: $table.noteRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get aiCheckedRevision => $composableBuilder(
    column: $table.aiCheckedRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get signedOffAt => $composableBuilder(
    column: $table.signedOffAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get signedOffBy => $composableBuilder(
    column: $table.signedOffBy,
    builder: (column) => ColumnOrderings(column),
  );

  $$PatientsTableOrderingComposer get patientId {
    final $$PatientsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableOrderingComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HandoffDraftsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HandoffDraftsTable> {
  $$HandoffDraftsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  GeneratedColumn<int> get noteRevision => $composableBuilder(
    column: $table.noteRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get aiCheckedRevision => $composableBuilder(
    column: $table.aiCheckedRevision,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<SyncStatus, String> get syncStatus =>
      $composableBuilder(
        column: $table.syncStatus,
        builder: (column) => column,
      );

  GeneratedColumn<DateTime> get signedOffAt => $composableBuilder(
    column: $table.signedOffAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get signedOffBy => $composableBuilder(
    column: $table.signedOffBy,
    builder: (column) => column,
  );

  $$PatientsTableAnnotationComposer get patientId {
    final $$PatientsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.patientId,
      referencedTable: $db.patients,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PatientsTableAnnotationComposer(
            $db: $db,
            $table: $db.patients,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> discrepancyFlagsRefs<T extends Object>(
    Expression<T> Function($$DiscrepancyFlagsTableAnnotationComposer a) f,
  ) {
    final $$DiscrepancyFlagsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.discrepancyFlags,
      getReferencedColumn: (t) => t.draftId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DiscrepancyFlagsTableAnnotationComposer(
            $db: $db,
            $table: $db.discrepancyFlags,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$HandoffDraftsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HandoffDraftsTable,
          DraftRow,
          $$HandoffDraftsTableFilterComposer,
          $$HandoffDraftsTableOrderingComposer,
          $$HandoffDraftsTableAnnotationComposer,
          $$HandoffDraftsTableCreateCompanionBuilder,
          $$HandoffDraftsTableUpdateCompanionBuilder,
          (DraftRow, $$HandoffDraftsTableReferences),
          DraftRow,
          PrefetchHooks Function({bool patientId, bool discrepancyFlagsRefs})
        > {
  $$HandoffDraftsTableTableManager(_$AppDatabase db, $HandoffDraftsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HandoffDraftsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HandoffDraftsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HandoffDraftsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> patientId = const Value.absent(),
                Value<String> note = const Value.absent(),
                Value<int> noteRevision = const Value.absent(),
                Value<int?> aiCheckedRevision = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<DateTime?> signedOffAt = const Value.absent(),
                Value<String?> signedOffBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HandoffDraftsCompanion(
                id: id,
                patientId: patientId,
                note: note,
                noteRevision: noteRevision,
                aiCheckedRevision: aiCheckedRevision,
                syncStatus: syncStatus,
                signedOffAt: signedOffAt,
                signedOffBy: signedOffBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String patientId,
                required String note,
                Value<int> noteRevision = const Value.absent(),
                Value<int?> aiCheckedRevision = const Value.absent(),
                Value<SyncStatus> syncStatus = const Value.absent(),
                Value<DateTime?> signedOffAt = const Value.absent(),
                Value<String?> signedOffBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HandoffDraftsCompanion.insert(
                id: id,
                patientId: patientId,
                note: note,
                noteRevision: noteRevision,
                aiCheckedRevision: aiCheckedRevision,
                syncStatus: syncStatus,
                signedOffAt: signedOffAt,
                signedOffBy: signedOffBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HandoffDraftsTable, DraftRow>(table),
                  $$HandoffDraftsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({patientId = false, discrepancyFlagsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (discrepancyFlagsRefs) db.discrepancyFlags,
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
                        if (patientId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.patientId,
                            referencedTable: $$HandoffDraftsTableReferences
                                ._patientIdTable(db),
                            referencedColumn: $$HandoffDraftsTableReferences
                                ._patientIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (discrepancyFlagsRefs)
                        await $_getPrefetchedDataByColumns<
                          DraftRow,
                          $HandoffDraftsTable,
                          FlagRow,
                          $DiscrepancyFlagsTable
                        >(
                          currentTable: table,
                          referencedTable: $$HandoffDraftsTableReferences
                              ._discrepancyFlagsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$HandoffDraftsTableReferences(
                                db,
                                table,
                                p0,
                              ).discrepancyFlagsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'draft_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$HandoffDraftsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HandoffDraftsTable,
      DraftRow,
      $$HandoffDraftsTableFilterComposer,
      $$HandoffDraftsTableOrderingComposer,
      $$HandoffDraftsTableAnnotationComposer,
      $$HandoffDraftsTableCreateCompanionBuilder,
      $$HandoffDraftsTableUpdateCompanionBuilder,
      (DraftRow, $$HandoffDraftsTableReferences),
      DraftRow,
      PrefetchHooks Function({bool patientId, bool discrepancyFlagsRefs})
    >;
typedef $$DiscrepancyFlagsTableCreateCompanionBuilder =
    DiscrepancyFlagsCompanion Function({
      required String id,
      required String draftId,
      required int noteRevision,
      required FlagSource source,
      required String message,
      Value<FlagStatus> status,
      Value<String?> clinicianEdit,
      Value<int> rowid,
    });
typedef $$DiscrepancyFlagsTableUpdateCompanionBuilder =
    DiscrepancyFlagsCompanion Function({
      Value<String> id,
      Value<String> draftId,
      Value<int> noteRevision,
      Value<FlagSource> source,
      Value<String> message,
      Value<FlagStatus> status,
      Value<String?> clinicianEdit,
      Value<int> rowid,
    });

final class $$DiscrepancyFlagsTableReferences
    extends BaseReferences<_$AppDatabase, $DiscrepancyFlagsTable, FlagRow> {
  $$DiscrepancyFlagsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $HandoffDraftsTable _draftIdTable(_$AppDatabase db) => db.handoffDrafts
      .createAlias('discrepancy_flags__draft_id__handoff_drafts__id');

  $$HandoffDraftsTableProcessedTableManager get draftId {
    final $_column = $_itemColumn<String>('draft_id')!;

    final manager = $$HandoffDraftsTableTableManager(
      $_db,
      $_db.handoffDrafts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_draftIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DiscrepancyFlagsTableFilterComposer
    extends Composer<_$AppDatabase, $DiscrepancyFlagsTable> {
  $$DiscrepancyFlagsTableFilterComposer({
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

  ColumnFilters<int> get noteRevision => $composableBuilder(
    column: $table.noteRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FlagSource, FlagSource, String> get source =>
      $composableBuilder(
        column: $table.source,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<FlagStatus, FlagStatus, String> get status =>
      $composableBuilder(
        column: $table.status,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get clinicianEdit => $composableBuilder(
    column: $table.clinicianEdit,
    builder: (column) => ColumnFilters(column),
  );

  $$HandoffDraftsTableFilterComposer get draftId {
    final $$HandoffDraftsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.draftId,
      referencedTable: $db.handoffDrafts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HandoffDraftsTableFilterComposer(
            $db: $db,
            $table: $db.handoffDrafts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiscrepancyFlagsTableOrderingComposer
    extends Composer<_$AppDatabase, $DiscrepancyFlagsTable> {
  $$DiscrepancyFlagsTableOrderingComposer({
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

  ColumnOrderings<int> get noteRevision => $composableBuilder(
    column: $table.noteRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get message => $composableBuilder(
    column: $table.message,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clinicianEdit => $composableBuilder(
    column: $table.clinicianEdit,
    builder: (column) => ColumnOrderings(column),
  );

  $$HandoffDraftsTableOrderingComposer get draftId {
    final $$HandoffDraftsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.draftId,
      referencedTable: $db.handoffDrafts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HandoffDraftsTableOrderingComposer(
            $db: $db,
            $table: $db.handoffDrafts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiscrepancyFlagsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DiscrepancyFlagsTable> {
  $$DiscrepancyFlagsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get noteRevision => $composableBuilder(
    column: $table.noteRevision,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<FlagSource, String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<String> get message =>
      $composableBuilder(column: $table.message, builder: (column) => column);

  GeneratedColumnWithTypeConverter<FlagStatus, String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get clinicianEdit => $composableBuilder(
    column: $table.clinicianEdit,
    builder: (column) => column,
  );

  $$HandoffDraftsTableAnnotationComposer get draftId {
    final $$HandoffDraftsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.draftId,
      referencedTable: $db.handoffDrafts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HandoffDraftsTableAnnotationComposer(
            $db: $db,
            $table: $db.handoffDrafts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DiscrepancyFlagsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DiscrepancyFlagsTable,
          FlagRow,
          $$DiscrepancyFlagsTableFilterComposer,
          $$DiscrepancyFlagsTableOrderingComposer,
          $$DiscrepancyFlagsTableAnnotationComposer,
          $$DiscrepancyFlagsTableCreateCompanionBuilder,
          $$DiscrepancyFlagsTableUpdateCompanionBuilder,
          (FlagRow, $$DiscrepancyFlagsTableReferences),
          FlagRow,
          PrefetchHooks Function({bool draftId})
        > {
  $$DiscrepancyFlagsTableTableManager(
    _$AppDatabase db,
    $DiscrepancyFlagsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DiscrepancyFlagsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DiscrepancyFlagsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DiscrepancyFlagsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> draftId = const Value.absent(),
                Value<int> noteRevision = const Value.absent(),
                Value<FlagSource> source = const Value.absent(),
                Value<String> message = const Value.absent(),
                Value<FlagStatus> status = const Value.absent(),
                Value<String?> clinicianEdit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiscrepancyFlagsCompanion(
                id: id,
                draftId: draftId,
                noteRevision: noteRevision,
                source: source,
                message: message,
                status: status,
                clinicianEdit: clinicianEdit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String draftId,
                required int noteRevision,
                required FlagSource source,
                required String message,
                Value<FlagStatus> status = const Value.absent(),
                Value<String?> clinicianEdit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DiscrepancyFlagsCompanion.insert(
                id: id,
                draftId: draftId,
                noteRevision: noteRevision,
                source: source,
                message: message,
                status: status,
                clinicianEdit: clinicianEdit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DiscrepancyFlagsTable, FlagRow>(table),
                  $$DiscrepancyFlagsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({draftId = false}) {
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
                    if (draftId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.draftId,
                        referencedTable: $$DiscrepancyFlagsTableReferences
                            ._draftIdTable(db),
                        referencedColumn: $$DiscrepancyFlagsTableReferences
                            ._draftIdTable(db)
                            .id,
                      ) as T;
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

typedef $$DiscrepancyFlagsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DiscrepancyFlagsTable,
      FlagRow,
      $$DiscrepancyFlagsTableFilterComposer,
      $$DiscrepancyFlagsTableOrderingComposer,
      $$DiscrepancyFlagsTableAnnotationComposer,
      $$DiscrepancyFlagsTableCreateCompanionBuilder,
      $$DiscrepancyFlagsTableUpdateCompanionBuilder,
      (FlagRow, $$DiscrepancyFlagsTableReferences),
      FlagRow,
      PrefetchHooks Function({bool draftId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$PatientsTableTableManager get patients =>
      $$PatientsTableTableManager(_db, _db.patients);
  $$EncountersTableTableManager get encounters =>
      $$EncountersTableTableManager(_db, _db.encounters);
  $$AllergyIntolerancesTableTableManager get allergyIntolerances =>
      $$AllergyIntolerancesTableTableManager(_db, _db.allergyIntolerances);
  $$MedicationRequestsTableTableManager get medicationRequests =>
      $$MedicationRequestsTableTableManager(_db, _db.medicationRequests);
  $$MedicationAdministrationsTableTableManager get medicationAdministrations =>
      $$MedicationAdministrationsTableTableManager(
        _db,
        _db.medicationAdministrations,
      );
  $$ObservationsTableTableManager get observations =>
      $$ObservationsTableTableManager(_db, _db.observations);
  $$CareTasksTableTableManager get careTasks =>
      $$CareTasksTableTableManager(_db, _db.careTasks);
  $$HandoffDraftsTableTableManager get handoffDrafts =>
      $$HandoffDraftsTableTableManager(_db, _db.handoffDrafts);
  $$DiscrepancyFlagsTableTableManager get discrepancyFlags =>
      $$DiscrepancyFlagsTableTableManager(_db, _db.discrepancyFlags);
}
