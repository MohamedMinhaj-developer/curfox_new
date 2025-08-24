class BusinessSetting {
  final String companyLogo;
  final String companyName;
  final String companyPhone;
  final String? companyAddress;
  final String? companyHotline;
  final String companyCurrency;
  final String? companyEmail;

  BusinessSetting({
    required this.companyLogo,
    required this.companyName,
    required this.companyPhone,
    required this.companyAddress,
    required this.companyHotline,
    required this.companyCurrency,
    required this.companyEmail,
  });

  factory BusinessSetting.fromJson(Map<String, dynamic> json) {
    return BusinessSetting(
      companyLogo: json['company_logo'].toString(),
      companyName: json['company_name'],
      companyPhone: json['company_phone'],
      companyAddress: json['company_address'],
      companyHotline: json['company_hotline'],
      companyCurrency: json['company_currency'],
      companyEmail: json['company_finance_email'],
    );
  }
}
