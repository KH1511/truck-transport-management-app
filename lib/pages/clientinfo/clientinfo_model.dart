import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'clientinfo_widget.dart' show ClientinfoWidget;
import 'package:flutter/material.dart';

class ClientinfoModel extends FlutterFlowModel<ClientinfoWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataGjw = false;
  FFUploadedFile uploadedLocalFile_uploadDataGjw =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataGjw = '';

  // State field(s) for nom widget.
  FocusNode? nomFocusNode;
  TextEditingController? nomTextController;
  String? Function(BuildContext, String?)? nomTextControllerValidator;
  // State field(s) for Occupation widget.
  FocusNode? occupationFocusNode;
  TextEditingController? occupationTextController;
  String? Function(BuildContext, String?)? occupationTextControllerValidator;
  // State field(s) for PlacePicker widget.
  FFPlace placePickerValue = FFPlace();

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomFocusNode?.dispose();
    nomTextController?.dispose();

    occupationFocusNode?.dispose();
    occupationTextController?.dispose();
  }
}
