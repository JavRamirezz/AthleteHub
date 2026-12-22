import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AthleteHubFirestoreRecord extends FirestoreRecord {
  AthleteHubFirestoreRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "edited_time" field.
  DateTime? _editedTime;
  DateTime? get editedTime => _editedTime;
  bool hasEditedTime() => _editedTime != null;

  // "bio" field.
  String? _bio;
  String get bio => _bio ?? '';
  bool hasBio() => _bio != null;

  // "user_name" field.
  String? _userName;
  String get userName => _userName ?? '';
  bool hasUserName() => _userName != null;

  // "skill" field.
  String? _skill;
  String get skill => _skill ?? '';
  bool hasSkill() => _skill != null;

  // "games_created" field.
  List<DocumentReference>? _gamesCreated;
  List<DocumentReference> get gamesCreated => _gamesCreated ?? const [];
  bool hasGamesCreated() => _gamesCreated != null;

  // "profile_sports" field.
  List<String>? _profileSports;
  List<String> get profileSports => _profileSports ?? const [];
  bool hasProfileSports() => _profileSports != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _editedTime = snapshotData['edited_time'] as DateTime?;
    _bio = snapshotData['bio'] as String?;
    _userName = snapshotData['user_name'] as String?;
    _skill = snapshotData['skill'] as String?;
    _gamesCreated = getDataList(snapshotData['games_created']);
    _profileSports = getDataList(snapshotData['profile_sports']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('AthleteHubFirestore');

  static Stream<AthleteHubFirestoreRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AthleteHubFirestoreRecord.fromSnapshot(s));

  static Future<AthleteHubFirestoreRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => AthleteHubFirestoreRecord.fromSnapshot(s));

  static AthleteHubFirestoreRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AthleteHubFirestoreRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AthleteHubFirestoreRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AthleteHubFirestoreRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AthleteHubFirestoreRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AthleteHubFirestoreRecord &&
      reference.path == other.reference.path;
}

Map<String, dynamic> createAthleteHubFirestoreRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  DateTime? editedTime,
  String? bio,
  String? userName,
  String? skill,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'edited_time': editedTime,
      'bio': bio,
      'user_name': userName,
      'skill': skill,
    }.withoutNulls,
  );

  return firestoreData;
}

class AthleteHubFirestoreRecordDocumentEquality
    implements Equality<AthleteHubFirestoreRecord> {
  const AthleteHubFirestoreRecordDocumentEquality();

  @override
  bool equals(AthleteHubFirestoreRecord? e1, AthleteHubFirestoreRecord? e2) {
    const listEquality = ListEquality();
    return e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.editedTime == e2?.editedTime &&
        e1?.bio == e2?.bio &&
        e1?.userName == e2?.userName &&
        e1?.skill == e2?.skill &&
        listEquality.equals(e1?.gamesCreated, e2?.gamesCreated) &&
        listEquality.equals(e1?.profileSports, e2?.profileSports);
  }

  @override
  int hash(AthleteHubFirestoreRecord? e) => const ListEquality().hash([
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.editedTime,
        e?.bio,
        e?.userName,
        e?.skill,
        const ListEquality().hash(e?.gamesCreated),
        const ListEquality().hash(e?.profileSports)
      ]);

  @override
  bool isValidKey(Object? o) => o is AthleteHubFirestoreRecord;
}
