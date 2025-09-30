import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verifiernemurochauffin_widget.dart' show VerifiernemurochauffinWidget;
import 'package:flutter/material.dart';

class VerifiernemurochauffinModel
    extends FlutterFlowModel<VerifiernemurochauffinWidget> {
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
