import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "Azooz Express",
    appLogo: "azoozexpress_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'azoozexpress', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'AZOOZEXPRESS');
  runApp(configuredApp);
}
