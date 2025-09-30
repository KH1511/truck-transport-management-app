import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/clientsannonces/clientsannonces_widget.dart';
import '/index.dart';
import 'clientsannonces_widget.dart' show ClientsannoncesWidget;
import 'package:flutter/material.dart';

class ClientsannoncesModel extends FlutterFlowModel<ClientsannoncesWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [AdMob - Show Interstitial Ad] action in IconButton widget.
  bool? interstitialAdSuccess5;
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
