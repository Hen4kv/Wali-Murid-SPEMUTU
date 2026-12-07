import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class BiayaRecord extends FirestoreRecord {
  BiayaRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Nama" field.
  String? _nama;
  String get nama => _nama ?? '';
  bool hasNama() => _nama != null;

  // "bayar" field.
  int? _bayar;
  int get bayar => _bayar ?? 0;
  bool hasBayar() => _bayar != null;

  // "jenis" field.
  String? _jenis;
  String get jenis => _jenis ?? '';
  bool hasJenis() => _jenis != null;

  // "tagihan" field.
  int? _tagihan;
  int get tagihan => _tagihan ?? 0;
  bool hasTagihan() => _tagihan != null;

  void _initializeFields() {
    _nama = snapshotData['Nama'] as String?;
    _bayar = castToType<int>(snapshotData['bayar']);
    _jenis = snapshotData['jenis'] as String?;
    _tagihan = castToType<int>(snapshotData['tagihan']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Biaya');

  static Stream<BiayaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => BiayaRecord.fromSnapshot(s));

  static Future<BiayaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => BiayaRecord.fromSnapshot(s));

  static BiayaRecord fromSnapshot(DocumentSnapshot snapshot) => BiayaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static BiayaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      BiayaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'BiayaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is BiayaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createBiayaRecordData({
  String? nama,
  int? bayar,
  String? jenis,
  int? tagihan,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nama': nama,
      'bayar': bayar,
      'jenis': jenis,
      'tagihan': tagihan,
    }.withoutNulls,
  );

  return firestoreData;
}

class BiayaRecordDocumentEquality implements Equality<BiayaRecord> {
  const BiayaRecordDocumentEquality();

  @override
  bool equals(BiayaRecord? e1, BiayaRecord? e2) {
    return e1?.nama == e2?.nama &&
        e1?.bayar == e2?.bayar &&
        e1?.jenis == e2?.jenis &&
        e1?.tagihan == e2?.tagihan;
  }

  @override
  int hash(BiayaRecord? e) =>
      const ListEquality().hash([e?.nama, e?.bayar, e?.jenis, e?.tagihan]);

  @override
  bool isValidKey(Object? o) => o is BiayaRecord;
}
