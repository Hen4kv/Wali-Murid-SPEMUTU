import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyBVwo2X-sen4bQ_mhoEyz9Wv44GDyaFQJo",
            authDomain: "smpmuhammadiyah-11c23.firebaseapp.com",
            projectId: "smpmuhammadiyah-11c23",
            storageBucket: "smpmuhammadiyah-11c23.appspot.com",
            messagingSenderId: "196258198667",
            appId: "1:196258198667:web:568cb00aaa319b726c508e",
            measurementId: "G-Q8J24DWKBV"));
  } else {
    await Firebase.initializeApp();
  }
}
