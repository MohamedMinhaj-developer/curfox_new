import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Royal Express",
    appLogo: "royalexpress_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'royalexpress', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'ROYALEXPRESS');
  runApp(configuredApp);
}
