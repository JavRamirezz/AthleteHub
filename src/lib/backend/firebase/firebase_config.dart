import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAjlMXFALvS0pvUQTSHokFauM2Re4bdslo",
            authDomain: "athlete-hub-pj6581.firebaseapp.com",
            projectId: "athlete-hub-pj6581",
            storageBucket: "athlete-hub-pj6581.firebasestorage.app",
            messagingSenderId: "420943025223",
            appId: "1:420943025223:web:24080a89f5b96659f00d62",
            measurementId: "G-DCK44R2D0W"));
  } else {
    await Firebase.initializeApp();
  }
}
