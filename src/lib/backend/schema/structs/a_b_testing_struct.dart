// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// counts if people like prof or event more
class ABTestingStruct extends FFFirebaseStruct {
  ABTestingStruct({
    /// user who wants to edit profile on acc creation
    int? likesProfile,

    /// user who wants to edit profile on acc creation
    int? likesEvents,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _likesProfile = likesProfile,
        _likesEvents = likesEvents,
        super(firestoreUtilData);

  // "likesProfile" field.
  int? _likesProfile;
  int get likesProfile => _likesProfile ?? 0;
  set likesProfile(int? val) => _likesProfile = val;

  void incrementLikesProfile(int amount) =>
      likesProfile = likesProfile + amount;

  bool hasLikesProfile() => _likesProfile != null;

  // "likesEvents" field.
  int? _likesEvents;
  int get likesEvents => _likesEvents ?? 0;
  set likesEvents(int? val) => _likesEvents = val;

  void incrementLikesEvents(int amount) => likesEvents = likesEvents + amount;

  bool hasLikesEvents() => _likesEvents != null;

  static ABTestingStruct fromMap(Map<String, dynamic> data) => ABTestingStruct(
        likesProfile: castToType<int>(data['likesProfile']),
        likesEvents: castToType<int>(data['likesEvents']),
      );

  static ABTestingStruct? maybeFromMap(dynamic data) => data is Map
      ? ABTestingStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'likesProfile': _likesProfile,
        'likesEvents': _likesEvents,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'likesProfile': serializeParam(
          _likesProfile,
          ParamType.int,
        ),
        'likesEvents': serializeParam(
          _likesEvents,
          ParamType.int,
        ),
      }.withoutNulls;

  static ABTestingStruct fromSerializableMap(Map<String, dynamic> data) =>
      ABTestingStruct(
        likesProfile: deserializeParam(
          data['likesProfile'],
          ParamType.int,
          false,
        ),
        likesEvents: deserializeParam(
          data['likesEvents'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'ABTestingStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ABTestingStruct &&
        likesProfile == other.likesProfile &&
        likesEvents == other.likesEvents;
  }

  @override
  int get hashCode => const ListEquality().hash([likesProfile, likesEvents]);
}

ABTestingStruct createABTestingStruct({
  int? likesProfile,
  int? likesEvents,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ABTestingStruct(
      likesProfile: likesProfile,
      likesEvents: likesEvents,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ABTestingStruct? updateABTestingStruct(
  ABTestingStruct? aBTesting, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    aBTesting
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addABTestingStructData(
  Map<String, dynamic> firestoreData,
  ABTestingStruct? aBTesting,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (aBTesting == null) {
    return;
  }
  if (aBTesting.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && aBTesting.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final aBTestingData = getABTestingFirestoreData(aBTesting, forFieldValue);
  final nestedData = aBTestingData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = aBTesting.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getABTestingFirestoreData(
  ABTestingStruct? aBTesting, [
  bool forFieldValue = false,
]) {
  if (aBTesting == null) {
    return {};
  }
  final firestoreData = mapToFirestore(aBTesting.toMap());

  // Add any Firestore field values
  mapToFirestore(aBTesting.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getABTestingListFirestoreData(
  List<ABTestingStruct>? aBTestings,
) =>
    aBTestings?.map((e) => getABTestingFirestoreData(e, true)).toList() ?? [];
