import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/firebase_storage/storage.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/flutter_flow/upload_data.dart';
import '/pages/homepagechauffeur/homepagechauffeur_widget.dart';
import '/flutter_flow/admob_util.dart' as admob;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'camionpage_model.dart';
export 'camionpage_model.dart';

class CamionpageWidget extends StatefulWidget {
  const CamionpageWidget({super.key});

  static String routeName = 'camionpage';
  static String routePath = '/camionpage';

  @override
  State<CamionpageWidget> createState() => _CamionpageWidgetState();
}

class _CamionpageWidgetState extends State<CamionpageWidget> {
  late CamionpageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CamionpageModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'camionpage'});
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: Colors.white,
      body: SafeArea(
        top: true,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      FFLocalizations.of(context).getText(
                        'xm7pc6lw' /* informations sur les camion */,
                      ),
                      textAlign: TextAlign.center,
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineMedium
                                      .fontStyle,
                                ),
                                color: Color(0xFFFD4E26),
                                fontSize: 20.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineMedium
                                    .fontStyle,
                              ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Text(
                        FFLocalizations.of(context).getText(
                          '4m6k2uhp' /* entrer les information suivant... */,
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF05060B),
                              fontSize: 18.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        FFLocalizations.of(context).getText(
                          '9fbpnxx4' /* Ajouter une image de votre cam... */,
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF05060B),
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 40.0, 20.0, 0.0),
                child: InkWell(
                  splashColor: Colors.transparent,
                  focusColor: Colors.transparent,
                  hoverColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () async {
                    logFirebaseEvent('CAMIONContainer_ignrt2ae_ON_TAP');
                    logFirebaseEvent('Container_upload_media_to_firebase');
                    final selectedMedia =
                        await selectMediaWithSourceBottomSheet(
                      context: context,
                      imageQuality: 50,
                      allowPhoto: true,
                      backgroundColor: Colors.white,
                      textColor: Colors.black,
                    );
                    if (selectedMedia != null &&
                        selectedMedia.every((m) =>
                            validateFileFormat(m.storagePath, context))) {
                      safeSetState(
                          () => _model.isDataUploading_uploadDataC36 = true);
                      var selectedUploadedFiles = <FFUploadedFile>[];

                      var downloadUrls = <String>[];
                      try {
                        showUploadMessage(
                          context,
                          'Uploading file...',
                          showLoading: true,
                        );
                        selectedUploadedFiles = selectedMedia
                            .map((m) => FFUploadedFile(
                                  name: m.storagePath.split('/').last,
                                  bytes: m.bytes,
                                  height: m.dimensions?.height,
                                  width: m.dimensions?.width,
                                  blurHash: m.blurHash,
                                ))
                            .toList();

                        downloadUrls = (await Future.wait(
                          selectedMedia.map(
                            (m) async =>
                                await uploadData(m.storagePath, m.bytes),
                          ),
                        ))
                            .where((u) => u != null)
                            .map((u) => u!)
                            .toList();
                      } finally {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        _model.isDataUploading_uploadDataC36 = false;
                      }
                      if (selectedUploadedFiles.length ==
                              selectedMedia.length &&
                          downloadUrls.length == selectedMedia.length) {
                        safeSetState(() {
                          _model.uploadedLocalFile_uploadDataC36 =
                              selectedUploadedFiles.first;
                          _model.uploadedFileUrl_uploadDataC36 =
                              downloadUrls.first;
                        });
                        showUploadMessage(context, 'Success!');
                      } else {
                        safeSetState(() {});
                        showUploadMessage(context, 'Failed to upload data');
                        return;
                      }
                    }
                  },
                  child: Material(
                    color: Colors.transparent,
                    elevation: 10.0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 200.0,
                      decoration: BoxDecoration(
                        color: Color(0xFFFAF9FA),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(10.0),
                        child: Image.network(
                          valueOrDefault<String>(
                            _model.uploadedFileUrl_uploadDataC36,
                            'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2F3d-trucks.jpg?alt=media&token=094089b5-7a69-47c8-b2bf-2b584f0affd9',
                          ),
                          width: 100.0,
                          height: 100.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        FFLocalizations.of(context).getText(
                          '1niggfh0' /* Choisir le type de votre camio... */,
                        ),
                        textAlign: TextAlign.center,
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.poppins(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Color(0xFF05060B),
                              fontSize: 14.0,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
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
                              'CAMIONPAGE_PAGE_Image_cmezc0aj_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'camion porteur';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2F3d-render-of-cargo-delivery-truck.jpg?alt=media&token=59edd88f-f2c0-4ab3-955b-3bc9253e1c0c';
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
                              'CAMIONPAGE_PAGE_Image_rhrcqz80_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'camion Benne';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamoin10.jpeg?alt=media&token=c1922413-379d-4832-b07c-cdd5cd35ad03';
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
                              'CAMIONPAGE_PAGE_Image_e9xwe3x1_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'camion Remoque';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamion3_auto_x2.jpg?alt=media&token=671444e9-d361-43f7-a606-e185bb80ef41';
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
                              'CAMIONPAGE_PAGE_Image_24oqpfda_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'Semi-Remoque';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamion8.png?alt=media&token=c17f539d-2dfb-43a3-ad4b-d6bd812457c5';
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
                              'CAMIONPAGE_PAGE_Image_j2f82hfr_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'Camion Citern';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamion5.png?alt=media&token=e1fdb446-94bd-4589-938d-ab87b32d25bc';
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
                              'CAMIONPAGE_PAGE_Image_fmjrhxu4_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'camion plateau';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamion3.png?alt=media&token=04386009-7e7b-4aee-a64b-8b672de6f3e1';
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
                              'CAMIONPAGE_PAGE_Image_5swr5f9s_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'camion frigorifique';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamion4.png?alt=media&token=791e4f33-a878-49ae-b471-5884e8697b92';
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
                              'CAMIONPAGE_PAGE_Image_p26yizox_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'Camionnette';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2Fcamion1.png?alt=media&token=49c98ee1-cf9e-41e4-baa1-fb03e5f627a6';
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
                              'CAMIONPAGE_PAGE_Image_it0atxku_ON_TAP');
                          logFirebaseEvent('Image_update_app_state');
                          FFAppState().typedecamion = 'Porte char';
                          FFAppState().camionlogo =
                              'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2FCamion%20Porteur%20(1).png?alt=media&token=b78d1506-5400-4c74-9a4d-9ba4ff3b1a4d';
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
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      FFAppState().typedecamion,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.poppins(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: Color(0xFFFD4E26),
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
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 0.0),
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
                      color: Color(0xFFEEEEEE),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    child: FlutterFlowDropDown<String>(
                      controller: _model.ptacValueController ??=
                          FormFieldController<String>(null),
                      options: [
                        FFLocalizations.of(context).getText(
                          '4ob1r54x' /* moins de 20 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'tulsp2d5' /* 20 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'euny2non' /* 21 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          '0m2zb2ir' /* 22 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'x1zyy6tg' /* 23 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          '2li8ue0d' /* 24 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'h01xtibs' /* 25 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'q1kimsnf' /* 26 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'h0wo39h6' /* 27 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'ls2ldekb' /* 28 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'zmsyq27i' /* 29 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          '3h3br2fd' /* 30 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          '90gcxjr2' /* 31 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'f4l7eujy' /* 32 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'n4b3uqo1' /* 33 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'zmvn1z76' /* 34 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'bc9vxisq' /* 35 tonnes */,
                        ),
                        FFLocalizations.of(context).getText(
                          'k16ky28q' /* plus de 35 tonnes */,
                        )
                      ],
                      onChanged: (val) =>
                          safeSetState(() => _model.ptacValue = val),
                      width: 180.0,
                      height: 50.0,
                      textStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: Color(0xFF95A1AC),
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                      hintText: FFLocalizations.of(context).getText(
                        'qjkwq7h0' /* Poids total autorisé en charge */,
                      ),
                      fillColor: Colors.white,
                      elevation: 2.0,
                      borderColor: Color(0x00DBE2E7),
                      borderWidth: 2.0,
                      borderRadius: 8.0,
                      margin:
                          EdgeInsetsDirectional.fromSTEB(12.0, 4.0, 12.0, 4.0),
                      hidesUnderline: true,
                      isSearchable: false,
                      isMultiSelect: false,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 40.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    FFButtonWidget(
                      onPressed: () async {
                        logFirebaseEvent(
                            'CAMIONPAGE_PAGE_CONFIRMER_BTN_ON_TAP');
                        logFirebaseEvent('Button_backend_call');

                        await CamionRecord.collection
                            .doc()
                            .set(createCamionRecordData(
                              typedecamion: FFAppState().typedecamion,
                              phoneNumber: currentPhoneNumber,
                              photodecamion: valueOrDefault<String>(
                                _model.uploadedFileUrl_uploadDataC36,
                                'https://firebasestorage.googleapis.com/v0/b/prime-framing-348413.appspot.com/o/types%2F3d-trucks.jpg?alt=media&token=094089b5-7a69-47c8-b2bf-2b584f0affd9',
                              ),
                              ptac: _model.ptacValue,
                              camionlogo: FFAppState().camionlogo,
                            ));
                        logFirebaseEvent('Button_backend_call');

                        await currentUserReference!
                            .update(createCompteRecordData(
                          clientouchauffeur: 'CHAUFFEUR',
                        ));
                        logFirebaseEvent('Button_navigate_to');
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HomepagechauffeurWidget(),
                          ),
                          (r) => false,
                        );
                        logFirebaseEvent('Button_ad_mob');

                        admob.loadInterstitialAd(
                          "",
                          "ca-app-pub-4714937752976258/1030195152",
                          true,
                        );
                      },
                      text: FFLocalizations.of(context).getText(
                        'k7tm4t6j' /* CONFIRMER */,
                      ),
                      options: FFButtonOptions(
                        width: 250.0,
                        height: 50.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFF05060B),
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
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
        ),
      ),
    );
  }
}
