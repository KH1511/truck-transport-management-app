import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/chauffeur_profile/chauffeur_profile_widget.dart';
import '/index.dart';
import 'chauffeur_profile_widget.dart' show ChauffeurProfileWidget;
import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

class ChauffeurProfileModel extends FlutterFlowModel<ChauffeurProfileWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for NOM widget.
  FocusNode? nomFocusNode;
  TextEditingController? nomTextController;
  String? Function(BuildContext, String?)? nomTextControllerValidator;
  // State field(s) for NUMERO widget.
  FocusNode? numeroFocusNode;
  TextEditingController? numeroTextController;
  String? Function(BuildContext, String?)? numeroTextControllerValidator;
  // State field(s) for AGE widget.
  FocusNode? ageFocusNode;
  TextEditingController? ageTextController;
  String? Function(BuildContext, String?)? ageTextControllerValidator;
  // State field(s) for VILLE widget.
  FocusNode? villeFocusNode;
  TextEditingController? villeTextController;
  String? Function(BuildContext, String?)? villeTextControllerValidator;
  // State field(s) for annes widget.
  FocusNode? annesFocusNode;
  TextEditingController? annesTextController;
  String? Function(BuildContext, String?)? annesTextControllerValidator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // State field(s) for typecamion widget.
  FocusNode? typecamionFocusNode;
  TextEditingController? typecamionTextController;
  String? Function(BuildContext, String?)? typecamionTextControllerValidator;
  // State field(s) for PTAC widget.
  FocusNode? ptacFocusNode;
  TextEditingController? ptacTextController;
  String? Function(BuildContext, String?)? ptacTextControllerValidator;
  // State field(s) for ListView widget.

  PagingController<DocumentSnapshot?, ANNONCECheffRecord>?
      listViewPagingController;
  Query? listViewPagingQuery;
  List<StreamSubscription?> listViewStreamSubscriptions = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    nomFocusNode?.dispose();
    nomTextController?.dispose();

    numeroFocusNode?.dispose();
    numeroTextController?.dispose();

    ageFocusNode?.dispose();
    ageTextController?.dispose();

    villeFocusNode?.dispose();
    villeTextController?.dispose();

    annesFocusNode?.dispose();
    annesTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();

    typecamionFocusNode?.dispose();
    typecamionTextController?.dispose();

    ptacFocusNode?.dispose();
    ptacTextController?.dispose();

    listViewStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPagingController?.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, ANNONCECheffRecord> setListViewController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPagingController ??= _createListViewController(query, parent);
    if (listViewPagingQuery != query) {
      listViewPagingQuery = query;
      listViewPagingController?.refresh();
    }
    return listViewPagingController!;
  }

  PagingController<DocumentSnapshot?, ANNONCECheffRecord>
      _createListViewController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, ANNONCECheffRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryANNONCECheffRecordPage(
          queryBuilder: (_) => listViewPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewStreamSubscriptions,
          controller: controller,
          pageSize: 5,
          isStream: true,
        ),
      );
  }
}
