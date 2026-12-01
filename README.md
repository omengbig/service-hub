# Flutter-Application-with-Firebase-Authentication-and-CRUD-Operations

Service Hub is a Flutter app for email/password sign-in and private service
management. Firebase Authentication handles accounts; Cloud Firestore stores
each user's services in `users/{uid}/services/{serviceId}`.

## Firebase setup

1. Create a Firebase project and register the platforms you plan to run.
2. Install the FlutterFire CLI and run `flutterfire configure` from this folder.
   The command creates platform configuration (including
   `lib/firebase_options.dart`) for your project.
3. Update `lib/main.dart` to import the generated `firebase_options.dart` and
   pass `DefaultFirebaseOptions.currentPlatform` to
   `Firebase.initializeApp(options: ...)`. FlutterFire configures the native
   platform files as well.
4. In Firebase Console, enable **Authentication → Sign-in method → Email/Password**.
5. Create a Cloud Firestore database and deploy the rules from
   [`firestore.rules`](firestore.rules) with `firebase deploy --only firestore:rules`.
6. Run `flutter pub get` and `flutter run`.

The app displays a setup error instead of crashing when Firebase has not been
configured. The rules restrict each signed-in user to their own service
subcollection and validate the stored fields.

## Service data

Each service document contains:

| Field | Type |
| --- | --- |
| `title` | string |
| `description` | string |
| `iconCode` | integer (Material icon code point) |
| `createdAt` | Firestore timestamp |
| `updatedAt` | Firestore timestamp |
