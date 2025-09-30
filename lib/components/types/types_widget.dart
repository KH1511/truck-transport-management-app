import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/chauffeur_profile/chauffeur_profile_widget.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'types_model.dart';
export 'types_model.dart';

class TypesWidget extends StatefulWidget {
  const TypesWidget({
    super.key,
    this.camionref,
  });

  final DocumentReference? camionref;

  @override
  State<TypesWidget> createState() => _TypesWidgetState();
}

class _TypesWidgetState extends State<TypesWidget> {
  late TypesModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => TypesModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
        child: Material(
          color: Colors.transparent,
          elevation: 10.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Container(
            width: MediaQuery.sizeOf(context).width * 1.0,
            height: MediaQuery.sizeOf(context).height * 0.4,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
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
                                  'TYPES_COMP_Image_ifmojcl3_ON_TAP');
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
                                  'TYPES_COMP_Image_cyco5lgh_ON_TAP');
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
                                  'TYPES_COMP_Image_93c04gcc_ON_TAP');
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
                                  'TYPES_COMP_Image_bu8pskd5_ON_TAP');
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
                                  'TYPES_COMP_Image_8rzqlavq_ON_TAP');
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
                                  'TYPES_COMP_Image_k9erq5vi_ON_TAP');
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
                                  'TYPES_COMP_Image_q4v4m7yv_ON_TAP');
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
                                  'TYPES_COMP_Image_7rbo59k0_ON_TAP');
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
                                  'TYPES_COMP_Image_zbyxd6eq_ON_TAP');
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
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          FFAppState().typedecamion,
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    fontSize: 20.0,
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
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 20.0, 0.0, 0.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FFButtonWidget(
                          onPressed: () async {
                            logFirebaseEvent(
                                'TYPES_COMP_ENREGISTRER_BTN_ON_TAP');
                            logFirebaseEvent('Button_navigate_to');
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChauffeurProfileWidget(),
                              ),
                              (r) => false,
                            );
                            logFirebaseEvent('Button_backend_call');

                            await widget.camionref!
                                .update(createCamionRecordData(
                              typedecamion: FFAppState().typedecamion,
                              camionlogo: FFAppState().camionlogo,
                            ));
                          },
                          text: FFLocalizations.of(context).getText(
                            '3x2c0gvh' /* Enregistrer */,
                          ),
                          options: FFButtonOptions(
                            width: 150.0,
                            height: 40.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: Color(0xFF05060B),
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 2.0,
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
        ),
      ),
    );
  }
}
