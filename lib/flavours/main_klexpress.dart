import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "KL Express",
    appLogo: "curfox_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'klexpress', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'KLEXPRESS');
  runApp(configuredApp);
}