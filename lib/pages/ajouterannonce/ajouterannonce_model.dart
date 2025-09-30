import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'ajouterannonce_widget.dart' show AjouterannonceWidget;
import 'package:flutter/material.dart';

class AjouterannonceModel extends FlutterFlowModel<AjouterannonceWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for annoner widget.
  FocusNode? annonerFocusNode;
  TextEditingController? annonerTextController;
  String? Function(BuildContext, String?)? annonerTextControllerValidator;
  // State field(s) for PlacePicker1 widget.
  FFPlace placePicker1Value = FFPlace();
  // State field(s) for PlacePicker2 widget.
  FFPlace placePicker2Value = FFPlace();
  DateTime? datePicked;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ANNONCECheffRecord? ref;
  // Stores action output result for [AdMob - Show Interstitial Ad] action in Button widget.
  bool? interstitialAdSuccess;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    annonerFocusNode?.dispose();
    annonerTextController?.dispose();
  }
}
