import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/listchauffeurs/listchauffeurs_widget.dart';
import '/index.dart';
import 'listchauffeurs_widget.dart' show ListchauffeursWidget;
import 'package:flutter/material.dart';

class ListchauffeursModel extends FlutterFlowModel<ListchauffeursWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Algolia Search Results from action on IconButton
  List<ChauffeursRecord>? algoliaSearchResults = [];
  // Stores action output result for [AdMob - Show Interstitial Ad] action in IconButton widget.
  bool? interstitialAdSuccess;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
