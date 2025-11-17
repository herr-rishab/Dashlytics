// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'dart:typed_data';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:audioplayers/audioplayers.dart';

Future playAudioFromBase64(String base64Audio) async {
  try {
    Uint8List audioBytes = base64Decode(base64Audio);

    final tempDir = await getTemporaryDirectory();
    final file = File('${tempDir.path}/tts_output.wav');

    await file.writeAsBytes(audioBytes);

    final player = AudioPlayer();

    await player.play(DeviceFileSource(file.path));
  } catch (e) {
    print('Error playing audio: $e');
  }
}
