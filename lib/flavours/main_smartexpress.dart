import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Smart Express",
    appLogo: "smartexpress_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'smartexpress', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'SMARTEXPRESS');
  runApp(configuredApp);
}