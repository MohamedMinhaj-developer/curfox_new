class Reason {
  final String name;
  final String description;

  Reason(this.name,this.description);

  factory Reason.fromJson(Map<String, dynamic> json) => _$ReasonFromJson(json);
}

Reason _$ReasonFromJson(Map<String, dynamic> json) {
  return Reason(
    json["name"],
    json['description'] != null ? json['description'] : "",
  );
}
