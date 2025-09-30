import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CamionRecord extends FirestoreRecord {
  CamionRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "typedecamion" field.
  String? _typedecamion;
  String get typedecamion => _typedecamion ?? '';
  bool hasTypedecamion() => _typedecamion != null;

  // "photodecamion" field.
  String? _photodecamion;
  String get photodecamion => _photodecamion ?? '';
  bool hasPhotodecamion() => _photodecamion != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "PTAC" field.
  String? _ptac;
  String get ptac => _ptac ?? '';
  bool hasPtac() => _ptac != null;

  // "camionlogo" field.
  String? _camionlogo;
  String get camionlogo => _camionlogo ?? '';
  bool hasCamionlogo() => _camionlogo != null;

  void _initializeFields() {
    _typedecamion = snapshotData['typedecamion'] as String?;
    _photodecamion = snapshotData['photodecamion'] as String?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _ptac = snapshotData['PTAC'] as String?;
    _camionlogo = snapshotData['camionlogo'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('CAMION');

  static Stream<CamionRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CamionRecord.fromSnapshot(s));

  static Future<CamionRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CamionRecord.fromSnapshot(s));

  static CamionRecord fromSnapshot(DocumentSnapshot snapshot) => CamionRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CamionRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CamionRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CamionRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CamionRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCamionRecordData({
  String? typedecamion,
  String? photodecamion,
  String? phoneNumber,
  String? ptac,
  String? camionlogo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'typedecamion': typedecamion,
      'photodecamion': photodecamion,
      'phone_number': phoneNumber,
      'PTAC': ptac,
      'camionlogo': camionlogo,
    }.withoutNulls,
  );

  return firestoreData;
}

class CamionRecordDocumentEquality implements Equality<CamionRecord> {
  const CamionRecordDocumentEquality();

  @override
  bool equals(CamionRecord? e1, CamionRecord? e2) {
    return e1?.typedecamion == e2?.typedecamion &&
        e1?.photodecamion == e2?.photodecamion &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.ptac == e2?.ptac &&
        e1?.camionlogo == e2?.camionlogo;
  }

  @override
  int hash(CamionRecord? e) => const ListEquality().hash([
        e?.typedecamion,
        e?.photodecamion,
        e?.phoneNumber,
        e?.ptac,
        e?.camionlogo
      ]);

  @override
  bool isValidKey(Object? o) => o is CamionRecord;
}
