import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataSppRecord extends FirestoreRecord {
  DataSppRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Nisn" field.
  int? _nisn;
  int get nisn => _nisn ?? 0;
  bool hasNisn() => _nisn != null;

  // "Nama" field.
  String? _nama;
  String get nama => _nama ?? '';
  bool hasNama() => _nama != null;

  // "Juli" field.
  String? _juli;
  String get juli => _juli ?? '';
  bool hasJuli() => _juli != null;

  // "Agustud" field.
  String? _agustud;
  String get agustud => _agustud ?? '';
  bool hasAgustud() => _agustud != null;

  void _initializeFields() {
    _nisn = castToType<int>(snapshotData['Nisn']);
    _nama = snapshotData['Nama'] as String?;
    _juli = snapshotData['Juli'] as String?;
    _agustud = snapshotData['Agustud'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('data_spp');

  static Stream<DataSppRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DataSppRecord.fromSnapshot(s));

  static Future<DataSppRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DataSppRecord.fromSnapshot(s));

  static DataSppRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DataSppRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DataSppRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DataSppRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DataSppRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DataSppRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDataSppRecordData({
  int? nisn,
  String? nama,
  String? juli,
  String? agustud,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nisn': nisn,
      'Nama': nama,
      'Juli': juli,
      'Agustud': agustud,
    }.withoutNulls,
  );

  return firestoreData;
}

class DataSppRecordDocumentEquality implements Equality<DataSppRecord> {
  const DataSppRecordDocumentEquality();

  @override
  bool equals(DataSppRecord? e1, DataSppRecord? e2) {
    return e1?.nisn == e2?.nisn &&
        e1?.nama == e2?.nama &&
        e1?.juli == e2?.juli &&
        e1?.agustud == e2?.agustud;
  }

  @override
  int hash(DataSppRecord? e) =>
      const ListEquality().hash([e?.nisn, e?.nama, e?.juli, e?.agustud]);

  @override
  bool isValidKey(Object? o) => o is DataSppRecord;
}
