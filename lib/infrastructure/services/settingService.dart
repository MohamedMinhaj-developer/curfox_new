import 'apiService.dart';

class SettingService {
  static const _settingResource = '/admin/settings';

  static Future<dynamic> fetchBusinessSettingDetails() async {
    final response = await ApiService.get('$_settingResource/business', 200);
    try {
      return response["data"];
    } catch (e) {
      return response;
    }
  }

  static Future<dynamic> fetchOrderSetting() async {
    final response = await ApiService.get('$_settingResource/order', 200);
    try {
      return response["data"];
    } catch (e) {
      return response;
    }
  }
}
