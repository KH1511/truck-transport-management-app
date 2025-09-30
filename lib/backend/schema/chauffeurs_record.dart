import 'dart:async';

import '/backend/algolia/serialization_util.dart';
import '/backend/algolia/algolia_manager.dart';
import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ChauffeursRecord extends FirestoreRecord {
  ChauffeursRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "anneesDexperience" field.
  int? _anneesDexperience;
  int get anneesDexperience => _anneesDexperience ?? 0;
  bool hasAnneesDexperience() => _anneesDexperience != null;

  // "NEtoiles" field.
  int? _nEtoiles;
  int get nEtoiles => _nEtoiles ?? 0;
  bool hasNEtoiles() => _nEtoiles != null;

  // "localisation" field.
  LatLng? _localisation;
  LatLng? get localisation => _localisation;
  bool hasLocalisation() => _localisation != null;

  // "ville" field.
  String? _ville;
  String get ville => _ville ?? '';
  bool hasVille() => _ville != null;

  // "nomprenom" field.
  String? _nomprenom;
  String get nomprenom => _nomprenom ?? '';
  bool hasNomprenom() => _nomprenom != null;

  // "age" field.
  int? _age;
  int get age => _age ?? 0;
  bool hasAge() => _age != null;

  // "nemuro_telephone" field.
  String? _nemuroTelephone;
  String get nemuroTelephone => _nemuroTelephone ?? '';
  bool hasNemuroTelephone() => _nemuroTelephone != null;

  // "nbeval" field.
  int? _nbeval;
  int get nbeval => _nbeval ?? 0;
  bool hasNbeval() => _nbeval != null;

  // "resume" field.
  String? _resume;
  String get resume => _resume ?? '';
  bool hasResume() => _resume != null;

  void _initializeFields() {
    _anneesDexperience = castToType<int>(snapshotData['anneesDexperience']);
    _nEtoiles = castToType<int>(snapshotData['NEtoiles']);
    _localisation = snapshotData['localisation'] as LatLng?;
    _ville = snapshotData['ville'] as String?;
    _nomprenom = snapshotData['nomprenom'] as String?;
    _age = castToType<int>(snapshotData['age']);
    _nemuroTelephone = snapshotData['nemuro_telephone'] as String?;
    _nbeval = castToType<int>(snapshotData['nbeval']);
    _resume = snapshotData['resume'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('CHAUFFEURS');

  static Stream<ChauffeursRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ChauffeursRecord.fromSnapshot(s));

  static Future<ChauffeursRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ChauffeursRecord.fromSnapshot(s));

  static ChauffeursRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ChauffeursRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ChauffeursRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ChauffeursRecord._(reference, mapFromFirestore(data));

  static ChauffeursRecord fromAlgolia(AlgoliaObjectSnapshot snapshot) =>
      ChauffeursRecord.getDocumentFromData(
        {
          'anneesDexperience': convertAlgoliaParam(
            snapshot.data['anneesDexperience'],
            ParamType.int,
            false,
          ),
          'NEtoiles': convertAlgoliaParam(
            snapshot.data['NEtoiles'],
            ParamType.int,
            false,
          ),
          'localisation': convertAlgoliaParam(
            snapshot.data,
            ParamType.LatLng,
            false,
          ),
          'ville': snapshot.data['ville'],
          'nomprenom': snapshot.data['nomprenom'],
          'age': convertAlgoliaParam(
            snapshot.data['age'],
            ParamType.int,
            false,
          ),
          'nemuro_telephone': snapshot.data['nemuro_telephone'],
          'nbeval': convertAlgoliaParam(
            snapshot.data['nbeval'],
            ParamType.int,
            false,
          ),
          'resume': snapshot.data['resume'],
        },
        ChauffeursRecord.collection.doc(snapshot.objectID),
      );

  static Future<List<ChauffeursRecord>> search({
    String? term,
    FutureOr<LatLng>? location,
    int? maxResults,
    double? searchRadiusMeters,
    bool useCache = false,
  }) =>
      FFAlgoliaManager.instance
          .algoliaQuery(
            index: 'CHAUFFEURS',
            term: term,
            maxResults: maxResults,
            location: location,
            searchRadiusMeters: searchRadiusMeters,
            useCache: useCache,
          )
          .then((r) => r.map(fromAlgolia).toList());

  @override
  String toString() =>
      'ChauffeursRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ChauffeursRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createChauffeursRecordData({
  int? anneesDexperience,
  int? nEtoiles,
  LatLng? localisation,
  String? ville,
  String? nomprenom,
  int? age,
  String? nemuroTelephone,
  int? nbeval,
  String? resume,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'anneesDexperience': anneesDexperience,
      'NEtoiles': nEtoiles,
      'localisation': localisation,
      'ville': ville,
      'nomprenom': nomprenom,
      'age': age,
      'nemuro_telephone': nemuroTelephone,
      'nbeval': nbeval,
      'resume': resume,
    }.withoutNulls,
  );

  return firestoreData;
}

class ChauffeursRecordDocumentEquality implements Equality<ChauffeursRecord> {
  const ChauffeursRecordDocumentEquality();

  @override
  bool equals(ChauffeursRecord? e1, ChauffeursRecord? e2) {
    return e1?.anneesDexperience == e2?.anneesDexperience &&
        e1?.nEtoiles == e2?.nEtoiles &&
        e1?.localisation == e2?.localisation &&
        e1?.ville == e2?.ville &&
        e1?.nomprenom == e2?.nomprenom &&
        e1?.age == e2?.age &&
        e1?.nemuroTelephone == e2?.nemuroTelephone &&
        e1?.nbeval == e2?.nbeval &&
        e1?.resume == e2?.resume;
  }

  @override
  int hash(ChauffeursRecord? e) => const ListEquality().hash([
        e?.anneesDexperience,
        e?.nEtoiles,
        e?.localisation,
        e?.ville,
        e?.nomprenom,
        e?.age,
        e?.nemuroTelephone,
        e?.nbeval,
        e?.resume
      ]);

  @override
  bool isValidKey(Object? o) => o is ChauffeursRecord;
}
