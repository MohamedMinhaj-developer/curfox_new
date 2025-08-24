import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Rapid Express",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'rapidexpress', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'RAPIDEXPRESS');
  runApp(configuredApp);
}