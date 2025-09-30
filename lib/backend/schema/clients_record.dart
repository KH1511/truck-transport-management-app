import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClientsRecord extends FirestoreRecord {
  ClientsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nomdeclient" field.
  String? _nomdeclient;
  String get nomdeclient => _nomdeclient ?? '';
  bool hasNomdeclient() => _nomdeclient != null;

  // "numero_telephone" field.
  String? _numeroTelephone;
  String get numeroTelephone => _numeroTelephone ?? '';
  bool hasNumeroTelephone() => _numeroTelephone != null;

  // "ville" field.
  String? _ville;
  String get ville => _ville ?? '';
  bool hasVille() => _ville != null;

  // "Profession" field.
  String? _profession;
  String get profession => _profession ?? '';
  bool hasProfession() => _profession != null;

  // "favchauffeurs" field.
  List<DocumentReference>? _favchauffeurs;
  List<DocumentReference> get favchauffeurs => _favchauffeurs ?? const [];
  bool hasFavchauffeurs() => _favchauffeurs != null;

  void _initializeFields() {
    _nomdeclient = snapshotData['nomdeclient'] as String?;
    _numeroTelephone = snapshotData['numero_telephone'] as String?;
    _ville = snapshotData['ville'] as String?;
    _profession = snapshotData['Profession'] as String?;
    _favchauffeurs = getDataList(snapshotData['favchauffeurs']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('CLIENTS');

  static Stream<ClientsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ClientsRecord.fromSnapshot(s));

  static Future<ClientsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ClientsRecord.fromSnapshot(s));

  static ClientsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ClientsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ClientsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ClientsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ClientsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ClientsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createClientsRecordData({
  String? nomdeclient,
  String? numeroTelephone,
  String? ville,
  String? profession,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nomdeclient': nomdeclient,
      'numero_telephone': numeroTelephone,
      'ville': ville,
      'Profession': profession,
    }.withoutNulls,
  );

  return firestoreData;
}

class ClientsRecordDocumentEquality implements Equality<ClientsRecord> {
  const ClientsRecordDocumentEquality();

  @override
  bool equals(ClientsRecord? e1, ClientsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.nomdeclient == e2?.nomdeclient &&
        e1?.numeroTelephone == e2?.numeroTelephone &&
        e1?.ville == e2?.ville &&
        e1?.profession == e2?.profession &&
        listEquality.equals(e1?.favchauffeurs, e2?.favchauffeurs);
  }

  @override
  int hash(ClientsRecord? e) => const ListEquality().hash([
        e?.nomdeclient,
        e?.numeroTelephone,
        e?.ville,
        e?.profession,
        e?.favchauffeurs
      ]);

  @override
  bool isValidKey(Object? o) => o is ClientsRecord;
}
