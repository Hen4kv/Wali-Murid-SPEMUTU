import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataDppRecord extends FirestoreRecord {
  DataDppRecord._(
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

  // "Angkatan" field.
  int? _angkatan;
  int get angkatan => _angkatan ?? 0;
  bool hasAngkatan() => _angkatan != null;

  // "Total_bayar" field.
  int? _totalBayar;
  int get totalBayar => _totalBayar ?? 0;
  bool hasTotalBayar() => _totalBayar != null;

  // "Terbayar" field.
  int? _terbayar;
  int get terbayar => _terbayar ?? 0;
  bool hasTerbayar() => _terbayar != null;

  // "Status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  void _initializeFields() {
    _nisn = castToType<int>(snapshotData['Nisn']);
    _nama = snapshotData['Nama'] as String?;
    _angkatan = castToType<int>(snapshotData['Angkatan']);
    _totalBayar = castToType<int>(snapshotData['Total_bayar']);
    _terbayar = castToType<int>(snapshotData['Terbayar']);
    _status = snapshotData['Status'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('data_dpp');

  static Stream<DataDppRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DataDppRecord.fromSnapshot(s));

  static Future<DataDppRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DataDppRecord.fromSnapshot(s));

  static DataDppRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DataDppRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DataDppRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DataDppRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DataDppRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DataDppRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDataDppRecordData({
  int? nisn,
  String? nama,
  int? angkatan,
  int? totalBayar,
  int? terbayar,
  String? status,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nisn': nisn,
      'Nama': nama,
      'Angkatan': angkatan,
      'Total_bayar': totalBayar,
      'Terbayar': terbayar,
      'Status': status,
    }.withoutNulls,
  );

  return firestoreData;
}

class DataDppRecordDocumentEquality implements Equality<DataDppRecord> {
  const DataDppRecordDocumentEquality();

  @override
  bool equals(DataDppRecord? e1, DataDppRecord? e2) {
    return e1?.nisn == e2?.nisn &&
        e1?.nama == e2?.nama &&
        e1?.angkatan == e2?.angkatan &&
        e1?.totalBayar == e2?.totalBayar &&
        e1?.terbayar == e2?.terbayar &&
        e1?.status == e2?.status;
  }

  @override
  int hash(DataDppRecord? e) => const ListEquality().hash(
      [e?.nisn, e?.nama, e?.angkatan, e?.totalBayar, e?.terbayar, e?.status]);

  @override
  bool isValidKey(Object? o) => o is DataDppRecord;
}
