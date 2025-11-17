const String _geminiApiKey = String.fromEnvironment('GEMINI_API_KEY');
const String _googleTextToSpeechApiKey =
    String.fromEnvironment('GOOGLE_TEXT_TO_SPEECH_API_KEY');
const String _firebaseWebApiKey =
    String.fromEnvironment('FIREBASE_WEB_API_KEY');

String _requireApiKey({
  required String value,
  required String name,
}) {
  if (value.isEmpty) {
    throw StateError(
      'Missing $name. Provide it via --dart-define '
      '$name=YOUR_SECRET when starting the app.',
    );
  }
  return value;
}

String get geminiApiKey => _requireApiKey(
      value: _geminiApiKey,
      name: 'GEMINI_API_KEY',
    );

String get googleTextToSpeechApiKey => _requireApiKey(
      value: _googleTextToSpeechApiKey,
      name: 'GOOGLE_TEXT_TO_SPEECH_API_KEY',
    );

String get firebaseWebApiKey => _requireApiKey(
      value: _firebaseWebApiKey,
      name: 'FIREBASE_WEB_API_KEY',
    );

