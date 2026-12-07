import '/backend/backend.dart';
import '/components/navbarr_widget.dart';
import '/flutter_flow/flutter_flow_data_table.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'tagihan_widget.dart' show TagihanWidget;
import 'package:flutter/material.dart';

class TagihanModel extends FlutterFlowModel<TagihanWidget> {
  ///  Local state fields for this page.

  List<BiayaRecord> datatagihanku = [];
  void addToDatatagihanku(BiayaRecord item) => datatagihanku.add(item);
  void removeFromDatatagihanku(BiayaRecord item) => datatagihanku.remove(item);
  void removeAtIndexFromDatatagihanku(int index) =>
      datatagihanku.removeAt(index);
  void insertAtIndexInDatatagihanku(int index, BiayaRecord item) =>
      datatagihanku.insert(index, item);
  void updateDatatagihankuAtIndex(int index, Function(BiayaRecord) updateFn) =>
      datatagihanku[index] = updateFn(datatagihanku[index]);

  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // Stores action output result for [Firestore Query - Query a collection] action in tagihan widget.
  List<BiayaRecord>? datatagihan;
  // State field(s) for PaginatedDataTable widget.
  final paginatedDataTableController =
      FlutterFlowDataTableController<BiayaRecord>();
  // Model for navbarr component.
  late NavbarrModel navbarrModel;

  @override
  void initState(BuildContext context) {
    navbarrModel = createModel(context, () => NavbarrModel());
  }

  @override
  void dispose() {
    unfocusNode.dispose();
    navbarrModel.dispose();
  }
}
