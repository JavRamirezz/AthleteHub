import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class GamesRecord extends FirestoreRecord {
  GamesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "sport" field.
  String? _sport;
  String get sport => _sport ?? '';
  bool hasSport() => _sport != null;

  // "date" field.
  String? _date;
  String get date => _date ?? '';
  bool hasDate() => _date != null;

  // "time" field.
  String? _time;
  String get time => _time ?? '';
  bool hasTime() => _time != null;

  // "skill" field.
  String? _skill;
  String get skill => _skill ?? '';
  bool hasSkill() => _skill != null;

  // "public" field.
  bool? _public;
  bool get public => _public ?? false;
  bool hasPublic() => _public != null;

  // "location" field.
  String? _location;
  String get location => _location ?? '';
  bool hasLocation() => _location != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "game_title" field.
  String? _gameTitle;
  String get gameTitle => _gameTitle ?? '';
  bool hasGameTitle() => _gameTitle != null;

  // "attendees" field.
  List<DocumentReference>? _attendees;
  List<DocumentReference> get attendees => _attendees ?? const [];
  bool hasAttendees() => _attendees != null;

  // "totalPlayers" field.
  int? _totalPlayers;
  int get totalPlayers => _totalPlayers ?? 0;
  bool hasTotalPlayers() => _totalPlayers != null;

  // "image" field.
  String? _image;
  String get image => _image ?? '';
  bool hasImage() => _image != null;

  // "creator" field.
  DocumentReference? _creator;
  DocumentReference? get creator => _creator;
  bool hasCreator() => _creator != null;

  void _initializeFields() {
    _sport = snapshotData['sport'] as String?;
    _date = snapshotData['date'] as String?;
    _time = snapshotData['time'] as String?;
    _skill = snapshotData['skill'] as String?;
    _public = snapshotData['public'] as bool?;
    _location = snapshotData['location'] as String?;
    _description = snapshotData['description'] as String?;
    _gameTitle = snapshotData['game_title'] as String?;
    _attendees = getDataList(snapshotData['attendees']);
    _totalPlayers = castToType<int>(snapshotData['totalPlayers']);
    _image = snapshotData['image'] as String?;
    _creator = snapshotData['creator'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('games');

  static Stream<GamesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => GamesRecord.fromSnapshot(s));

  static Future<GamesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => GamesRecord.fromSnapshot(s));

  static GamesRecord fromSnapshot(DocumentSnapshot snapshot) => GamesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static GamesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      GamesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'GamesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is GamesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createGamesRecordData({
  String? sport,
  String? date,
  String? time,
  String? skill,
  bool? public,
  String? location,
  String? description,
  String? gameTitle,
  int? totalPlayers,
  String? image,
  DocumentReference? creator,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'sport': sport,
      'date': date,
      'time': time,
      'skill': skill,
      'public': public,
      'location': location,
      'description': description,
      'game_title': gameTitle,
      'totalPlayers': totalPlayers,
      'image': image,
      'creator': creator,
    }.withoutNulls,
  );

  return firestoreData;
}

class GamesRecordDocumentEquality implements Equality<GamesRecord> {
  const GamesRecordDocumentEquality();

  @override
  bool equals(GamesRecord? e1, GamesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.sport == e2?.sport &&
        e1?.date == e2?.date &&
        e1?.time == e2?.time &&
        e1?.skill == e2?.skill &&
        e1?.public == e2?.public &&
        e1?.location == e2?.location &&
        e1?.description == e2?.description &&
        e1?.gameTitle == e2?.gameTitle &&
        listEquality.equals(e1?.attendees, e2?.attendees) &&
        e1?.totalPlayers == e2?.totalPlayers &&
        e1?.image == e2?.image &&
        e1?.creator == e2?.creator;
  }

  @override
  int hash(GamesRecord? e) => const ListEquality().hash([
        e?.sport,
        e?.date,
        e?.time,
        e?.skill,
        e?.public,
        e?.location,
        e?.description,
        e?.gameTitle,
        const ListEquality().hash(e?.attendees),
        e?.totalPlayers,
        e?.image,
        e?.creator
      ]);

  @override
  bool isValidKey(Object? o) => o is GamesRecord;
}
