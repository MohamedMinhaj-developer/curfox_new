import 'package:curfox/infrastructure/models/data/status.dart';

class Deposit {
  final int id;
  final String refNo;
  final dynamic depositAmount;
  final dynamic commission;
  final Status status;
  final bool isReversed;
  final dynamic transactionNo;
  final dynamic depositDate;

  Deposit(this.id, this.refNo, this.depositAmount, this.commission, this.status, this.isReversed, this.transactionNo, this.depositDate);

  factory Deposit.fromJson(Map<String, dynamic> json) => _$DepositFromJson(json);
}

Deposit _$DepositFromJson(Map<String, dynamic> json) {
  return Deposit(
    json["id"],
    json['ref_no'],
    json['deposit_amount'],
    json['commission'],
    Status.fromJson(json['finance_current_status']),
    json['is_reversed_deposit'],
    json['transaction_number'] ,
    json['deposit_date'],
  );
}
