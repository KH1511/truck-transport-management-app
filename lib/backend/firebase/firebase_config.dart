import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDY_CglpOSOaNGKO_ou9ChGHfJ6kIc2wcI",
            authDomain: "prime-framing-348413.firebaseapp.com",
            projectId: "prime-framing-348413",
            storageBucket: "prime-framing-348413.appspot.com",
            messagingSenderId: "671699781678",
            appId: "1:671699781678:web:9983b725206f0573c7f7bf",
            measurementId: "G-68GFVQ4XLX"));
  } else {
    await Firebase.initializeApp();
  }
}
