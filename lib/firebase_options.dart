import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // ✅ Web configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDkIChMAnoJsg772EcOnfNYTOISRlTRwFI",
    authDomain: "ecommerceapp-2d757.firebaseapp.com",
    projectId: "ecommerceapp-2d757",
    storageBucket: "ecommerceapp-2d757.appspot.com", // 🔥 Fixed here
    messagingSenderId: "858046440175",
    appId: "1:858046440175:web:253129d36581212641711a",
    measurementId: "G-NKGEZKX974",
  );

  // ✅ Android configuration
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyDkIChMAnoJsg772EcOnfNYTOISRlTRwFI",
    appId: "1:858046440175:android:ceb721345707837241711a",
    messagingSenderId: "858046440175",
    projectId: "ecommerceapp-2d757",
    storageBucket: "ecommerceapp-2d757.appspot.com",
  );

  // ✅ iOS configuration
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "AIzaSyDkIChMAnoJsg772EcOnfNYTOISRlTRwFI",
    appId: "1:858046440175:ios:3b0dfc0d13cbd3e441711a",
    messagingSenderId: "858046440175",
    projectId: "ecommerceapp-2d757",
    storageBucket: "ecommerceapp-2d757.appspot.com",
    iosBundleId: "com.example.ecommerceapp",
  );
}
