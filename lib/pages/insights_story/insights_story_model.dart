import '/backend/api_requests/api_calls.dart';
import '/components/ask_lumen_loading_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:async';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'insights_story_widget.dart' show InsightsStoryWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class InsightsStoryModel extends FlutterFlowModel<InsightsStoryWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (tts)] action in InsightsStory widget.
  ApiCallResponse? audio;
  // Stores action output result for [Backend Call - API (ask)] action in Container widget.
  ApiCallResponse? answer;
  // Stores action output result for [Backend Call - API (tts)] action in Container widget.
  ApiCallResponse? audioDetailStory;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
