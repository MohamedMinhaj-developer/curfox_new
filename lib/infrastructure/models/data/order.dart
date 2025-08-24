
import 'package:curfox/infrastructure/models/data/status.dart';

class Order {
  final String id;
  final String waybillNo;
  final String orderNo;
  final int orderableID;
  final String orderableType;
  final String customerName;
  final String customerAddress;
  final String customerPhone;
  final dynamic cod;
  final Status status;
  final OrderCity? city;
  final OrderMerchant? merchant;
  final OrderRider? rider;
  final dynamic remarks;
  final int riderSortIndex;
  final String createdAt;
  final String updatedAt;

  Order(
      {required this.id,
      required this.waybillNo,
      required this.orderNo,
      required this.orderableID,
      required this.orderableType,
      required this.customerName,
      required this.customerAddress,
      required this.customerPhone,
      required this.cod,
      required this.status,
      required this.city,
      required this.merchant,
      required this.rider,
      required this.remarks,
      required this.riderSortIndex,
      required this.createdAt,
      required this.updatedAt});

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'].toString(),
      waybillNo: json['waybill_number'],
      orderNo: json['order_no'] != null ? json['order_no'] : '---',
      orderableID: json['orderable_id'],
      orderableType: json['orderable_type'],
      customerName: json['customer_name'],
      customerAddress: json['customer_address'],
      customerPhone: json['customer_phone'],
      cod: json['cod'],
      status: Status.fromJson(json['status']),
      city: json['destination_city'] != null ? OrderCity.fromJson(json['destination_city']) : null,
      merchant: json['merchant_business'] != null ? OrderMerchant.fromJson(json['merchant_business']) : null,
      rider: json['rider'] != null ? OrderRider.fromJson(json['rider']) : null,
      remarks: json['remark'],
      riderSortIndex: json['rider_sort_index'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class OrderCity {
  final int id;
  final String name;

  OrderCity({required this.id, required this.name});

  factory OrderCity.fromJson(Map<String, dynamic> json) {
    return OrderCity(
      id: json['id'],
      name: json['name'],
    );
  }
}

class OrderMerchant {
  final String name;
  final String address;
  final String phone;
  final String city;

  OrderMerchant({
    required this.name,
    required this.address,
    required this.phone,
    required this.city
  });

  factory OrderMerchant.fromJson(Map<String, dynamic> json) {
    return OrderMerchant(
      name: json['business_name'],
      address: json['pickup_address'],
      phone: json['business_phone'],
      city: json['business_city']['name'],
    );
  }
}

class OrderRider {
  final String name;

  OrderRider({required this.name});

  factory OrderRider.fromJson(Map<String, dynamic> json) {
    return OrderRider(
      name: json['first_name'],
    );
  }
}
