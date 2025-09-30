import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/chauffeursannonces/chauffeursannonces_widget.dart';
import '/index.dart';
import 'chauffeursannonces_widget.dart' show ChauffeursannoncesWidget;
import 'package:flutter/material.dart';

class ChauffeursannoncesModel
    extends FlutterFlowModel<ChauffeursannoncesWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [AdMob - Show Interstitial Ad] action in IconButton widget.
  bool? interstitialAdSuccess4;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Algolia Search Results from action on IconButton
  List<ANNONCECheffRecord>? algoliaSearchResults = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
