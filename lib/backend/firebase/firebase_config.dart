import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

import '../api_requests/api_keys.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: firebaseWebApiKey,
            authDomain: "dashlytics-3b703.firebaseapp.com",
            projectId: "dashlytics-3b703",
            storageBucket: "dashlytics-3b703.firebasestorage.app",
            messagingSenderId: "338707955657",
            appId: "1:338707955657:web:42adac202c5962354d3218",
            measurementId: "G-0RMN84CPHB"));
  } else {
    await Firebase.initializeApp();
  }
}
