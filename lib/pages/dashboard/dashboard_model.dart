import '/backend/backend.dart';
import '/components/navbarr_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dashboard_widget.dart' show DashboardWidget;
import 'package:flutter/material.dart';

class DashboardModel extends FlutterFlowModel<DashboardWidget> {
  ///  Local state fields for this page.

  DocumentReference? data;

  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();
  // Stores action output result for [Firestore Query - Query a collection] action in dashboard widget.
  DataSiswaRecord? dataku;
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
