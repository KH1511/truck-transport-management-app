import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verifiernemurochauffup_widget.dart' show VerifiernemurochauffupWidget;
import 'package:flutter/material.dart';

class VerifiernemurochauffupModel
    extends FlutterFlowModel<VerifiernemurochauffupWidget> {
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
