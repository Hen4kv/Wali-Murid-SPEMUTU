import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  Local state fields for this page.

  List<DataSiswaRecord> datasiswa = [];
  void addToDatasiswa(DataSiswaRecord item) => datasiswa.add(item);
  void removeFromDatasiswa(DataSiswaRecord item) => datasiswa.remove(item);
  void removeAtIndexFromDatasiswa(int index) => datasiswa.removeAt(index);
  void insertAtIndexInDatasiswa(int index, DataSiswaRecord item) =>
      datasiswa.insert(index, item);
  void updateDatasiswaAtIndex(int index, Function(DataSiswaRecord) updateFn) =>
      datasiswa[index] = updateFn(datasiswa[index]);

  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // Stores action output result for [Firestore Query - Query a collection] action in Login widget.
  List<DataSiswaRecord>? dataSiswa;
  // State field(s) for NISN widget.
  FocusNode? nisnFocusNode;
  TextEditingController? nisnTextController;
  String? Function(BuildContext, String?)? nisnTextControllerValidator;
  List<DataSiswaRecord> simpleSearchResults1 = [];
  var barcode = '';
  List<DataSiswaRecord> simpleSearchResults2 = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    unfocusNode.dispose();
    nisnFocusNode?.dispose();
    nisnTextController?.dispose();
  }
}
