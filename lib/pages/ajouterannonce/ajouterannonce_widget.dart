import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_place_picker.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/admob_util.dart' as admob;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ajouterannonce_model.dart';
export 'ajouterannonce_model.dart';

class AjouterannonceWidget extends StatefulWidget {
  const AjouterannonceWidget({super.key});

  static String routeName = 'AJOUTERANNONCE';
  static String routePath = '/ajouterannonce';

  @override
  State<AjouterannonceWidget> createState() => _AjouterannonceWidgetState();
}

class _AjouterannonceWidgetState extends State<AjouterannonceWidget> {
  late AjouterannonceModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AjouterannonceModel());

    logFirebaseEvent('screen_view',
        parameters: {'screen_name': 'AJOUTERANNONCE'});
    _model.annonerTextController ??= TextEditingController();
    _model.annonerFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: Colors.black,
          automaticallyImplyLeading: false,
          title: Text(
            FFLocalizations.of(context).getText(
              'z5hvlg4c' /* AJOUTER UNE ANNONCE */,
            ),
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  font: GoogleFonts.poppins(
                    fontWeight:
                        FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
                  color: Colors.white,
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                ),
          ),
          actions: [
            FlutterFlowIconButton(
              borderColor: Colors.transparent,
              borderRadius: 30.0,
              borderWidth: 1.0,
              buttonSize: 60.0,
              icon: Icon(
                Icons.clear,
                color: Colors.white,
                size: 30.0,
              ),
              onPressed: () async {
                logFirebaseEvent('AJOUTERANNONCE_PAGE_clear_ICN_ON_TAP');
                logFirebaseEvent('IconButton_navigate_back');
                Navigator.pop(context);
              },
            ),
          ],
          centerTitle: false,
          elevation: 4.0,
        ),
        body: SafeArea(
          top: true,
          child: StreamBuilder<List<NotificationchauffeurRecord>>(
            stream: queryNotificationchauffeurRecord(
              queryBuilder: (notificationchauffeurRecord) =>
                  notificationchauffeurRecord
                      .where(
                        'ville',
                        isEqualTo: _model.placePicker1Value.city,
                      )
                      .where(
                        'type',
                        isEqualTo: FFAppState().typeannonce,
                      ),
              singleRecord: true,
            ),
            builder: (context, snapshot) {
              // Customize what your widget looks like when it's loading.
              if (!snapshot.hasData) {
                return Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: SpinKitPulse(
                      color: FlutterFlowTheme.of(context).primary,
                      size: 50.0,
                    ),
                  ),
                );
              }
              List<NotificationchauffeurRecord>
                  containerNotificationchauffeurRecordList = snapshot.data!;
              final containerNotificationchauffeurRecord =
                  containerNotificationchauffeurRecordList.isNotEmpty
                      ? containerNotificationchauffeurRecordList.first
                      : null;

              return Container(
                width: double.infinity,
                height: MediaQuery.sizeOf(context).height * 1.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                ),
                child: StreamBuilder<List<NotificationsRecord>>(
                  stream: queryNotificationsRecord(
                    queryBuilder: (notificationsRecord) => notificationsRecord
                        .where(
                          'ville',
                          isEqualTo: _model.placePicker1Value.city,
                        )
                        .where(
                          'type',
                          isEqualTo: FFAppState().typeannonce,
                        ),
                    singleRecord: true,
                  ),
                  builder: (context, snapshot) {
                    // Customize what your widget looks like when it's loading.
                    if (!snapshot.hasData) {
                      return Center(
                        child: SizedBox(
                          width: 50.0,
                          height: 50.0,
                          child: SpinKitPulse(
                            color: FlutterFlowTheme.of(context).primary,
                            size: 50.0,
                          ),
                        ),
                      );
                    }
                    List<NotificationsRecord> columnNotificationsRecordList =
                        snapshot.data!;
                    final columnNotificationsRecord =
                        columnNotificationsRecordList.isNotEmpty
                            ? columnNotificationsRecordList.first
                            : null;

                    return SingleChildScrollView(
                      primary: false,
                      child: Column(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 30.0, 16.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Text(
                                    FFLocalizations.of(context).getText(
                                      'wtrpwe7i' /* entrer le information suivante... */,
                                    ),
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.black,
                                          fontSize: 18.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 30.0, 16.0, 0.0),
                            child: Material(
                              color: Colors.transparent,
                              elevation: 10.0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              child: Container(
                                width: double.infinity,
                                height: 120.0,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                                child: TextFormField(
                                  controller: _model.annonerTextController,
                                  focusNode: _model.annonerFocusNode,
                                  autofocus: false,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    isDense: false,
                                    labelText:
                                        FFLocalizations.of(context).getText(
                                      'fa16gvb6' /*  L'ANNONCE */,
                                    ),
                                    labelStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.black,
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    hintText:
                                        FFLocalizations.of(context).getText(
                                      'vxocbvxj' /* ENTRER L'ANNONCE */,
                                    ),
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    errorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    focusedErrorBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color: Color(0x00000000),
                                        width: 1.0,
                                      ),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            20.0, 20.0, 0.0, 0.0),
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.black,
                                        fontSize: 12.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                  textAlign: TextAlign.start,
                                  maxLines: 10,
                                  keyboardType: TextInputType.multiline,
                                  validator: _model
                                      .annonerTextControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 5.0, 0.0),
                                    child: Container(
                                      width: double.infinity,
                                      height: 50.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFEEEEEE),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      child: FlutterFlowPlacePicker(
                                        iOSGoogleMapsApiKey:
                                            'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                        androidGoogleMapsApiKey:
                                            'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                        webGoogleMapsApiKey:
                                            'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                        onSelect: (place) async {
                                          safeSetState(() =>
                                              _model.placePicker1Value = place);
                                        },
                                        defaultText:
                                            FFLocalizations.of(context).getText(
                                          'i50aw1ho' /* la ville de départ */,
                                        ),
                                        icon: Icon(
                                          Icons.place,
                                          color: Color(0xFF9E9E9E),
                                          size: 16.0,
                                        ),
                                        buttonOptions: FFButtonOptions(
                                          width: double.infinity,
                                          height: 50.0,
                                          color: Colors.white,
                                          textAlign: TextAlign.start,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF9E9E9E),
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                          elevation: 10.0,
                                          borderSide: BorderSide(
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        5.0, 0.0, 16.0, 0.0),
                                    child: Container(
                                      width: double.infinity,
                                      height: 50.0,
                                      decoration: BoxDecoration(
                                        color: Color(0xFFEEEEEE),
                                        borderRadius:
                                            BorderRadius.circular(8.0),
                                      ),
                                      child: FlutterFlowPlacePicker(
                                        iOSGoogleMapsApiKey:
                                            'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                        androidGoogleMapsApiKey:
                                            'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                        webGoogleMapsApiKey:
                                            'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                        onSelect: (place) async {
                                          safeSetState(() =>
                                              _model.placePicker2Value = place);
                                        },
                                        defaultText:
                                            FFLocalizations.of(context).getText(
                                          'rwfkefhd' /* la ville d'arrivée  */,
                                        ),
                                        icon: Icon(
                                          Icons.place,
                                          color: Color(0xFF9E9E9E),
                                          size: 16.0,
                                        ),
                                        buttonOptions: FFButtonOptions(
                                          width: double.infinity,
                                          height: 50.0,
                                          color: Colors.white,
                                          textAlign: TextAlign.start,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                ),
                                                color: Color(0xFF9E9E9E),
                                                fontSize: 12.0,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                          elevation: 10.0,
                                          borderSide: BorderSide(
                                            width: 1.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 0.0),
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_zltr9j6w_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce =
                                          'Camion Porteur';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/vnimc_1.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_4luoh256_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce = 'camion Benne';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/49svh_2.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_ocj4usca_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce =
                                          'camion Remoque';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/2emqy_5.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_d287veik_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce = 'Semi-Remoque';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/fijek_4.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_t1wzaza1_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce =
                                          'Camion Citern';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/3a9k2_3.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_5xpza3bv_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce =
                                          'camion plateau';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/k7eg7_8.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_5wp7uxku_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce =
                                          'camion frigorifique';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/x7hc1_7.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_oj530563_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce = 'Camionnette';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/nswz3_9.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  InkWell(
                                    splashColor: Colors.transparent,
                                    focusColor: Colors.transparent,
                                    hoverColor: Colors.transparent,
                                    highlightColor: Colors.transparent,
                                    onTap: () async {
                                      logFirebaseEvent(
                                          'AJOUTERANNONCE_Image_undise8b_ON_TAP');
                                      logFirebaseEvent(
                                          'Image_update_app_state');
                                      FFAppState().typeannonce = 'Porte char';
                                      FFAppState().update(() {});
                                    },
                                    child: Image.asset(
                                      'assets/images/Camion_Porteur.png',
                                      width: 200.0,
                                      height: 150.0,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 20.0, 0.0, 0.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  FFAppState().typeannonce,
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                        color: Colors.black,
                                        fontSize: 22.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 30.0, 16.0, 0.0),
                            child: InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                logFirebaseEvent(
                                    'AJOUTERANNONCE_Container_bvofc2bv_ON_TAP');
                                logFirebaseEvent('Container_date_time_picker');
                                await DatePicker.showDatePicker(
                                  context,
                                  showTitleActions: true,
                                  onConfirm: (date) {
                                    safeSetState(() {
                                      _model.datePicked = date;
                                    });
                                  },
                                  currentTime: getCurrentTimestamp,
                                  minTime: getCurrentTimestamp,
                                  locale: LocaleType.values.firstWhere(
                                    (l) =>
                                        l.name ==
                                        FFLocalizations.of(context)
                                            .languageCode,
                                    orElse: () => LocaleType.en,
                                  ),
                                );

                                logFirebaseEvent('Container_update_app_state');

                                FFAppState().update(() {});
                              },
                              child: Material(
                                color: Colors.transparent,
                                elevation: 10.0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Container(
                                  width: double.infinity,
                                  height: 50.0,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          valueOrDefault<String>(
                                            dateTimeFormat(
                                              "d/M/y",
                                              FFAppState().ladate,
                                              locale:
                                                  FFLocalizations.of(context)
                                                      .languageCode,
                                            ),
                                            'la date de depart',
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color: Colors.black,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 20.0, 16.0, 20.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                FFButtonWidget(
                                  onPressed: () async {
                                    logFirebaseEvent(
                                        'AJOUTERANNONCE_PAGE_ANNONCER_BTN_ON_TAP');
                                    if (valueOrDefault(
                                            currentUserDocument
                                                ?.clientouchauffeur,
                                            '') ==
                                        'CHAUFFEUR') {
                                      logFirebaseEvent('Button_backend_call');

                                      var aNNONCECheffRecordReference1 =
                                          ANNONCECheffRecord.collection.doc();
                                      await aNNONCECheffRecordReference1
                                          .set(createANNONCECheffRecordData(
                                        annonce:
                                            _model.annonerTextController.text,
                                        phoneNumber: currentPhoneNumber,
                                        villededepart:
                                            _model.placePicker1Value.city,
                                        villeariver:
                                            _model.placePicker2Value.city,
                                        datededepart: _model.datePicked,
                                        ladateannoce: getCurrentTimestamp,
                                        isclient: false,
                                        typeDecamion: FFAppState().typeannonce,
                                      ));
                                      _model.ref = ANNONCECheffRecord
                                          .getDocumentFromData(
                                              createANNONCECheffRecordData(
                                                annonce: _model
                                                    .annonerTextController.text,
                                                phoneNumber: currentPhoneNumber,
                                                villededepart: _model
                                                    .placePicker1Value.city,
                                                villeariver: _model
                                                    .placePicker2Value.city,
                                                datededepart: _model.datePicked,
                                                ladateannoce:
                                                    getCurrentTimestamp,
                                                isclient: false,
                                                typeDecamion:
                                                    FFAppState().typeannonce,
                                              ),
                                              aNNONCECheffRecordReference1);
                                      logFirebaseEvent('Button_ad_mob');

                                      admob.loadInterstitialAd(
                                        "",
                                        "ca-app-pub-4714937752976258/4212213140",
                                        true,
                                      );

                                      if (containerNotificationchauffeurRecord !=
                                          null) {
                                        logFirebaseEvent('Button_backend_call');

                                        await containerNotificationchauffeurRecord
                                            .reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'ref': FieldValue.arrayUnion(
                                                  [currentUserReference]),
                                            },
                                          ),
                                        });
                                      } else {
                                        logFirebaseEvent('Button_backend_call');

                                        await NotificationchauffeurRecord
                                            .collection
                                            .doc()
                                            .set({
                                          ...createNotificationchauffeurRecordData(
                                            ville:
                                                _model.placePicker1Value.city,
                                            type: FFAppState().typeannonce,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'ref': [currentUserReference],
                                            },
                                          ),
                                        });
                                      }

                                      if (columnNotificationsRecord != null) {}
                                      logFirebaseEvent('Button_navigate_to');
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ChauffeursannoncesWidget(),
                                        ),
                                        (r) => false,
                                      );
                                    } else {
                                      logFirebaseEvent('Button_backend_call');

                                      await ANNONCECheffRecord.collection
                                          .doc()
                                          .set(createANNONCECheffRecordData(
                                            annonce: _model
                                                .annonerTextController.text,
                                            phoneNumber: currentPhoneNumber,
                                            villededepart:
                                                _model.placePicker1Value.city,
                                            villeariver:
                                                _model.placePicker2Value.city,
                                            datededepart: _model.datePicked,
                                            ladateannoce: getCurrentTimestamp,
                                            isclient: true,
                                            typeDecamion:
                                                FFAppState().typeannonce,
                                          ));
                                      logFirebaseEvent('Button_ad_mob');

                                      admob.loadInterstitialAd(
                                        "",
                                        "ca-app-pub-4714937752976258/4212213140",
                                        true,
                                      );

                                      if (columnNotificationsRecord != null) {
                                        logFirebaseEvent('Button_backend_call');

                                        await columnNotificationsRecord
                                            .reference
                                            .update({
                                          ...mapToFirestore(
                                            {
                                              'ref': FieldValue.arrayUnion(
                                                  [currentUserReference]),
                                            },
                                          ),
                                        });
                                      } else {
                                        logFirebaseEvent('Button_backend_call');

                                        await NotificationsRecord.collection
                                            .doc()
                                            .set({
                                          ...createNotificationsRecordData(
                                            ville:
                                                _model.placePicker1Value.city,
                                            type: FFAppState().typeannonce,
                                          ),
                                          ...mapToFirestore(
                                            {
                                              'ref': [currentUserReference],
                                            },
                                          ),
                                        });
                                      }

                                      if (containerNotificationchauffeurRecord !=
                                          null) {}
                                      logFirebaseEvent('Button_navigate_to');
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              ClientsannoncesWidget(),
                                        ),
                                        (r) => false,
                                      );
                                    }

                                    logFirebaseEvent('Button_ad_mob');

                                    _model.interstitialAdSuccess =
                                        await admob.showInterstitialAd();

                                    safeSetState(() {});
                                  },
                                  text: FFLocalizations.of(context).getText(
                                    'bku3nex8' /* ANNONCER  */,
                                  ),
                                  options: FFButtonOptions(
                                    width: 250.0,
                                    height: 50.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: Color(0xFF05060B),
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    elevation: 10.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                      width: 1.0,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
