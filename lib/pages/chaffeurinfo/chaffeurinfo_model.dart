import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chaffeurinfo_widget.dart' show ChaffeurinfoWidget;
import 'package:flutter/material.dart';

class ChaffeurinfoModel extends FlutterFlowModel<ChaffeurinfoWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataQfr = false;
  FFUploadedFile uploadedLocalFile_uploadDataQfr =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataQfr = '';

  // State field(s) for nom widget.
  FocusNode? nomFocusNode;
  TextEditingController? nomTextController;
  String? Function(BuildContext, String?)? nomTextControllerValidator;
  // State field(s) for age widget.
  FocusNode? ageFocusNode;
  TextEditingController? ageTextController;
  String? Function(BuildContext, String?)? ageTextControllerValidator;
  // State field(s) for anneesExp widget.
  FocusNode? anneesExpFocusNode;
  TextEditingController? anneesExpTextController;
  String? Function(BuildContext, String?)? anneesExpTextControllerValidator;
  // State field(s) for resume widget.
  FocusNode? resumeFocusNode;
  TextEditingController? resumeTextController;
  String? Function(BuildContext, String?)? resumeTextControllerValidator;
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomFocusNode?.dispose();
    nomTextController?.dispose();

    ageFocusNode?.dispose();
    ageTextController?.dispose();

    anneesExpFocusNode?.dispose();
    anneesExpTextController?.dispose();

    resumeFocusNode?.dispose();
    resumeTextController?.dispose();
  }
}
