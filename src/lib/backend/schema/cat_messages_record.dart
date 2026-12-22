import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CatMessagesRecord extends FirestoreRecord {
  CatMessagesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "message" field.
  String? _message;
  String get message => _message ?? '';
  bool hasMessage() => _message != null;

  // "timeStamp" field.
  DateTime? _timeStamp;
  DateTime? get timeStamp => _timeStamp;
  bool hasTimeStamp() => _timeStamp != null;

  // "uidSender" field.
  DocumentReference? _uidSender;
  DocumentReference? get uidSender => _uidSender;
  bool hasUidSender() => _uidSender != null;

  // "senderName" field.
  String? _senderName;
  String get senderName => _senderName ?? '';
  bool hasSenderName() => _senderName != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _message = snapshotData['message'] as String?;
    _timeStamp = snapshotData['timeStamp'] as DateTime?;
    _uidSender = snapshotData['uidSender'] as DocumentReference?;
    _senderName = snapshotData['senderName'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('catMessages')
          : FirebaseFirestore.instance.collectionGroup('catMessages');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('catMessages').doc(id);

  static Stream<CatMessagesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CatMessagesRecord.fromSnapshot(s));

  static Future<CatMessagesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CatMessagesRecord.fromSnapshot(s));

  static CatMessagesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CatMessagesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CatMessagesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CatMessagesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CatMessagesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CatMessagesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCatMessagesRecordData({
  String? message,
  DateTime? timeStamp,
  DocumentReference? uidSender,
  String? senderName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'message': message,
      'timeStamp': timeStamp,
      'uidSender': uidSender,
      'senderName': senderName,
    }.withoutNulls,
  );

  return firestoreData;
}

class CatMessagesRecordDocumentEquality implements Equality<CatMessagesRecord> {
  const CatMessagesRecordDocumentEquality();

  @override
  bool equals(CatMessagesRecord? e1, CatMessagesRecord? e2) {
    return e1?.message == e2?.message &&
        e1?.timeStamp == e2?.timeStamp &&
        e1?.uidSender == e2?.uidSender &&
        e1?.senderName == e2?.senderName;
  }

  @override
  int hash(CatMessagesRecord? e) => const ListEquality()
      .hash([e?.message, e?.timeStamp, e?.uidSender, e?.senderName]);

  @override
  bool isValidKey(Object? o) => o is CatMessagesRecord;
}
