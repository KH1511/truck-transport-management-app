import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CompteRecord extends FirestoreRecord {
  CompteRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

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

  // "CLIENTOUCHAUFFEUR" field.
  String? _clientouchauffeur;
  String get clientouchauffeur => _clientouchauffeur ?? '';
  bool hasClientouchauffeur() => _clientouchauffeur != null;

  void _initializeFields() {
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _clientouchauffeur = snapshotData['CLIENTOUCHAUFFEUR'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('compte');

  static Stream<CompteRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CompteRecord.fromSnapshot(s));

  static Future<CompteRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CompteRecord.fromSnapshot(s));

  static CompteRecord fromSnapshot(DocumentSnapshot snapshot) => CompteRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CompteRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CompteRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CompteRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CompteRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCompteRecordData({
  DateTime? createdTime,
  String? phoneNumber,
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  String? clientouchauffeur,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'CLIENTOUCHAUFFEUR': clientouchauffeur,
    }.withoutNulls,
  );

  return firestoreData;
}

class CompteRecordDocumentEquality implements Equality<CompteRecord> {
  const CompteRecordDocumentEquality();

  @override
  bool equals(CompteRecord? e1, CompteRecord? e2) {
    return e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.clientouchauffeur == e2?.clientouchauffeur;
  }

  @override
  int hash(CompteRecord? e) => const ListEquality().hash([
        e?.createdTime,
        e?.phoneNumber,
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.clientouchauffeur
      ]);

  @override
  bool isValidKey(Object? o) => o is CompteRecord;
}
