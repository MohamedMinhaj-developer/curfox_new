import 'package:curfox/infrastructure/models/data/payment.dart';
import 'package:curfox/infrastructure/models/data/reason.dart';
import 'package:curfox/infrastructure/models/data/warehouse.dart';
import 'apiService.dart';

class ResourceService {
  static const _warehouseResource = '/admin/warehouse';
  static const _paymentMethodResource = '/admin/payment-method';
  static const _reasonResource = '/admin/reason';

  static Future<List<Warehouse>> fetchAssignedWarehouses(filterQuery) async {
    final response = await ApiService.get('$_warehouseResource/assigned-warehouses?$filterQuery', 200);
    try {
      List data = response["data"];
      return data.map((data) => Warehouse.fromJson(data)).toList();
    } catch (e) {
      return response;
    }
  }

  static Future<List<Payment>> fetchPaymentMethods() async {
    final response = await ApiService.get('$_paymentMethodResource', 200);
    try {
      List responseData = response['data'];
      return responseData.map((data) => Payment.fromJson(data)).toList();
    } catch (e) {
      return response;
    }
  }

  static Future<List<Reason>> fetchReasonList(String key) async {
    final response = await ApiService.get('$_reasonResource/status?status_key=$key&noPagination', 200);
    try {
      List responseData = response['data'];
      return responseData.map((data) => Reason.fromJson(data)).toList();
    } catch (e) {
      return response;
    }
  }
}
