import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class NotificationchauffeurRecord extends FirestoreRecord {
  NotificationchauffeurRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "ville" field.
  String? _ville;
  String get ville => _ville ?? '';
  bool hasVille() => _ville != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "ref" field.
  List<DocumentReference>? _ref;
  List<DocumentReference> get ref => _ref ?? const [];
  bool hasRef() => _ref != null;

  void _initializeFields() {
    _ville = snapshotData['ville'] as String?;
    _type = snapshotData['type'] as String?;
    _ref = getDataList(snapshotData['ref']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('notificationchauffeur');

  static Stream<NotificationchauffeurRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => NotificationchauffeurRecord.fromSnapshot(s));

  static Future<NotificationchauffeurRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => NotificationchauffeurRecord.fromSnapshot(s));

  static NotificationchauffeurRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NotificationchauffeurRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NotificationchauffeurRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NotificationchauffeurRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NotificationchauffeurRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NotificationchauffeurRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createNotificationchauffeurRecordData({
  String? ville,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'ville': ville,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class NotificationchauffeurRecordDocumentEquality
    implements Equality<NotificationchauffeurRecord> {
  const NotificationchauffeurRecordDocumentEquality();

  @override
  bool equals(
      NotificationchauffeurRecord? e1, NotificationchauffeurRecord? e2) {
    const listEquality = ListEquality();
    return e1?.ville == e2?.ville &&
        e1?.type == e2?.type &&
        listEquality.equals(e1?.ref, e2?.ref);
  }

  @override
  int hash(NotificationchauffeurRecord? e) =>
      const ListEquality().hash([e?.ville, e?.type, e?.ref]);

  @override
  bool isValidKey(Object? o) => o is NotificationchauffeurRecord;
}
