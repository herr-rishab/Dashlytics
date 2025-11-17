import 'package:flutter/material.dart';
import '/backend/backend.dart';
import '/backend/api_requests/api_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _summary = '';
  String get summary => _summary;
  set summary(String value) {
    _summary = value;
  }

  String _metrics = '';
  String get metrics => _metrics;
  set metrics(String value) {
    _metrics = value;
  }

  String _rawData = '';
  String get rawData => _rawData;
  set rawData(String value) {
    _rawData = value;
  }

  String _forecast = '';
  String get forecast => _forecast;
  set forecast(String value) {
    _forecast = value;
  }

  String _underperformingProduct = '';
  String get underperformingProduct => _underperformingProduct;
  set underperformingProduct(String value) {
    _underperformingProduct = value;
  }
}
