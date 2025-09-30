import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'mapsoptions_model.dart';
export 'mapsoptions_model.dart';

class MapsoptionsWidget extends StatefulWidget {
  const MapsoptionsWidget({
    super.key,
    this.ref,
  });

  final DocumentReference? ref;

  @override
  State<MapsoptionsWidget> createState() => _MapsoptionsWidgetState();
}

class _MapsoptionsWidgetState extends State<MapsoptionsWidget> {
  late MapsoptionsModel _model;

  LatLng? currentUserLocationValue;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MapsoptionsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
        child: Material(
          color: Colors.transparent,
          elevation: 10.0,
          child: Container(
            width: MediaQuery.sizeOf(context).width * 0.9,
            height: 50.0,
            decoration: BoxDecoration(
              color: Color(0xFFEEEEEE),
            ),
            child: FFButtonWidget(
              onPressed: () async {
                logFirebaseEvent('MAPSOPTIONS_PARTAGER_VOTRE_LOCALISATION_');
                currentUserLocationValue = await getCurrentUserLocation(
                    defaultLocation: LatLng(0.0, 0.0));
                logFirebaseEvent('Button_backend_call');

                await LocationsRecord.collection
                    .doc()
                    .set(createLocationsRecordData(
                      location: currentUserLocationValue,
                      ref: widget.ref,
                      time: getCurrentTimestamp,
                    ));
              },
              text: FFLocalizations.of(context).getText(
                'd9jbfxmp' /* Partager votre localisation */,
              ),
              icon: Icon(
                Icons.location_on,
                size: 20.0,
              ),
              options: FFButtonOptions(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                iconPadding:
                    EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 10.0, 1.0),
                iconColor: Color(0xFFFF2929),
                color: Colors.white,
                textStyle: GoogleFonts.roboto(
                  color: Colors.black,
                  fontSize: 18.0,
                ),
                elevation: 4.0,
                borderSide: BorderSide(
                  color: Colors.transparent,
                  width: 0.0,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
