class OrderRemark {
  final int id;
  final int orderID;
  final String remark;
  final dynamic remarkedBy;
  final dynamic readBy;
  final List<dynamic> tags;
  final String createdAt;

  OrderRemark(this.id, this.orderID, this.remark, this.remarkedBy, this.readBy, this.tags, this.createdAt);

  factory OrderRemark.fromJson(Map<String, dynamic> json) => _$OrderReviewFromJson(json);
}

OrderRemark _$OrderReviewFromJson(Map<String, dynamic> json) {
  return OrderRemark(
    json["id"] as int,
    json["order_id"] as int,
    json["remark"] as String,
    json["remarkedBy"] as dynamic,
    json["readBy"] as dynamic,
    json["tags"] != null ? json["tags"] as List<dynamic> : [],
    json["created_at"] as String,
  );
}
