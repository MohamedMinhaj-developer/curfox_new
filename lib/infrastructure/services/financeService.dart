import 'package:intl/intl.dart';

import 'apiService.dart';

class FinanceService {

  static const _riderFinanceResource = '/rider/finance';
  static const _adminRiderFinanceResource = '/admin/finance/rider';

  static Future<dynamic> fetchRiderFinanceDashboardDetails() async {
    final response = await ApiService.get('$_riderFinanceResource/dashboard', 200);
    try {
      return response["data"];
    } catch (e) {
      return response;
    }
  }

  static Future<dynamic> fetchDeposits(filterQuery, { page = 1, perPage = 10, noPagination = false}) async {
    return await ApiService.get('$_adminRiderFinanceResource?$filterQuery&page=$page&paginate=$perPage${noPagination?'&noPagination':''}', 200);
  }

  static Future<dynamic> fetchRiderFinanceOrders(id, filterQuery, { page = 1, perPage = 10, noPagination = false}) async {
    return await ApiService.get('$_adminRiderFinanceResource/$id/orders?$filterQuery&page=$page&paginate=$perPage${noPagination?'&noPagination':''}', 200);
  }

  static Future<dynamic> fetchSelectedWaybillData(List<String> waybills) async {
    Map payload = {"waybill_numbers": waybills};
    return await ApiService.post('$_adminRiderFinanceResource-deposit/selected-order-details', 200, payload);
  }

  static Future<dynamic> createDeposit(List<String> waybills, int riderId) async {
    dynamic formatter = new DateFormat('yyyy-MM-dd');
    Map payload = {"waybill_numbers": waybills, 'rider_id': riderId, 'deposit_date': formatter.format(DateTime.now())};
    return await ApiService.post('$_adminRiderFinanceResource/store-by-staff', 201, payload, onSuccess: () => 'Success');
  }

  static Future<dynamic> makePayment(String transactionNo, int paymentMethodId, String remark, List selectedDeposits) async {
    Map payload = {"transaction_number": transactionNo, "payment_method_id": paymentMethodId, "comment": remark, 'rider_deposit_ids': selectedDeposits, 'status_key': 'f_key_2'};
    return await ApiService.post('$_adminRiderFinanceResource/status-update', 202, payload, onSuccess: () => 'Success');
  }

  static Future<dynamic> uploadRiderDepositSlip(String id, dynamic file) async {
    return await ApiService.post('$_adminRiderFinanceResource/$id/deposit-upload', 200, {}, onSuccess: () => 'Success', formData: true, file: file);
  }

}
