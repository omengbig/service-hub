import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform,);


  Object? initializationError;
  try { 
    await Firebase.initializeApp();
  } catch (error) {
    initializationError = error;
  }

  runApp(
    ServiceHubApp(
      firebaseReady: initializationError == null,
      initializationError: initializationError,
    ),
  );
}
