class Payment {
  final int id;
  final String name;

  Payment(this.id, this.name);

  factory Payment.fromJson(Map<String, dynamic> json) => _$PaymentFromJson(json);
}

Payment _$PaymentFromJson(Map<String, dynamic> json) {
  return Payment(
    json["id"],
    json['name'],
  );
}
