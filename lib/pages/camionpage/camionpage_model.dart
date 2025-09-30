import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'camionpage_widget.dart' show CamionpageWidget;
import 'package:flutter/material.dart';

class CamionpageModel extends FlutterFlowModel<CamionpageWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataC36 = false;
  FFUploadedFile uploadedLocalFile_uploadDataC36 =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataC36 = '';

  // State field(s) for PTAC widget.
  String? ptacValue;
  FormFieldController<String>? ptacValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
