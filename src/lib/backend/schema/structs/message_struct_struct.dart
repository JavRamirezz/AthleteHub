// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MessageStructStruct extends FFFirebaseStruct {
  MessageStructStruct({
    int? id,
    int? roomID,
    int? senderID,
    String? username,
    String? message,
    String? timeStamp,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _id = id,
        _roomID = roomID,
        _senderID = senderID,
        _username = username,
        _message = message,
        _timeStamp = timeStamp,
        super(firestoreUtilData);

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "roomID" field.
  int? _roomID;
  int get roomID => _roomID ?? 0;
  set roomID(int? val) => _roomID = val;

  void incrementRoomID(int amount) => roomID = roomID + amount;

  bool hasRoomID() => _roomID != null;

  // "senderID" field.
  int? _senderID;
  int get senderID => _senderID ?? 0;
  set senderID(int? val) => _senderID = val;

  void incrementSenderID(int amount) => senderID = senderID + amount;

  bool hasSenderID() => _senderID != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  set message(String? val) => _message = val;

  bool hasMessage() => _message != null;

  // "timeStamp" field.
  String? _timeStamp;
  String get timeStamp => _timeStamp ?? '';
  set timeStamp(String? val) => _timeStamp = val;

  bool hasTimeStamp() => _timeStamp != null;

  static MessageStructStruct fromMap(Map<String, dynamic> data) =>
      MessageStructStruct(
        id: castToType<int>(data['id']),
        roomID: castToType<int>(data['roomID']),
        senderID: castToType<int>(data['senderID']),
        username: data['username'] as String?,
        message: data['message'] as String?,
        timeStamp: data['timeStamp'] as String?,
      );

  static MessageStructStruct? maybeFromMap(dynamic data) => data is Map
      ? MessageStructStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'roomID': _roomID,
        'senderID': _senderID,
        'username': _username,
        'message': _message,
        'timeStamp': _timeStamp,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'roomID': serializeParam(
          _roomID,
          ParamType.int,
        ),
        'senderID': serializeParam(
          _senderID,
          ParamType.int,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
        'message': serializeParam(
          _message,
          ParamType.String,
        ),
        'timeStamp': serializeParam(
          _timeStamp,
          ParamType.String,
        ),
      }.withoutNulls;

  static MessageStructStruct fromSerializableMap(Map<String, dynamic> data) =>
      MessageStructStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        roomID: deserializeParam(
          data['roomID'],
          ParamType.int,
          false,
        ),
        senderID: deserializeParam(
          data['senderID'],
          ParamType.int,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
        message: deserializeParam(
          data['message'],
          ParamType.String,
          false,
        ),
        timeStamp: deserializeParam(
          data['timeStamp'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'MessageStructStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is MessageStructStruct &&
        id == other.id &&
        roomID == other.roomID &&
        senderID == other.senderID &&
        username == other.username &&
        message == other.message &&
        timeStamp == other.timeStamp;
  }

  @override
  int get hashCode => const ListEquality()
      .hash([id, roomID, senderID, username, message, timeStamp]);
}

MessageStructStruct createMessageStructStruct({
  int? id,
  int? roomID,
  int? senderID,
  String? username,
  String? message,
  String? timeStamp,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    MessageStructStruct(
      id: id,
      roomID: roomID,
      senderID: senderID,
      username: username,
      message: message,
      timeStamp: timeStamp,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

MessageStructStruct? updateMessageStructStruct(
  MessageStructStruct? messageStruct, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    messageStruct
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addMessageStructStructData(
  Map<String, dynamic> firestoreData,
  MessageStructStruct? messageStruct,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (messageStruct == null) {
    return;
  }
  if (messageStruct.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && messageStruct.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final messageStructData =
      getMessageStructFirestoreData(messageStruct, forFieldValue);
  final nestedData =
      messageStructData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = messageStruct.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getMessageStructFirestoreData(
  MessageStructStruct? messageStruct, [
  bool forFieldValue = false,
]) {
  if (messageStruct == null) {
    return {};
  }
  final firestoreData = mapToFirestore(messageStruct.toMap());

  // Add any Firestore field values
  mapToFirestore(messageStruct.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getMessageStructListFirestoreData(
  List<MessageStructStruct>? messageStructs,
) =>
    messageStructs
        ?.map((e) => getMessageStructFirestoreData(e, true))
        .toList() ??
    [];
