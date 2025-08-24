import 'package:curfox/helpers/appConfig.dart';
import 'package:curfox/infrastructure/services/apiConfig.dart';
import 'package:flutter/material.dart';
import 'main.dart';

void main() {
  Widget configuredApp = AppConfig(
    appDisplayName: "LLK Express",
    appLogo: "llkexpress_logo",
    child: MyApp(),
  );

  mainCommon(tenant: 'llkexpresstrial', apiUrl: ApiConfig.baseUrlProd, envTenantPrefix: 'LLKEXPRESS');
  runApp(configuredApp);
}