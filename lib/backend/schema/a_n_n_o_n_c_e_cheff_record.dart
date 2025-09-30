import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ANNONCECheffRecord extends FirestoreRecord {
  ANNONCECheffRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "annonce" field.
  String? _annonce;
  String get annonce => _annonce ?? '';
  bool hasAnnonce() => _annonce != null;

  // "phone_Number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "villededepart" field.
  String? _villededepart;
  String get villededepart => _villededepart ?? '';
  bool hasVillededepart() => _villededepart != null;

  // "villeariver" field.
  String? _villeariver;
  String get villeariver => _villeariver ?? '';
  bool hasVilleariver() => _villeariver != null;

  // "ladateannoce" field.
  DateTime? _ladateannoce;
  DateTime? get ladateannoce => _ladateannoce;
  bool hasLadateannoce() => _ladateannoce != null;

  // "datededepart" field.
  DateTime? _datededepart;
  DateTime? get datededepart => _datededepart;
  bool hasDatededepart() => _datededepart != null;

  // "isclient" field.
  bool? _isclient;
  bool get isclient => _isclient ?? false;
  bool hasIsclient() => _isclient != null;

  // "TypeDecamion" field.
  String? _typeDecamion;
  String get typeDecamion => _typeDecamion ?? '';
  bool hasTypeDecamion() => _typeDecamion != null;

  // "ref" field.
  DocumentReference? _ref;
  DocumentReference? get ref => _ref;
  bool hasRef() => _ref != null;

  void _initializeFields() {
    _annonce = snapshotData['annonce'] as String?;
    _phoneNumber = snapshotData['phone_Number'] as String?;
    _villededepart = snapshotData['villededepart'] as String?;
    _villeariver = snapshotData['villeariver'] as String?;
    _ladateannoce = snapshotData['ladateannoce'] as DateTime?;
    _datededepart = snapshotData['datededepart'] as DateTime?;
    _isclient = snapshotData['isclient'] as bool?;
    _typeDecamion = snapshotData['TypeDecamion'] as String?;
    _ref = snapshotData['ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ANNONCE_cheff');

  static Stream<ANNONCECheffRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ANNONCECheffRecord.fromSnapshot(s));

  static Future<ANNONCECheffRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ANNONCECheffRecord.fromSnapshot(s));

  static ANNONCECheffRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ANNONCECheffRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ANNONCECheffRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ANNONCECheffRecord._(reference, mapFromFirestore(data));

  static ANNONCECheffRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      ANNONCECheffRecord.getDocumentFromData(
        {
          'annonce': snapshot.data['annonce'],
          'phone_Number': snapshot.data['phone_Number'],
          'villededepart': snapshot.data['villededepart'],
          'villeariver': snapshot.data['villeariver'],
          'ladateannoce': convertAlgoliaParam(
            snapshot.data['ladateannoce'],
            ParamType.DateTime,
            false,
          ),
          'datededepart': convertAlgoliaParam(
            snapshot.data['datededepart'],
            ParamType.DateTime,
            false,
          ),
          'isclient': snapshot.data['isclient'],
          'TypeDecamion': snapshot.data['TypeDecamion'],
          'ref': convertAlgoliaParam(
            snapshot.data['ref'],
            ParamType.DocumentReference,
            false,
          ),
        },
        ANNONCECheffRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<ANNONCECheffRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'ANNONCE_cheff',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'ANNONCECheffRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ANNONCECheffRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createANNONCECheffRecordData({
  String? annonce,
  String? phoneNumber,
  String? villededepart,
  String? villeariver,
  DateTime? ladateannoce,
  DateTime? datededepart,
  bool? isclient,
  String? typeDecamion,
  DocumentReference? ref,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'annonce': annonce,
      'phone_Number': phoneNumber,
      'villededepart': villededepart,
      'villeariver': villeariver,
      'ladateannoce': ladateannoce,
      'datededepart': datededepart,
      'isclient': isclient,
      'TypeDecamion': typeDecamion,
      'ref': ref,
    }.withoutNulls,
  );

  return firestoreData;
}

class ANNONCECheffRecordDocumentEquality
    implements Equality<ANNONCECheffRecord> {
  const ANNONCECheffRecordDocumentEquality();

  @override
  bool equals(ANNONCECheffRecord? e1, ANNONCECheffRecord? e2) {
    return e1?.annonce == e2?.annonce &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.villededepart == e2?.villededepart &&
        e1?.villeariver == e2?.villeariver &&
        e1?.ladateannoce == e2?.ladateannoce &&
        e1?.datededepart == e2?.datededepart &&
        e1?.isclient == e2?.isclient &&
        e1?.typeDecamion == e2?.typeDecamion &&
        e1?.ref == e2?.ref;
  }

  @override
  int hash(ANNONCECheffRecord? e) => const ListEquality().hash([
        e?.annonce,
        e?.phoneNumber,
        e?.villededepart,
        e?.villeariver,
        e?.ladateannoce,
        e?.datededepart,
        e?.isclient,
        e?.typeDecamion,
        e?.ref
      ]);

  @override
  bool isValidKey(Object? o) => o is ANNONCECheffRecord;
}
