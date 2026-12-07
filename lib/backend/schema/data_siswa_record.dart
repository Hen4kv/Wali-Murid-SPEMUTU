import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DataSiswaRecord extends FirestoreRecord {
  DataSiswaRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Nama" field.
  String? _nama;
  String get nama => _nama ?? '';
  bool hasNama() => _nama != null;

  // "NIS" field.
  String? _nis;
  String get nis => _nis ?? '';
  bool hasNis() => _nis != null;

  // "Tempat_lahir" field.
  String? _tempatLahir;
  String get tempatLahir => _tempatLahir ?? '';
  bool hasTempatLahir() => _tempatLahir != null;

  // "Alamat" field.
  String? _alamat;
  String get alamat => _alamat ?? '';
  bool hasAlamat() => _alamat != null;

  // "Nama_ayah" field.
  String? _namaAyah;
  String get namaAyah => _namaAyah ?? '';
  bool hasNamaAyah() => _namaAyah != null;

  // "Nama_ibu" field.
  String? _namaIbu;
  String get namaIbu => _namaIbu ?? '';
  bool hasNamaIbu() => _namaIbu != null;

  // "Tanggal_lahir" field.
  String? _tanggalLahir;
  String get tanggalLahir => _tanggalLahir ?? '';
  bool hasTanggalLahir() => _tanggalLahir != null;

  // "Kategori" field.
  String? _kategori;
  String get kategori => _kategori ?? '';
  bool hasKategori() => _kategori != null;

  // "Angkatan" field.
  int? _angkatan;
  int get angkatan => _angkatan ?? 0;
  bool hasAngkatan() => _angkatan != null;

  // "Nisn" field.
  String? _nisn;
  String get nisn => _nisn ?? '';
  bool hasNisn() => _nisn != null;

  void _initializeFields() {
    _nama = snapshotData['Nama'] as String?;
    _nis = snapshotData['NIS'] as String?;
    _tempatLahir = snapshotData['Tempat_lahir'] as String?;
    _alamat = snapshotData['Alamat'] as String?;
    _namaAyah = snapshotData['Nama_ayah'] as String?;
    _namaIbu = snapshotData['Nama_ibu'] as String?;
    _tanggalLahir = snapshotData['Tanggal_lahir'] as String?;
    _kategori = snapshotData['Kategori'] as String?;
    _angkatan = castToType<int>(snapshotData['Angkatan']);
    _nisn = snapshotData['Nisn'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Data_Siswa');

  static Stream<DataSiswaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DataSiswaRecord.fromSnapshot(s));

  static Future<DataSiswaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DataSiswaRecord.fromSnapshot(s));

  static DataSiswaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DataSiswaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DataSiswaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DataSiswaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DataSiswaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DataSiswaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDataSiswaRecordData({
  String? nama,
  String? nis,
  String? tempatLahir,
  String? alamat,
  String? namaAyah,
  String? namaIbu,
  String? tanggalLahir,
  String? kategori,
  int? angkatan,
  String? nisn,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nama': nama,
      'NIS': nis,
      'Tempat_lahir': tempatLahir,
      'Alamat': alamat,
      'Nama_ayah': namaAyah,
      'Nama_ibu': namaIbu,
      'Tanggal_lahir': tanggalLahir,
      'Kategori': kategori,
      'Angkatan': angkatan,
      'Nisn': nisn,
    }.withoutNulls,
  );

  return firestoreData;
}

class DataSiswaRecordDocumentEquality implements Equality<DataSiswaRecord> {
  const DataSiswaRecordDocumentEquality();

  @override
  bool equals(DataSiswaRecord? e1, DataSiswaRecord? e2) {
    return e1?.nama == e2?.nama &&
        e1?.nis == e2?.nis &&
        e1?.tempatLahir == e2?.tempatLahir &&
        e1?.alamat == e2?.alamat &&
        e1?.namaAyah == e2?.namaAyah &&
        e1?.namaIbu == e2?.namaIbu &&
        e1?.tanggalLahir == e2?.tanggalLahir &&
        e1?.kategori == e2?.kategori &&
        e1?.angkatan == e2?.angkatan &&
        e1?.nisn == e2?.nisn;
  }

  @override
  int hash(DataSiswaRecord? e) => const ListEquality().hash([
        e?.nama,
        e?.nis,
        e?.tempatLahir,
        e?.alamat,
        e?.namaAyah,
        e?.namaIbu,
        e?.tanggalLahir,
        e?.kategori,
        e?.angkatan,
        e?.nisn
      ]);

  @override
  bool isValidKey(Object? o) => o is DataSiswaRecord;
}
