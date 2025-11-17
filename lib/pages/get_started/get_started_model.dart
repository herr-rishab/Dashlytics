import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/components/home_loading_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'get_started_widget.dart' show GetStartedWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class GetStartedModel extends FlutterFlowModel<GetStartedWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  List<SalesDataRecord>? database;
  // Stores action output result for [Backend Call - API (ask)] action in Button widget.
  ApiCallResponse? summary;
  // Stores action output result for [Backend Call - API (ask)] action in Button widget.
  ApiCallResponse? metircs;
  // Stores action output result for [Backend Call - API (ask)] action in Button widget.
  ApiCallResponse? forecast;
  // Stores action output result for [Backend Call - API (ask)] action in Button widget.
  ApiCallResponse? underperformingProduct;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
