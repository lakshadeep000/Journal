// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'log_entry.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetLogEntryCollection on Isar {
  IsarCollection<LogEntry> get logEntrys => this.collection();
}

const LogEntrySchema = CollectionSchema(
  name: r'LogEntry',
  id: -8268688274231934976,
  properties: {
    r'durationMinutes': PropertySchema(
      id: 0,
      name: r'durationMinutes',
      type: IsarType.long,
    ),
    r'healthScore': PropertySchema(
      id: 1,
      name: r'healthScore',
      type: IsarType.double,
    ),
    r'leisureScore': PropertySchema(
      id: 2,
      name: r'leisureScore',
      type: IsarType.double,
    ),
    r'maintenanceScore': PropertySchema(
      id: 3,
      name: r'maintenanceScore',
      type: IsarType.double,
    ),
    r'predictedCategory': PropertySchema(
      id: 4,
      name: r'predictedCategory',
      type: IsarType.string,
    ),
    r'rawText': PropertySchema(
      id: 5,
      name: r'rawText',
      type: IsarType.string,
    ),
    r'timestamp': PropertySchema(
      id: 6,
      name: r'timestamp',
      type: IsarType.dateTime,
    ),
    r'workScore': PropertySchema(
      id: 7,
      name: r'workScore',
      type: IsarType.double,
    )
  },
  estimateSize: _logEntryEstimateSize,
  serialize: _logEntrySerialize,
  deserialize: _logEntryDeserialize,
  deserializeProp: _logEntryDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _logEntryGetId,
  getLinks: _logEntryGetLinks,
  attach: _logEntryAttach,
  version: '3.1.0+1',
);

int _logEntryEstimateSize(
  LogEntry object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.predictedCategory;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.rawText.length * 3;
  return bytesCount;
}

void _logEntrySerialize(
  LogEntry object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.durationMinutes);
  writer.writeDouble(offsets[1], object.healthScore);
  writer.writeDouble(offsets[2], object.leisureScore);
  writer.writeDouble(offsets[3], object.maintenanceScore);
  writer.writeString(offsets[4], object.predictedCategory);
  writer.writeString(offsets[5], object.rawText);
  writer.writeDateTime(offsets[6], object.timestamp);
  writer.writeDouble(offsets[7], object.workScore);
}

LogEntry _logEntryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = LogEntry();
  object.durationMinutes = reader.readLong(offsets[0]);
  object.healthScore = reader.readDouble(offsets[1]);
  object.id = id;
  object.leisureScore = reader.readDouble(offsets[2]);
  object.maintenanceScore = reader.readDouble(offsets[3]);
  object.predictedCategory = reader.readStringOrNull(offsets[4]);
  object.rawText = reader.readString(offsets[5]);
  object.timestamp = reader.readDateTime(offsets[6]);
  object.workScore = reader.readDouble(offsets[7]);
  return object;
}

P _logEntryDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDateTime(offset)) as P;
    case 7:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _logEntryGetId(LogEntry object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _logEntryGetLinks(LogEntry object) {
  return [];
}

void _logEntryAttach(IsarCollection<dynamic> col, Id id, LogEntry object) {
  object.id = id;
}

extension LogEntryQueryWhereSort on QueryBuilder<LogEntry, LogEntry, QWhere> {
  QueryBuilder<LogEntry, LogEntry, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension LogEntryQueryWhere on QueryBuilder<LogEntry, LogEntry, QWhereClause> {
  QueryBuilder<LogEntry, LogEntry, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension LogEntryQueryFilter
    on QueryBuilder<LogEntry, LogEntry, QFilterCondition> {
  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      durationMinutesEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      durationMinutesGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      durationMinutesLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'durationMinutes',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      durationMinutesBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'durationMinutes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> healthScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'healthScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      healthScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'healthScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> healthScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'healthScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> healthScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'healthScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> leisureScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'leisureScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      leisureScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'leisureScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> leisureScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'leisureScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> leisureScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'leisureScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      maintenanceScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'maintenanceScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      maintenanceScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'maintenanceScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      maintenanceScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'maintenanceScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      maintenanceScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'maintenanceScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'predictedCategory',
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'predictedCategory',
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'predictedCategory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'predictedCategory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'predictedCategory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'predictedCategory',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'predictedCategory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'predictedCategory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'predictedCategory',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'predictedCategory',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'predictedCategory',
        value: '',
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition>
      predictedCategoryIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'predictedCategory',
        value: '',
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rawText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'rawText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'rawText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'rawText',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'rawText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'rawText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'rawText',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'rawText',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'rawText',
        value: '',
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> rawTextIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'rawText',
        value: '',
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> timestampEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> workScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'workScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> workScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'workScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> workScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'workScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterFilterCondition> workScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'workScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension LogEntryQueryObject
    on QueryBuilder<LogEntry, LogEntry, QFilterCondition> {}

extension LogEntryQueryLinks
    on QueryBuilder<LogEntry, LogEntry, QFilterCondition> {}

extension LogEntryQuerySortBy on QueryBuilder<LogEntry, LogEntry, QSortBy> {
  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByDurationMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByHealthScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'healthScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByHealthScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'healthScore', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByLeisureScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leisureScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByLeisureScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leisureScore', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByMaintenanceScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maintenanceScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByMaintenanceScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maintenanceScore', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByPredictedCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'predictedCategory', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByPredictedCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'predictedCategory', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByRawText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rawText', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByRawTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rawText', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByWorkScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'workScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> sortByWorkScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'workScore', Sort.desc);
    });
  }
}

extension LogEntryQuerySortThenBy
    on QueryBuilder<LogEntry, LogEntry, QSortThenBy> {
  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByDurationMinutesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'durationMinutes', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByHealthScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'healthScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByHealthScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'healthScore', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByLeisureScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leisureScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByLeisureScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'leisureScore', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByMaintenanceScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maintenanceScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByMaintenanceScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'maintenanceScore', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByPredictedCategory() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'predictedCategory', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByPredictedCategoryDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'predictedCategory', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByRawText() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rawText', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByRawTextDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'rawText', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByTimestampDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'timestamp', Sort.desc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByWorkScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'workScore', Sort.asc);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QAfterSortBy> thenByWorkScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'workScore', Sort.desc);
    });
  }
}

extension LogEntryQueryWhereDistinct
    on QueryBuilder<LogEntry, LogEntry, QDistinct> {
  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByDurationMinutes() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'durationMinutes');
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByHealthScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'healthScore');
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByLeisureScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'leisureScore');
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByMaintenanceScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'maintenanceScore');
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByPredictedCategory(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'predictedCategory',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByRawText(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'rawText', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByTimestamp() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'timestamp');
    });
  }

  QueryBuilder<LogEntry, LogEntry, QDistinct> distinctByWorkScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'workScore');
    });
  }
}

extension LogEntryQueryProperty
    on QueryBuilder<LogEntry, LogEntry, QQueryProperty> {
  QueryBuilder<LogEntry, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<LogEntry, int, QQueryOperations> durationMinutesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'durationMinutes');
    });
  }

  QueryBuilder<LogEntry, double, QQueryOperations> healthScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'healthScore');
    });
  }

  QueryBuilder<LogEntry, double, QQueryOperations> leisureScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'leisureScore');
    });
  }

  QueryBuilder<LogEntry, double, QQueryOperations> maintenanceScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'maintenanceScore');
    });
  }

  QueryBuilder<LogEntry, String?, QQueryOperations>
      predictedCategoryProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'predictedCategory');
    });
  }

  QueryBuilder<LogEntry, String, QQueryOperations> rawTextProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'rawText');
    });
  }

  QueryBuilder<LogEntry, DateTime, QQueryOperations> timestampProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'timestamp');
    });
  }

  QueryBuilder<LogEntry, double, QQueryOperations> workScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'workScore');
    });
  }
}
