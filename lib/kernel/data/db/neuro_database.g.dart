// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'neuro_database.dart';

// ignore_for_file: type=lint
class $MedicalGuidelinesTable extends MedicalGuidelines
    with TableInfo<$MedicalGuidelinesTable, MedicalGuideline> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MedicalGuidelinesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _contentMeta = const VerificationMeta(
    'content',
  );
  @override
  late final GeneratedColumn<String> content = GeneratedColumn<String>(
    'content',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sourceMeta = const VerificationMeta('source');
  @override
  late final GeneratedColumn<String> source = GeneratedColumn<String>(
    'source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, content, source, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'medical_guidelines';
  @override
  VerificationContext validateIntegrity(
    Insertable<MedicalGuideline> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('content')) {
      context.handle(
        _contentMeta,
        content.isAcceptableOrUnknown(data['content']!, _contentMeta),
      );
    } else if (isInserting) {
      context.missing(_contentMeta);
    }
    if (data.containsKey('source')) {
      context.handle(
        _sourceMeta,
        source.isAcceptableOrUnknown(data['source']!, _sourceMeta),
      );
    } else if (isInserting) {
      context.missing(_sourceMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MedicalGuideline map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MedicalGuideline(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      content: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}content'],
      )!,
      source: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $MedicalGuidelinesTable createAlias(String alias) {
    return $MedicalGuidelinesTable(attachedDatabase, alias);
  }
}

class MedicalGuideline extends DataClass
    implements Insertable<MedicalGuideline> {
  final int id;
  final String content;
  final String source;
  final DateTime createdAt;
  const MedicalGuideline({
    required this.id,
    required this.content,
    required this.source,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['content'] = Variable<String>(content);
    map['source'] = Variable<String>(source);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  MedicalGuidelinesCompanion toCompanion(bool nullToAbsent) {
    return MedicalGuidelinesCompanion(
      id: Value(id),
      content: Value(content),
      source: Value(source),
      createdAt: Value(createdAt),
    );
  }

  factory MedicalGuideline.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MedicalGuideline(
      id: serializer.fromJson<int>(json['id']),
      content: serializer.fromJson<String>(json['content']),
      source: serializer.fromJson<String>(json['source']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'content': serializer.toJson<String>(content),
      'source': serializer.toJson<String>(source),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  MedicalGuideline copyWith({
    int? id,
    String? content,
    String? source,
    DateTime? createdAt,
  }) => MedicalGuideline(
    id: id ?? this.id,
    content: content ?? this.content,
    source: source ?? this.source,
    createdAt: createdAt ?? this.createdAt,
  );
  MedicalGuideline copyWithCompanion(MedicalGuidelinesCompanion data) {
    return MedicalGuideline(
      id: data.id.present ? data.id.value : this.id,
      content: data.content.present ? data.content.value : this.content,
      source: data.source.present ? data.source.value : this.source,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MedicalGuideline(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, content, source, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MedicalGuideline &&
          other.id == this.id &&
          other.content == this.content &&
          other.source == this.source &&
          other.createdAt == this.createdAt);
}

class MedicalGuidelinesCompanion extends UpdateCompanion<MedicalGuideline> {
  final Value<int> id;
  final Value<String> content;
  final Value<String> source;
  final Value<DateTime> createdAt;
  const MedicalGuidelinesCompanion({
    this.id = const Value.absent(),
    this.content = const Value.absent(),
    this.source = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  MedicalGuidelinesCompanion.insert({
    this.id = const Value.absent(),
    required String content,
    required String source,
    this.createdAt = const Value.absent(),
  }) : content = Value(content),
       source = Value(source);
  static Insertable<MedicalGuideline> custom({
    Expression<int>? id,
    Expression<String>? content,
    Expression<String>? source,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (content != null) 'content': content,
      if (source != null) 'source': source,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  MedicalGuidelinesCompanion copyWith({
    Value<int>? id,
    Value<String>? content,
    Value<String>? source,
    Value<DateTime>? createdAt,
  }) {
    return MedicalGuidelinesCompanion(
      id: id ?? this.id,
      content: content ?? this.content,
      source: source ?? this.source,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (content.present) {
      map['content'] = Variable<String>(content.value);
    }
    if (source.present) {
      map['source'] = Variable<String>(source.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MedicalGuidelinesCompanion(')
          ..write('id: $id, ')
          ..write('content: $content, ')
          ..write('source: $source, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $PatientRecordsTable extends PatientRecords
    with TableInfo<$PatientRecordsTable, PatientRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PatientRecordsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _ageMeta = const VerificationMeta('age');
  @override
  late final GeneratedColumn<int> age = GeneratedColumn<int>(
    'age',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _primaryComplaintMeta = const VerificationMeta(
    'primaryComplaint',
  );
  @override
  late final GeneratedColumn<String> primaryComplaint = GeneratedColumn<String>(
    'primary_complaint',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastVisitMeta = const VerificationMeta(
    'lastVisit',
  );
  @override
  late final GeneratedColumn<DateTime> lastVisit = GeneratedColumn<DateTime>(
    'last_visit',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    age,
    primaryComplaint,
    lastVisit,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'patient_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<PatientRecord> instance, {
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
    if (data.containsKey('age')) {
      context.handle(
        _ageMeta,
        age.isAcceptableOrUnknown(data['age']!, _ageMeta),
      );
    } else if (isInserting) {
      context.missing(_ageMeta);
    }
    if (data.containsKey('primary_complaint')) {
      context.handle(
        _primaryComplaintMeta,
        primaryComplaint.isAcceptableOrUnknown(
          data['primary_complaint']!,
          _primaryComplaintMeta,
        ),
      );
    }
    if (data.containsKey('last_visit')) {
      context.handle(
        _lastVisitMeta,
        lastVisit.isAcceptableOrUnknown(data['last_visit']!, _lastVisitMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PatientRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PatientRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      age: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}age'],
      )!,
      primaryComplaint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_complaint'],
      ),
      lastVisit: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_visit'],
      ),
    );
  }

  @override
  $PatientRecordsTable createAlias(String alias) {
    return $PatientRecordsTable(attachedDatabase, alias);
  }
}

class PatientRecord extends DataClass implements Insertable<PatientRecord> {
  final String id;
  final String name;
  final int age;
  final String? primaryComplaint;
  final DateTime? lastVisit;
  const PatientRecord({
    required this.id,
    required this.name,
    required this.age,
    this.primaryComplaint,
    this.lastVisit,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['age'] = Variable<int>(age);
    if (!nullToAbsent || primaryComplaint != null) {
      map['primary_complaint'] = Variable<String>(primaryComplaint);
    }
    if (!nullToAbsent || lastVisit != null) {
      map['last_visit'] = Variable<DateTime>(lastVisit);
    }
    return map;
  }

  PatientRecordsCompanion toCompanion(bool nullToAbsent) {
    return PatientRecordsCompanion(
      id: Value(id),
      name: Value(name),
      age: Value(age),
      primaryComplaint: primaryComplaint == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryComplaint),
      lastVisit: lastVisit == null && nullToAbsent
          ? const Value.absent()
          : Value(lastVisit),
    );
  }

  factory PatientRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PatientRecord(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      age: serializer.fromJson<int>(json['age']),
      primaryComplaint: serializer.fromJson<String?>(json['primaryComplaint']),
      lastVisit: serializer.fromJson<DateTime?>(json['lastVisit']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'age': serializer.toJson<int>(age),
      'primaryComplaint': serializer.toJson<String?>(primaryComplaint),
      'lastVisit': serializer.toJson<DateTime?>(lastVisit),
    };
  }

  PatientRecord copyWith({
    String? id,
    String? name,
    int? age,
    Value<String?> primaryComplaint = const Value.absent(),
    Value<DateTime?> lastVisit = const Value.absent(),
  }) => PatientRecord(
    id: id ?? this.id,
    name: name ?? this.name,
    age: age ?? this.age,
    primaryComplaint: primaryComplaint.present
        ? primaryComplaint.value
        : this.primaryComplaint,
    lastVisit: lastVisit.present ? lastVisit.value : this.lastVisit,
  );
  PatientRecord copyWithCompanion(PatientRecordsCompanion data) {
    return PatientRecord(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      age: data.age.present ? data.age.value : this.age,
      primaryComplaint: data.primaryComplaint.present
          ? data.primaryComplaint.value
          : this.primaryComplaint,
      lastVisit: data.lastVisit.present ? data.lastVisit.value : this.lastVisit,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PatientRecord(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('primaryComplaint: $primaryComplaint, ')
          ..write('lastVisit: $lastVisit')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, age, primaryComplaint, lastVisit);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PatientRecord &&
          other.id == this.id &&
          other.name == this.name &&
          other.age == this.age &&
          other.primaryComplaint == this.primaryComplaint &&
          other.lastVisit == this.lastVisit);
}

class PatientRecordsCompanion extends UpdateCompanion<PatientRecord> {
  final Value<String> id;
  final Value<String> name;
  final Value<int> age;
  final Value<String?> primaryComplaint;
  final Value<DateTime?> lastVisit;
  final Value<int> rowid;
  const PatientRecordsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.age = const Value.absent(),
    this.primaryComplaint = const Value.absent(),
    this.lastVisit = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PatientRecordsCompanion.insert({
    required String id,
    required String name,
    required int age,
    this.primaryComplaint = const Value.absent(),
    this.lastVisit = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       age = Value(age);
  static Insertable<PatientRecord> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<int>? age,
    Expression<String>? primaryComplaint,
    Expression<DateTime>? lastVisit,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (age != null) 'age': age,
      if (primaryComplaint != null) 'primary_complaint': primaryComplaint,
      if (lastVisit != null) 'last_visit': lastVisit,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PatientRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<int>? age,
    Value<String?>? primaryComplaint,
    Value<DateTime?>? lastVisit,
    Value<int>? rowid,
  }) {
    return PatientRecordsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      primaryComplaint: primaryComplaint ?? this.primaryComplaint,
      lastVisit: lastVisit ?? this.lastVisit,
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
    if (age.present) {
      map['age'] = Variable<int>(age.value);
    }
    if (primaryComplaint.present) {
      map['primary_complaint'] = Variable<String>(primaryComplaint.value);
    }
    if (lastVisit.present) {
      map['last_visit'] = Variable<DateTime>(lastVisit.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PatientRecordsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('age: $age, ')
          ..write('primaryComplaint: $primaryComplaint, ')
          ..write('lastVisit: $lastVisit, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$NeuroDatabase extends GeneratedDatabase {
  _$NeuroDatabase(QueryExecutor e) : super(e);
  $NeuroDatabaseManager get managers => $NeuroDatabaseManager(this);
  late final $MedicalGuidelinesTable medicalGuidelines =
      $MedicalGuidelinesTable(this);
  late final $PatientRecordsTable patientRecords = $PatientRecordsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    medicalGuidelines,
    patientRecords,
  ];
}

typedef $$MedicalGuidelinesTableCreateCompanionBuilder =
    MedicalGuidelinesCompanion Function({
      Value<int> id,
      required String content,
      required String source,
      Value<DateTime> createdAt,
    });
typedef $$MedicalGuidelinesTableUpdateCompanionBuilder =
    MedicalGuidelinesCompanion Function({
      Value<int> id,
      Value<String> content,
      Value<String> source,
      Value<DateTime> createdAt,
    });

class $$MedicalGuidelinesTableFilterComposer
    extends Composer<_$NeuroDatabase, $MedicalGuidelinesTable> {
  $$MedicalGuidelinesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MedicalGuidelinesTableOrderingComposer
    extends Composer<_$NeuroDatabase, $MedicalGuidelinesTable> {
  $$MedicalGuidelinesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get content => $composableBuilder(
    column: $table.content,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get source => $composableBuilder(
    column: $table.source,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MedicalGuidelinesTableAnnotationComposer
    extends Composer<_$NeuroDatabase, $MedicalGuidelinesTable> {
  $$MedicalGuidelinesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get content =>
      $composableBuilder(column: $table.content, builder: (column) => column);

  GeneratedColumn<String> get source =>
      $composableBuilder(column: $table.source, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$MedicalGuidelinesTableTableManager
    extends
        RootTableManager<
          _$NeuroDatabase,
          $MedicalGuidelinesTable,
          MedicalGuideline,
          $$MedicalGuidelinesTableFilterComposer,
          $$MedicalGuidelinesTableOrderingComposer,
          $$MedicalGuidelinesTableAnnotationComposer,
          $$MedicalGuidelinesTableCreateCompanionBuilder,
          $$MedicalGuidelinesTableUpdateCompanionBuilder,
          (
            MedicalGuideline,
            BaseReferences<
              _$NeuroDatabase,
              $MedicalGuidelinesTable,
              MedicalGuideline
            >,
          ),
          MedicalGuideline,
          PrefetchHooks Function()
        > {
  $$MedicalGuidelinesTableTableManager(
    _$NeuroDatabase db,
    $MedicalGuidelinesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MedicalGuidelinesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MedicalGuidelinesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MedicalGuidelinesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> content = const Value.absent(),
                Value<String> source = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => MedicalGuidelinesCompanion(
                id: id,
                content: content,
                source: source,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String content,
                required String source,
                Value<DateTime> createdAt = const Value.absent(),
              }) => MedicalGuidelinesCompanion.insert(
                id: id,
                content: content,
                source: source,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MedicalGuidelinesTableProcessedTableManager =
    ProcessedTableManager<
      _$NeuroDatabase,
      $MedicalGuidelinesTable,
      MedicalGuideline,
      $$MedicalGuidelinesTableFilterComposer,
      $$MedicalGuidelinesTableOrderingComposer,
      $$MedicalGuidelinesTableAnnotationComposer,
      $$MedicalGuidelinesTableCreateCompanionBuilder,
      $$MedicalGuidelinesTableUpdateCompanionBuilder,
      (
        MedicalGuideline,
        BaseReferences<
          _$NeuroDatabase,
          $MedicalGuidelinesTable,
          MedicalGuideline
        >,
      ),
      MedicalGuideline,
      PrefetchHooks Function()
    >;
typedef $$PatientRecordsTableCreateCompanionBuilder =
    PatientRecordsCompanion Function({
      required String id,
      required String name,
      required int age,
      Value<String?> primaryComplaint,
      Value<DateTime?> lastVisit,
      Value<int> rowid,
    });
typedef $$PatientRecordsTableUpdateCompanionBuilder =
    PatientRecordsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<int> age,
      Value<String?> primaryComplaint,
      Value<DateTime?> lastVisit,
      Value<int> rowid,
    });

class $$PatientRecordsTableFilterComposer
    extends Composer<_$NeuroDatabase, $PatientRecordsTable> {
  $$PatientRecordsTableFilterComposer({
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

  ColumnFilters<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryComplaint => $composableBuilder(
    column: $table.primaryComplaint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastVisit => $composableBuilder(
    column: $table.lastVisit,
    builder: (column) => ColumnFilters(column),
  );
}

class $$PatientRecordsTableOrderingComposer
    extends Composer<_$NeuroDatabase, $PatientRecordsTable> {
  $$PatientRecordsTableOrderingComposer({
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

  ColumnOrderings<int> get age => $composableBuilder(
    column: $table.age,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryComplaint => $composableBuilder(
    column: $table.primaryComplaint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastVisit => $composableBuilder(
    column: $table.lastVisit,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PatientRecordsTableAnnotationComposer
    extends Composer<_$NeuroDatabase, $PatientRecordsTable> {
  $$PatientRecordsTableAnnotationComposer({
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

  GeneratedColumn<int> get age =>
      $composableBuilder(column: $table.age, builder: (column) => column);

  GeneratedColumn<String> get primaryComplaint => $composableBuilder(
    column: $table.primaryComplaint,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastVisit =>
      $composableBuilder(column: $table.lastVisit, builder: (column) => column);
}

class $$PatientRecordsTableTableManager
    extends
        RootTableManager<
          _$NeuroDatabase,
          $PatientRecordsTable,
          PatientRecord,
          $$PatientRecordsTableFilterComposer,
          $$PatientRecordsTableOrderingComposer,
          $$PatientRecordsTableAnnotationComposer,
          $$PatientRecordsTableCreateCompanionBuilder,
          $$PatientRecordsTableUpdateCompanionBuilder,
          (
            PatientRecord,
            BaseReferences<
              _$NeuroDatabase,
              $PatientRecordsTable,
              PatientRecord
            >,
          ),
          PatientRecord,
          PrefetchHooks Function()
        > {
  $$PatientRecordsTableTableManager(
    _$NeuroDatabase db,
    $PatientRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PatientRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PatientRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PatientRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> age = const Value.absent(),
                Value<String?> primaryComplaint = const Value.absent(),
                Value<DateTime?> lastVisit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientRecordsCompanion(
                id: id,
                name: name,
                age: age,
                primaryComplaint: primaryComplaint,
                lastVisit: lastVisit,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required int age,
                Value<String?> primaryComplaint = const Value.absent(),
                Value<DateTime?> lastVisit = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PatientRecordsCompanion.insert(
                id: id,
                name: name,
                age: age,
                primaryComplaint: primaryComplaint,
                lastVisit: lastVisit,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$PatientRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$NeuroDatabase,
      $PatientRecordsTable,
      PatientRecord,
      $$PatientRecordsTableFilterComposer,
      $$PatientRecordsTableOrderingComposer,
      $$PatientRecordsTableAnnotationComposer,
      $$PatientRecordsTableCreateCompanionBuilder,
      $$PatientRecordsTableUpdateCompanionBuilder,
      (
        PatientRecord,
        BaseReferences<_$NeuroDatabase, $PatientRecordsTable, PatientRecord>,
      ),
      PatientRecord,
      PrefetchHooks Function()
    >;

class $NeuroDatabaseManager {
  final _$NeuroDatabase _db;
  $NeuroDatabaseManager(this._db);
  $$MedicalGuidelinesTableTableManager get medicalGuidelines =>
      $$MedicalGuidelinesTableTableManager(_db, _db.medicalGuidelines);
  $$PatientRecordsTableTableManager get patientRecords =>
      $$PatientRecordsTableTableManager(_db, _db.patientRecords);
}
