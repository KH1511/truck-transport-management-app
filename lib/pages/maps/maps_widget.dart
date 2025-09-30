import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/chau_profile/chau_profile_widget.dart';
import '/components/locationupdate/locationupdate_widget.dart';
import '/components/mapsoptions/mapsoptions_widget.dart';
import '/flutter_flow/flutter_flow_google_map.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_place_picker.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';
import 'maps_model.dart';
export 'maps_model.dart';

class MapsWidget extends StatefulWidget {
  const MapsWidget({super.key});

  static String routeName = 'maps';
  static String routePath = '/maps';

  @override
  State<MapsWidget> createState() => _MapsWidgetState();
}

class _MapsWidgetState extends State<MapsWidget> {
  late MapsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MapsModel());

    logFirebaseEvent('screen_view', parameters: {'screen_name': 'maps'});
    getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0), cached: true)
        .then((loc) => safeSetState(() => currentUserLocationValue = loc));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserLocationValue == null) {
      return Container(
        color: FlutterFlowTheme.of(context).primaryBackground,
        child: Center(
          child: SizedBox(
            width: 50.0,
            height: 50.0,
            child: SpinKitPulse(
              color: FlutterFlowTheme.of(context).primary,
              size: 50.0,
            ),
          ),
        ),
      );
    }

    return Scaffold(
      key: scaffoldKey,
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFEFEFEF),
      body: SafeArea(
        top: true,
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: AuthUserStreamWidget(
                builder: (context) => StreamBuilder<List<ChauffeursRecord>>(
                  stream: queryChauffeursRecord(
                    queryBuilder: (chauffeursRecord) => chauffeursRecord.where(
                      'nemuro_telephone',
                      isEqualTo: currentPhoneNumber,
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
                    List<ChauffeursRecord> stackChauffeursRecordList =
                        snapshot.data!;
                    final stackChauffeursRecord =
                        stackChauffeursRecordList.isNotEmpty
                            ? stackChauffeursRecordList.first
                            : null;

                    return Stack(
                      children: [
                        Align(
                          alignment: AlignmentDirectional(0.0, 0.0),
                          child: Container(
                            height: MediaQuery.sizeOf(context).height * 0.9,
                            decoration: BoxDecoration(),
                            child: Stack(
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: StreamBuilder<List<LocationsRecord>>(
                                    stream: queryLocationsRecord(
                                      queryBuilder: (locationsRecord) =>
                                          locationsRecord.orderBy('time'),
                                      limit: 200,
                                    ),
                                    builder: (context, snapshot) {
                                      // Customize what your widget looks like when it's loading.
                                      if (!snapshot.hasData) {
                                        return Center(
                                          child: SizedBox(
                                            width: 50.0,
                                            height: 50.0,
                                            child: SpinKitPulse(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              size: 50.0,
                                            ),
                                          ),
                                        );
                                      }
                                      List<LocationsRecord>
                                          googleMapLocationsRecordList =
                                          snapshot.data!;

                                      return FlutterFlowGoogleMap(
                                        controller: _model.googleMapsController,
                                        onCameraIdle: (latLng) => safeSetState(
                                            () => _model.googleMapsCenter =
                                                latLng),
                                        initialLocation:
                                            _model.googleMapsCenter ??=
                                                currentUserLocationValue!,
                                        markers: googleMapLocationsRecordList
                                            .map(
                                              (marker) => FlutterFlowMarker(
                                                marker.reference.path,
                                                marker.location!,
                                                () async {
                                                  logFirebaseEvent(
                                                      'MAPS_GoogleMap_22158kpm_ON_MARKER_TAP');
                                                  logFirebaseEvent(
                                                      'GoogleMap_bottom_sheet');
                                                  await showModalBottomSheet(
                                                    isScrollControlled: true,
                                                    backgroundColor:
                                                        Colors.transparent,
                                                    barrierColor:
                                                        Color(0x00000000),
                                                    context: context,
                                                    builder: (context) {
                                                      return Padding(
                                                        padding: MediaQuery
                                                            .viewInsetsOf(
                                                                context),
                                                        child:
                                                            ChauProfileWidget(
                                                          ref: marker.ref,
                                                        ),
                                                      );
                                                    },
                                                  ).then((value) =>
                                                      safeSetState(() {}));
                                                },
                                              ),
                                            )
                                            .toList(),
                                        markerColor: GoogleMarkerColor.red,
                                        mapType: MapType.normal,
                                        style: GoogleMapStyle.standard,
                                        initialZoom: 14.0,
                                        allowInteraction: true,
                                        allowZoom: true,
                                        showZoomControls: true,
                                        showLocation: true,
                                        showCompass: false,
                                        showMapToolbar: true,
                                        showTraffic: false,
                                        centerMapOnMarkerTap: true,
                                      );
                                    },
                                  ),
                                ),
                                if (stackChauffeursRecord != null)
                                  Align(
                                    alignment: AlignmentDirectional(0.0, 0.95),
                                    child: PointerInterceptor(
                                      intercepting: isWeb,
                                      child:
                                          StreamBuilder<List<LocationsRecord>>(
                                        stream: queryLocationsRecord(
                                          queryBuilder: (locationsRecord) =>
                                              locationsRecord.where(
                                            'ref',
                                            isEqualTo: stackChauffeursRecord
                                                .reference,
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
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  size: 50.0,
                                                ),
                                              ),
                                            );
                                          }
                                          List<LocationsRecord>
                                              rowLocationsRecordList =
                                              snapshot.data!;
                                          final rowLocationsRecord =
                                              rowLocationsRecordList.isNotEmpty
                                                  ? rowLocationsRecordList.first
                                                  : null;

                                          return Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Padding(
                                                padding: EdgeInsetsDirectional
                                                    .fromSTEB(
                                                        20.0, 0.0, 0.0, 0.0),
                                                child: FlutterFlowIconButton(
                                                  borderColor:
                                                      Colors.transparent,
                                                  borderRadius: 10.0,
                                                  borderWidth: 1.0,
                                                  buttonSize: 50.0,
                                                  fillColor: Colors.white,
                                                  icon: Icon(
                                                    Icons.notes_sharp,
                                                    color: Color(0xFFFD4E26),
                                                    size: 30.0,
                                                  ),
                                                  onPressed: () async {
                                                    logFirebaseEvent(
                                                        'MAPS_PAGE_notes_sharp_ICN_ON_TAP');
                                                    if (rowLocationsRecord !=
                                                        null) {
                                                      logFirebaseEvent(
                                                          'IconButton_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Colors
                                                                .transparent,
                                                        barrierColor:
                                                            Color(0x00000000),
                                                        context: context,
                                                        builder: (context) {
                                                          return Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                LocationupdateWidget(
                                                              refer: rowLocationsRecord
                                                                  .reference,
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(
                                                              () {}));
                                                    } else {
                                                      logFirebaseEvent(
                                                          'IconButton_bottom_sheet');
                                                      await showModalBottomSheet(
                                                        isScrollControlled:
                                                            true,
                                                        backgroundColor:
                                                            Color(0x00000000),
                                                        barrierColor:
                                                            Color(0x00000000),
                                                        context: context,
                                                        builder: (context) {
                                                          return Padding(
                                                            padding: MediaQuery
                                                                .viewInsetsOf(
                                                                    context),
                                                            child:
                                                                MapsoptionsWidget(
                                                              ref: stackChauffeursRecord
                                                                  .reference,
                                                            ),
                                                          );
                                                        },
                                                      ).then((value) =>
                                                          safeSetState(
                                                              () {}));
                                                    }
                                                  },
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                Align(
                                  alignment: AlignmentDirectional(-1.0, -1.0),
                                  child: PointerInterceptor(
                                    intercepting: isWeb,
                                    child: Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          10.0, 20.0, 0.0, 0.0),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Material(
                                            color: Colors.transparent,
                                            elevation: 20.0,
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(10.0),
                                            ),
                                            child: Container(
                                              width: 272.0,
                                              height: 40.0,
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.end,
                                                children: [
                                                  Expanded(
                                                    child:
                                                        FlutterFlowPlacePicker(
                                                      iOSGoogleMapsApiKey:
                                                          'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                                      androidGoogleMapsApiKey:
                                                          'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                                      webGoogleMapsApiKey:
                                                          'AIzaSyCoPiOaSHoM8-_COt52Ad-0bon1MAu34QY',
                                                      onSelect: (place) async {
                                                        safeSetState(() => _model
                                                                .placePickerValue =
                                                            place);
                                                      },
                                                      defaultText:
                                                          FFLocalizations.of(
                                                                  context)
                                                              .getText(
                                                        'wx5gf6ci' /* Rechercher dans google maps */,
                                                      ),
                                                      icon: Icon(
                                                        Icons.place,
                                                        color:
                                                            Color(0xFFFD4E26),
                                                        size: 16.0,
                                                      ),
                                                      buttonOptions:
                                                          FFButtonOptions(
                                                        width: 230.0,
                                                        height: 40.0,
                                                        color:
                                                            Color(0x00FFFFFF),
                                                        textAlign:
                                                            TextAlign.start,
                                                        textStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall
                                                                .override(
                                                                  font: GoogleFonts
                                                                      .poppins(
                                                                    fontWeight: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontWeight,
                                                                    fontStyle: FlutterFlowTheme.of(
                                                                            context)
                                                                        .titleSmall
                                                                        .fontStyle,
                                                                  ),
                                                                  color: Colors
                                                                      .black,
                                                                  fontSize:
                                                                      12.0,
                                                                  letterSpacing:
                                                                      0.0,
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .fontStyle,
                                                                ),
                                                        borderSide: BorderSide(
                                                          color: Colors.white,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.0),
                                                      ),
                                                    ),
                                                  ),
                                                  FlutterFlowIconButton(
                                                    borderRadius: 10.0,
                                                    buttonSize: 40.0,
                                                    fillColor: Colors.white,
                                                    icon: Icon(
                                                      Icons.search,
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondary,
                                                      size: 20.0,
                                                    ),
                                                    onPressed: () async {
                                                      logFirebaseEvent(
                                                          'MAPS_PAGE_search_ICN_ON_TAP');
                                                      logFirebaseEvent(
                                                          'IconButton_google_map');
                                                      await _model
                                                          .googleMapsController
                                                          .future
                                                          .then(
                                                        (c) => c.animateCamera(
                                                          CameraUpdate
                                                              .newLatLng(_model
                                                                  .placePickerValue
                                                                  .latLng
                                                                  .toGoogleMaps()),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
