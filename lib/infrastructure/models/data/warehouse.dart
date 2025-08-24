class Warehouse {
  final int id;
  final String refNo;
  final String name;
  final bool isAgent;
  final String primaryEmail;
  final String primaryAddress;

  Warehouse(this.id, this.refNo, this.name, this.isAgent, this.primaryEmail, this.primaryAddress);

  factory Warehouse.fromJson(Map<String, dynamic> json) => _$WarehouseFromJson(json);
}

Warehouse _$WarehouseFromJson(Map<String, dynamic> json) {
  return Warehouse(
    json["id"] as int,
    json["ref_no"] as String,
    json["name"] as String,
    json["is_agent"] as bool,
    json["primary_email"] as String,
    json["primary_address"] as String,
  );
}
