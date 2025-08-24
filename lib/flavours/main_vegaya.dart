import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Vegaya",
    appLogo: "vegaya_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'vegaya', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'VEGAYA');
  runApp(configuredApp);
}
