import 'package:firebase_messaging/firebase_messaging.dart';
import 'apiService.dart';

class StaffService {

  static String staffResource = "/admin/staff";

  static Future<String?> updateFCMToken() async {
    String? firebaseToken = await FirebaseMessaging.instance.getToken();
    Map payload = { 'fcm_token': firebaseToken };
    return await ApiService.put('$staffResource/fcm-token', 200, payload, onSuccess: () async {
      return 'Success';
    });
  }
}
