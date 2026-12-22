import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// This collection will store connection requests between athletes, including
/// who sent them, who received them, and whether they were accepted.
class ConnectionsRecord extends FirestoreRecord {
  ConnectionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "accepted_time" field.
  DateTime? _acceptedTime;
  DateTime? get acceptedTime => _acceptedTime;
  bool hasAcceptedTime() => _acceptedTime != null;

  // "sender_ref" field.
  DocumentReference? _senderRef;
  DocumentReference? get senderRef => _senderRef;
  bool hasSenderRef() => _senderRef != null;

  // "receiver_ref" field.
  DocumentReference? _receiverRef;
  DocumentReference? get receiverRef => _receiverRef;
  bool hasReceiverRef() => _receiverRef != null;

  void _initializeFields() {
    _status = snapshotData['status'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _acceptedTime = snapshotData['accepted_time'] as DateTime?;
    _senderRef = snapshotData['sender_ref'] as DocumentReference?;
    _receiverRef = snapshotData['receiver_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('connections');

  static Stream<ConnectionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConnectionsRecord.fromSnapshot(s));

  static Future<ConnectionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConnectionsRecord.fromSnapshot(s));

  static ConnectionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ConnectionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConnectionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConnectionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConnectionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConnectionsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createConnectionsRecordData({
  String? status,
  DateTime? createdTime,
  DateTime? acceptedTime,
  DocumentReference? senderRef,
  DocumentReference? receiverRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'status': status,
      'created_time': createdTime,
      'accepted_time': acceptedTime,
      'sender_ref': senderRef,
      'receiver_ref': receiverRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ConnectionsRecordDocumentEquality implements Equality<ConnectionsRecord> {
  const ConnectionsRecordDocumentEquality();

  @override
  bool equals(ConnectionsRecord? e1, ConnectionsRecord? e2) {
    return e1?.status == e2?.status &&
        e1?.createdTime == e2?.createdTime &&
        e1?.acceptedTime == e2?.acceptedTime &&
        e1?.senderRef == e2?.senderRef &&
        e1?.receiverRef == e2?.receiverRef;
  }

  @override
  int hash(ConnectionsRecord? e) => const ListEquality().hash([
        e?.status,
        e?.createdTime,
        e?.acceptedTime,
        e?.senderRef,
        e?.receiverRef
      ]);

  @override
  bool isValidKey(Object? o) => o is ConnectionsRecord;
}
