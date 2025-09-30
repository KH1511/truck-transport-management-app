import '/flutter_flow/flutter_flow_util.dart';
import '/pages/profile_c_l_i_e_n_t/profile_c_l_i_e_n_t_widget.dart';
import '/index.dart';
import 'profile_c_l_i_e_n_t_widget.dart' show ProfileCLIENTWidget;
import 'package:flutter/material.dart';

class ProfileCLIENTModel extends FlutterFlowModel<ProfileCLIENTWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataRbd = false;
  FFUploadedFile uploadedLocalFile_uploadDataRbd =
      FFUploadedFile(bytes: Uint8List.fromList([]));
  String uploadedFileUrl_uploadDataRbd = '';

  // State field(s) for TELE widget.
  FocusNode? teleFocusNode;
  TextEditingController? teleTextController;
  String? Function(BuildContext, String?)? teleTextControllerValidator;
  // State field(s) for NOM widget.
  FocusNode? nomFocusNode;
  TextEditingController? nomTextController;
  String? Function(BuildContext, String?)? nomTextControllerValidator;
  // State field(s) for Profession widget.
  FocusNode? professionFocusNode;
  TextEditingController? professionTextController;
  String? Function(BuildContext, String?)? professionTextControllerValidator;
  // State field(s) for VILLE widget.
  FocusNode? villeFocusNode;
  TextEditingController? villeTextController;
  String? Function(BuildContext, String?)? villeTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    teleFocusNode?.dispose();
    teleTextController?.dispose();

    nomFocusNode?.dispose();
    nomTextController?.dispose();

    professionFocusNode?.dispose();
    professionTextController?.dispose();

    villeFocusNode?.dispose();
    villeTextController?.dispose();
  }
}
