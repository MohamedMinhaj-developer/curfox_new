import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions getCurrentPlatform(String tenantPrefix) {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android(tenantPrefix);
      case TargetPlatform.iOS:
        return ios(tenantPrefix);
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.fuchsia:
        // TODO: Handle this case.
        throw UnimplementedError();
      case TargetPlatform.linux:
        // TODO: Handle this case.
        throw UnimplementedError();
      case TargetPlatform.windows:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }

  static FirebaseOptions android(String tenantPrefix) {
    return FirebaseOptions(
      apiKey: dotenv.env['FIREBASE_CURFOX_API_KEY']!,
      appId: dotenv.env['FIREBASE_${tenantPrefix}_CURFOX_APP_ID']!,
      messagingSenderId: dotenv.env['FIREBASE_CURFOX_FCM_SENDER_ID']!,
      projectId: dotenv.env['FIREBASE_CURFOX_PROJECT_ID']!,
      storageBucket: dotenv.env['FIREBASE_CURFOX_BUCKET']!,
    );
  }

  static FirebaseOptions ios(String tenantPrefix) {
    return FirebaseOptions(
      apiKey: dotenv.env['FIREBASE_CURFOX_API_KEY']!,
      appId: dotenv.env['FIREBASE_${tenantPrefix}_CURFOX_APP_ID']!,
      messagingSenderId: dotenv.env['FIREBASE_CURFOX_FCM_SENDER_ID']!,
      projectId: dotenv.env['FIREBASE_CURFOX_PROJECT_ID']!,
      storageBucket: dotenv.env['FIREBASE_CURFOX_BUCKET']!,
      iosClientId:
          '867257560155-2qf101m57t3anp5thggdlth3ie03hole.apps.googleusercontent.com',
      iosBundleId: 'com.curfox.curfox',
    );
  }
}
