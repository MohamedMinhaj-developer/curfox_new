import 'dart:io';
import 'package:curfox/infrastructure/models/data/order.dart';
import 'package:curfox/infrastructure/services/apiService.dart';
import 'package:curfox/infrastructure/models/data/orderReview.dart';

class OrderService {
  static String _orderPath = "/admin/order";
  static String _riderOrderPath = "/rider/order";

  static Future<dynamic> fetchOrders(filterQuery,
      {page = 1,
      perPage = 10,
      noPagination = false,
      riderOrderSortEnabled = false}) async {
    return await ApiService.get(
        '$_riderOrderPath?$filterQuery&page=$page&paginate=$perPage&sort=${riderOrderSortEnabled == true ? 'rider_sort_index' : '-id'}${noPagination ? '&noPagination' : ''}',
        200);
  }

  static Future<Order> fetchOrderByID(String orderID) async {
    final response = await ApiService.get('$_riderOrderPath/$orderID', 200);
    try {
      return Order.fromJson(response["data"]);
    } catch (e) {
      return response;
    }
  }

  static Future<dynamic> fetchQR(String orderID) async {
    final response = await ApiService.get('/checkout/payhere/qr/$orderID', 200);
    try {
      return response["qr_code"];
    } catch (e) {
      return response;
    }
  }

  static Future<String?> updateStatus(List<String> waybillNumbers,
      String statusKey, dynamic otherDetails) async {
    try {
      Map payload = {

        "waybill_numbers": waybillNumbers,
        "status_key": statusKey,
        "other_details": otherDetails
      };
      return await ApiService.post('$_orderPath/status-update', 202, payload,
          onSuccess: () => 'Success');
    } catch (e){

    }

  }

  static Future<String?> deliverOrder(List<String> waybillNumbers,
      String statusKey, dynamic otherDetails, File signature) async {
    try{
      Map payload = {
        'status_key': statusKey,
        'other_details[receiver_name]': otherDetails['receiver_name'],
        'other_details[receiver_id]': otherDetails['receiver_id'],
        'other_details[weight]': otherDetails['weight'],
        'waybill_numbers[]': waybillNumbers[0]
      };
      return await ApiService.post('$_orderPath/status-update', 202, payload,
          onSuccess: () => 'Success', formData: true, file: signature);
    } catch (e){

    }

  }

  static Future<List<OrderRemark>> getRemarks(String orderID) async {
    final response = await ApiService.get('$_orderPath/$orderID/remark', 200);
    try {
      List data = response["data"];
      return data.map((data) => OrderRemark.fromJson(data)).toList();
    } catch (e) {
      return response;
    }
  }

  static Future<dynamic> markRemarkAsRead(String orderId) async {
    return await ApiService.post(
        '$_orderPath/$orderId/remark/mark-as-read', 200, {});
  }

  static Future<String?> addRemark(
      String orderID, String remark, List<String> selectedTags) async {
    Map payload = {'remark': remark, 'tags': selectedTags};
    return await ApiService.post('$_orderPath/$orderID/remark', 201, payload,
        onSuccess: () => 'Success');
  }

  static Future<dynamic> fetchOrderSummary() async {
    final response = await ApiService.get('$_riderOrderPath/summary', 200);
    try {
      return response["data"];
    } catch (e) {
      return response;
    }
  }

  static Future<String?> updateRiderSortIndex(
      int orderId, int oldIndex, int newIndex) async {
    Map payload = {"old_index": oldIndex, "new_index": newIndex};
    return await ApiService.put(
        '$_riderOrderPath/$orderId/sort-index', 200, payload,
        onSuccess: () => 'Success');
  }

  static Future<String?> resetRiderSortIndex() async {
    return await ApiService.post('$_riderOrderPath/sort-index/reset', 200, {},
        onSuccess: () => 'Success');
  }
}
