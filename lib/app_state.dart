import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _typedecamion = prefs.getString('ff_typedecamion') ?? _typedecamion;
    });
    _safeInit(() {
      _typeannonce = prefs.getString('ff_typeannonce') ?? _typeannonce;
    });
    _safeInit(() {
      _ladate = prefs.containsKey('ff_ladate')
          ? DateTime.fromMillisecondsSinceEpoch(prefs.getInt('ff_ladate')!)
          : _ladate;
    });
    _safeInit(() {
      _camionlogo = prefs.getString('ff_camionlogo') ?? _camionlogo;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _typedecamion = '';
  String get typedecamion => _typedecamion;
  set typedecamion(String value) {
    _typedecamion = value;
    prefs.setString('ff_typedecamion', value);
  }

  String _typeannonce = '';
  String get typeannonce => _typeannonce;
  set typeannonce(String value) {
    _typeannonce = value;
    prefs.setString('ff_typeannonce', value);
  }

  String _routeDistance = '';
  String get routeDistance => _routeDistance;
  set routeDistance(String value) {
    _routeDistance = value;
  }

  String _routeDuration = '';
  String get routeDuration => _routeDuration;
  set routeDuration(String value) {
    _routeDuration = value;
  }

  DateTime? _ladate;
  DateTime? get ladate => _ladate;
  set ladate(DateTime? value) {
    _ladate = value;
    value != null
        ? prefs.setInt('ff_ladate', value.millisecondsSinceEpoch)
        : prefs.remove('ff_ladate');
  }

  String _camionlogo = '';
  String get camionlogo => _camionlogo;
  set camionlogo(String value) {
    _camionlogo = value;
    prefs.setString('ff_camionlogo', value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
