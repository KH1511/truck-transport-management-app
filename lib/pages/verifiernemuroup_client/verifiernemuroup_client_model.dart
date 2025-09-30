import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verifiernemuroup_client_widget.dart' show VerifiernemuroupClientWidget;
import 'package:flutter/material.dart';

class VerifiernemuroupClientModel
    extends FlutterFlowModel<VerifiernemuroupClientWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for phoneNumber widget.
  FocusNode? phoneNumberFocusNode;
  TextEditingController? phoneNumberTextController;
  String? Function(BuildContext, String?)? phoneNumberTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    phoneNumberFocusNode?.dispose();
    phoneNumberTextController?.dispose();
  }
}
