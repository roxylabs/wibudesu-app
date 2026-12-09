import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Firebase options generated from `android/app/google-services.json` for the
/// WibuDesu project.
///
/// These values are public by design. A Firebase client API key identifies the
/// project, it does not grant admin access. If you fork this app, run
/// `flutterfire configure` to generate your own copy before building. Never put a
/// service account key or any real secret in this file.
abstract final class DefaultFirebaseOptions {
  static const String webClientId =
      '144199652550-d846e3qs0jrtchhb5aal166u080s4b1v.apps.googleusercontent.com';

  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions belum dikonfigurasi untuk Web.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions hanya dikonfigurasi untuk Android.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBBSzp96KpF5OKyvU_kTD8eUObZHSIOZp0',
    appId: '1:144199652550:android:47a515462d75055902b3c7',
    messagingSenderId: '144199652550',
    projectId: 'wibudesu-64630',
    storageBucket: 'wibudesu-64630.firebasestorage.app',
  );
}
