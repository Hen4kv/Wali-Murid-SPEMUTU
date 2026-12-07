import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  bool _Hasil = false;
  bool get Hasil => _Hasil;
  set Hasil(bool value) {
    _Hasil = value;
  }

  String _pilih = '';
  String get pilih => _pilih;
  set pilih(String value) {
    _pilih = value;
  }

  String _nama = '';
  String get nama => _nama;
  set nama(String value) {
    _nama = value;
  }
}
