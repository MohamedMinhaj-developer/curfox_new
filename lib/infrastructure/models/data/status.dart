class Status {
  final String? key;
  final String? name;
  final String? color;

  Status({this.key, this.name, this.color});

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);
}

Status _$StatusFromJson(Map<String, dynamic> json) {
  return Status(
    key: json['key'],
    name: json['name'],
    color: json['color'],
  );
}
